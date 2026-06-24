import httpx
from providers.base import BaseProvider
from config.settings import settings

class GroqProvider(BaseProvider):
    def __init__(self, api_key: str | None = settings.groq_api_key, model: str = settings.groq_model):
        self.api_key = api_key
        self.model = model
        self.endpoint = "https://api.groq.com/openai/v1/chat/completions"

    async def generate_response(
        self, 
        system_prompt: str, 
        messages: list[dict[str, str]], 
        temperature: float = 0.7
    ) -> str:
        if not self.api_key:
            raise ValueError("GROQ_API_KEY is not configured in environment or settings.")

        headers = {
            "Authorization": f"Bearer {self.api_key}",
            "Content-Type": "application/json"
        }

        # Build message history with system prompt at the start
        payload_messages = [{"role": "system", "content": system_prompt}]
        for msg in messages:
            # Map standard role structure to OpenAI schema
            payload_messages.append({
                "role": msg.get("role", "user"),
                "content": msg.get("content", "")
            })

        payload = {
            "model": self.model,
            "messages": payload_messages,
            "temperature": temperature
        }

        async with httpx.AsyncClient(timeout=60.0) as client:
            response = await client.post(self.endpoint, headers=headers, json=payload)
            if response.status_code != 200:
                raise RuntimeError(
                    f"Groq API Error ({response.status_code}): {response.text}"
                )
            
            data = response.json()
            try:
                return data["choices"][0]["message"]["content"]
            except (KeyError, IndexError) as err:
                raise RuntimeError(f"Unexpected response structure from Groq API: {data}") from err
