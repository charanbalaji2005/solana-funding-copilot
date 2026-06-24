import httpx
from providers.base import BaseProvider
from config.settings import settings

class OllamaProvider(BaseProvider):
    def __init__(self, host: str = settings.ollama_host, model: str = settings.ollama_model):
        self.host = host.rstrip("/")
        self.model = model
        self.endpoint = f"{self.host}/api/chat"

    async def generate_response(
        self, 
        system_prompt: str, 
        messages: list[dict[str, str]], 
        temperature: float = 0.7
    ) -> str:
        payload_messages = [{"role": "system", "content": system_prompt}]
        for msg in messages:
            payload_messages.append({
                "role": msg.get("role", "user"),
                "content": msg.get("content", "")
            })

        payload = {
            "model": self.model,
            "messages": payload_messages,
            "options": {
                "temperature": temperature
            },
            "stream": false
        }

        async with httpx.AsyncClient(timeout=60.0) as client:
            try:
                response = await client.post(self.endpoint, json=payload)
            except httpx.ConnectError as err:
                raise RuntimeError(
                    f"Failed to connect to local Ollama server at {self.host}. "
                    "Make sure Ollama is running (`ollama run {self.model}`)."
                ) from err
                
            if response.status_code != 200:
                raise RuntimeError(
                    f"Ollama API Error ({response.status_code}): {response.text}"
                )
            
            data = response.json()
            try:
                return data["message"]["content"]
            except KeyError as err:
                raise RuntimeError(f"Unexpected response structure from Ollama API: {data}") from err
