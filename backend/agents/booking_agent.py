import uuid
from datetime import datetime, timedelta
from agents.base_agent import BaseAgent
from models.models import Provider, BookingSimulation, ReasoningLog
from db.mock_data import MOCK_BOOKINGS, save_db

class BookingAgent(BaseAgent):
    def __init__(self):
        super().__init__("Booking Agent")

    async def process(self, provider: Provider, logs: list[ReasoningLog]) -> BookingSimulation:
        thought = f"Simulating booking request for {provider.name}."
        
        # Simulate a successful booking
        booking_id = f"BK-{uuid.uuid4().hex[:8].upper()}"
        arrival_time = (datetime.now() + timedelta(minutes=45)).strftime("%I:%M %p")
        
        booking = BookingSimulation(
            booking_id=booking_id,
            provider_id=provider.id,
            status="Confirmed",
            estimated_arrival=arrival_time
        )
        
        MOCK_BOOKINGS.append(booking.dict())
        save_db()
        
        self.add_log(logs, "Booking Simulation", thought, booking.dict())
        return booking
