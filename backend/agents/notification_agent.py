from agents.base_agent import BaseAgent
from models.models import BookingSimulation, ReasoningLog

class NotificationAgent(BaseAgent):
    def __init__(self):
        super().__init__("Notification Agent")

    async def process(self, booking: BookingSimulation, logs: list[ReasoningLog]) -> str:
        thought = "Sending notification to user and provider."
        
        notification_msg = f"Booking {booking.booking_id} is confirmed! Provider will arrive by {booking.estimated_arrival}."
        
        # In a real app, this would use Firebase Cloud Messaging (FCM)
        self.add_log(logs, "Notification Sent", thought, {"message": notification_msg, "channel": "Push Notification"})
        return notification_msg
