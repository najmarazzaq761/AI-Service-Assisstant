from abc import ABC, abstractmethod
from models.models import ReasoningLog

class BaseAgent(ABC):
    def __init__(self, name: str):
        self.name = name

    @abstractmethod
    async def process(self, input_data: any, logs: list[ReasoningLog]) -> any:
        pass

    def add_log(self, logs: list[ReasoningLog], action: str, thought: str, output: any):
        logs.append(ReasoningLog(
            agent=self.name,
            action=action,
            thought=thought,
            output=output
        ))
