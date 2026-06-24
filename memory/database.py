import os
import aiosqlite
from typing import Any
from config.settings import settings

class DatabaseManager:
    def __init__(self, db_path: str = settings.database_path):
        self.db_path = db_path
        # Ensure parent directories exist
        os.makedirs(os.path.dirname(self.db_path), exist_ok=True)

    async def init_db(self) -> None:
        """Initializes the sqlite database and sets up the schemas."""
        async with aiosqlite.connect(self.db_path) as db:
            # Sessions Table
            await db.execute("""
                CREATE TABLE IF NOT EXISTS sessions (
                    session_id TEXT PRIMARY KEY,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)
            
            # Messages / Conversations Table
            await db.execute("""
                CREATE TABLE IF NOT EXISTS messages (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    session_id TEXT,
                    sender TEXT, -- 'user', 'assistant', or 'system'
                    content TEXT,
                    agent TEXT, -- name of the active agent persona (e.g., 'founder-analyst')
                    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    FOREIGN KEY (session_id) REFERENCES sessions (session_id)
                )
            """)
            
            # Key-Value Variables Table for Session State
            await db.execute("""
                CREATE TABLE IF NOT EXISTS variables (
                    session_id TEXT,
                    key TEXT,
                    value TEXT,
                    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    PRIMARY KEY (session_id, key),
                    FOREIGN KEY (session_id) REFERENCES sessions (session_id)
                )
            """)
            await db.commit()

    async def create_session_if_not_exists(self, session_id: str) -> None:
        """Creates a new session in the database if it doesn't already exist."""
        async with aiosqlite.connect(self.db_path) as db:
            await db.execute(
                "INSERT OR IGNORE INTO sessions (session_id) VALUES (?)",
                (session_id,)
            )
            await db.commit()

    async def add_message(self, session_id: str, sender: str, content: str, agent: str = "system") -> None:
        """Appends a conversation message to the session history."""
        await self.create_session_if_not_exists(session_id)
        async with aiosqlite.connect(self.db_path) as db:
            await db.execute(
                "INSERT INTO messages (session_id, sender, content, agent) VALUES (?, ?, ?, ?)",
                (session_id, sender, content, agent)
            )
            await db.commit()

    async def get_messages(self, session_id: str) -> list[dict[str, Any]]:
        """Retrieves all conversation messages for a session."""
        async with aiosqlite.connect(self.db_path) as db:
            db.row_factory = aiosqlite.Row
            async with db.execute(
                "SELECT sender, content, agent, timestamp FROM messages WHERE session_id = ? ORDER BY id ASC",
                (session_id,)
            ) as cursor:
                rows = await cursor.fetchall()
                return [dict(row) for row in rows]

    async def set_variable(self, session_id: str, key: str, value: str) -> None:
        """Sets a session-scoped variable (persistent local storage)."""
        await self.create_session_if_not_exists(session_id)
        async with aiosqlite.connect(self.db_path) as db:
            await db.execute(
                """
                INSERT INTO variables (session_id, key, value, updated_at) 
                VALUES (?, ?, ?, CURRENT_TIMESTAMP)
                ON CONFLICT(session_id, key) DO UPDATE SET 
                    value = excluded.value,
                    updated_at = CURRENT_TIMESTAMP
                """,
                (session_id, key, value)
            )
            await db.commit()

    async def get_variable(self, session_id: str, key: str) -> str | None:
        """Gets a session-scoped variable."""
        async with aiosqlite.connect(self.db_path) as db:
            async with db.execute(
                "SELECT value FROM variables WHERE session_id = ? AND key = ?",
                (session_id, key)
            ) as cursor:
                row = await cursor.fetchone()
                return row[0] if row else None

    async def get_all_variables(self, session_id: str) -> dict[str, str]:
        """Gets all key-value state mappings for a session."""
        async with aiosqlite.connect(self.db_path) as db:
            async with db.execute(
                "SELECT key, value FROM variables WHERE session_id = ?",
                (session_id,)
            ) as cursor:
                rows = await cursor.fetchall()
                return {row[0]: row[1] for row in rows}

# Singleton instance
db_manager = DatabaseManager()
