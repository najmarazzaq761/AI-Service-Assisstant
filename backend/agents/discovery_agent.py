from agents.base_agent import BaseAgent
from models.models import ServiceIntent, Provider, ReasoningLog
from db.mock_data import MOCK_PROVIDERS

class DiscoveryAgent(BaseAgent):
    def __init__(self):
        super().__init__("Provider Discovery Agent")

    async def process(self, intent: ServiceIntent, logs: list[ReasoningLog]) -> list[Provider]:
        thought = f"Searching for {intent.service_type} providers in {intent.location}."
        
        # Filter mock providers by service type AND location
        matches = []
        for p in MOCK_PROVIDERS:
            # Check if service type matches
            service_match = p.service_type.lower() == intent.service_type.lower()
            
            # Check if location matches (simple substring check for MVP)
            # If intent location is "Unknown" or not provided, we might just match on service
            location_match = True
            if intent.location and intent.location.lower() != "unknown":
                location_match = intent.location.lower() in p.location.lower() or p.location.lower() in intent.location.lower()
                
            if service_match and location_match:
                matches.append(p)
        
        output = [p.dict() for p in matches]
        self.add_log(logs, "Provider Search", thought, {"found_count": len(matches), "providers": output})
        return matches
