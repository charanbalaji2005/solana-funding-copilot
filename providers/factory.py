from providers.base import BaseProvider
from providers.gemini import GeminiProvider
from providers.groq import GroqProvider
from providers.openrouter import OpenRouterProvider
from providers.ollama import OllamaProvider
from config.settings import settings

def get_provider(provider_name: str | None = None) -> BaseProvider:
    """Factory to instantiate and return the configured LLM provider."""
    name = (provider_name or settings.active_provider).lower()
    
    if name == "gemini":
        return GeminiProvider()
    elif name == "groq":
        return GroqProvider()
    elif name == "openrouter":
        return OpenRouterProvider()
    elif name == "ollama":
        return OllamaProvider()
    else:
        raise ValueError(f"Unknown or unsupported model provider: {name}")
