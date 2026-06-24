import httpx
from providers.base import BaseProvider
from config.settings import settings

class OpenRouterProvider(BaseProvider):
    def __init__(self, api_key: str | None = settings.openrouter_api_key, model: str = settings.openrouter_model):
        self.api_key = api_key
        self.model = model
        self.endpoint = "https://openrouter.ai/api/v1/chat/completions"

    async def generate_response(
        self, 
        system_prompt: str, 
        messages: list[dict[str, str]], 
        temperature: float = 0.7
    ) -> str:
        if not self.api_key:
            raise ValueError("OPENROUTER_API_KEY is not configured in environment or settings.")

        headers = {
            "Authorization": f"Bearer {self.api_key}",
            "Content-Type": "application/json",
            "HTTP-Referer": "https://github.com/solana-funding-copilot",
            "X-Title": "Terminal AI Agent Framework"
        }

        payload_messages = [{"role": "system", "content": system_prompt}]
        for msg in messages:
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
                    f"OpenRouter API Error ({response.status_code}): {response.text}"
                )
            
            data = response.json()
            try:
                return data["choices"][0]["message"]["content"]
            except (KeyError, IndexError) as err:
                raise RuntimeError(f"Unexpected response structure from OpenRouter API: {data}") from err
