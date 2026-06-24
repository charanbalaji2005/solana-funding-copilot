import os
from typing import Literal
from pydantic_settings import BaseSettings, SettingsConfigDict
from pydantic import Field

class Settings(BaseSettings):
    active_provider: Literal["gemini", "groq", "openrouter", "ollama"] = Field(
        default="groq", validation_alias="ACTIVE_PROVIDER"
    )
    
    # Models
    groq_model: str = Field(default="llama-3.3-70b-versatile", validation_alias="GROQ_MODEL")
    gemini_model: str = Field(default="gemini-1.5-flash", validation_alias="GEMINI_MODEL")
    openrouter_model: str = Field(default="meta-llama/llama-3.3-70b-instruct", validation_alias="OPENROUTER_MODEL")
    ollama_model: str = Field(default="llama3", validation_alias="OLLAMA_MODEL")
    
    # Keys
    groq_api_key: str | None = Field(default=None, validation_alias="GROQ_API_KEY")
    gemini_api_key: str | None = Field(default=None, validation_alias="GEMINI_API_KEY")
    openrouter_api_key: str | None = Field(default=None, validation_alias="OPENROUTER_API_KEY")
    
    # Endpoint
    ollama_host: str = Field(default="http://localhost:11434", validation_alias="OLLAMA_HOST")
    
    # Storage
    database_path: str = Field(default="memory/memory.db", validation_alias="DATABASE_PATH")
    log_level: str = Field(default="INFO", validation_alias="LOG_LEVEL")

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore"
    )

# Instantiate settings
settings = Settings()
