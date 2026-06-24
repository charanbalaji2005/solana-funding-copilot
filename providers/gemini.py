import httpx
from providers.base import BaseProvider
from config.settings import settings

class GeminiProvider(BaseProvider):
    def __init__(self, api_key: str | None = settings.gemini_api_key, model: str = settings.gemini_model):
        self.api_key = api_key
        self.model = model

    async def generate_response(
        self, 
        system_prompt: str, 
        messages: list[dict[str, str]], 
        temperature: float = 0.7
    ) -> str:
        if not self.api_key:
            raise ValueError("GEMINI_API_KEY is not configured in environment or settings.")

        # Gemini uses 'model' instead of 'assistant' for system/assistant responses
        contents = []
        for msg in messages:
            role = "user" if msg.get("role") == "user" else "model"
            contents.append({
                "role": role,
                "parts": [{"text": msg.get("content", "")}]
            })

        payload = {
            "contents": contents,
            "systemInstruction": {
                "parts": [{"text": system_prompt}]
            },
            "generationConfig": {
                "temperature": temperature
            }
        }

        # Build endpoint URL
        endpoint = f"https://generativelanguage.googleapis.com/v1beta/models/{self.model}:generateContent?key={self.api_key}"

        async with httpx.AsyncClient(timeout=60.0) as client:
            response = await client.post(endpoint, json=payload)
            if response.status_code != 200:
                raise RuntimeError(
                    f"Gemini API Error ({response.status_code}): {response.text}"
                )
            
            data = response.json()
            try:
                # Extract text from candidate parts
                return data["candidates"][0]["content"]["parts"][0]["text"]
            except (KeyError, IndexError) as err:
                raise RuntimeError(f"Unexpected response structure from Gemini API: {data}") from err
