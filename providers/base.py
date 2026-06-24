from abc import ABC, abstractmethod

class BaseProvider(ABC):
    @abstractmethod
    async def generate_response(
        self, 
        system_prompt: str, 
        messages: list[dict[str, str]], 
        temperature: float = 0.7
    ) -> str:
        """Generates a text response from the configured LLM provider.
        
        Args:
            system_prompt: System context/instructions for the model.
            messages: Conversation history, format: [{"role": "user"|"assistant", "content": "..."}]
            temperature: Sampling temperature.
            
        Returns:
            The raw response text.
        """
        pass
