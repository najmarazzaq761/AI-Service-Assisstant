from agents.intent_agent import IntentAgent
from agents.discovery_agent import DiscoveryAgent
from agents.ranking_agent import RankingAgent
from agents.booking_agent import BookingAgent
from agents.notification_agent import NotificationAgent
from agents.follow_up_agent import FollowUpAgent
from models.models import OrchestrationResponse, ReasoningLog

class ServiceOrchestrator:
    def __init__(self):
        self.intent_agent = IntentAgent()
        self.discovery_agent = DiscoveryAgent()
        self.ranking_agent = RankingAgent()
        self.booking_agent = BookingAgent()
        self.notification_agent = NotificationAgent()
        self.follow_up_agent = FollowUpAgent()

    async def execute(self, user_id: str, query: str) -> OrchestrationResponse:
        logs = []
        
        # 1. Intent Understanding
        intent = await self.intent_agent.process(query, logs)
        
        # 2. Provider Discovery
        providers = await self.discovery_agent.process(intent, logs)
        
        # 3. Ranking
        ranked_providers = await self.ranking_agent.process(providers, logs)
        
        selected_provider = ranked_providers[0] if ranked_providers else None
        booking = None
        
        # If no provider is found, format the specific message requested by the user
        if not selected_provider:
            service = intent.service_type if intent.service_type and intent.service_type != "General" else "Service provider"
            loc = intent.location if intent.location and intent.location != "Unknown" else "your location"
            final_response = f"Sorry, any {service} does not exist near to you in {loc}."
        else:
            final_response = ""

        if selected_provider:
            # 4. Booking Simulation
            booking = await self.booking_agent.process(selected_provider, logs)
            
            # 5. Notification
            await self.notification_agent.process(booking, logs)
            
            # 6. Follow-Up
            follow_up_data = {
                "intent": intent,
                "provider": selected_provider,
                "booking": booking
            }
            final_response = await self.follow_up_agent.process(follow_up_data, logs)

        return OrchestrationResponse(
            intent=intent,
            providers=ranked_providers,
            selected_provider=selected_provider,
            booking=booking,
            logs=logs,
            final_response=final_response
        )
