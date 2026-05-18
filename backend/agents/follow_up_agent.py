import google.generativeai as genai
from agents.base_agent import BaseAgent
from models.models import ServiceIntent, Provider, BookingSimulation, ReasoningLog
import os

class FollowUpAgent(BaseAgent):
    def __init__(self):
        super().__init__("Follow-Up Agent")
        api_key = os.getenv("GEMINI_API_KEY")
        if api_key and api_key.strip() and "your" not in api_key.lower():
            genai.configure(api_key=api_key)
            try:
                self.model = genai.GenerativeModel('gemini-1.5-flash')
            except:
                self.model = None
        else:
            self.model = None

    async def process(self, data: dict, logs: list[ReasoningLog]) -> str:
        thought = "Generating a friendly, multilingual follow-up message for the user."
        
        intent = data.get("intent")
        provider = data.get("provider")
        booking = data.get("booking")
        language = intent.language_detected if intent else "en"

        if not self.model:
            # Mock fallback
            msg = f"Your {intent.service_type if intent else 'service'} is booked with {provider.name if provider else 'a provider'}. They will arrive at {booking.estimated_arrival if booking else 'soon'}."
            self.add_log(logs, "Follow-Up Generation (MOCK)", thought, msg)
            return msg

        prompt = f"""
        Generate a conversational confirmation message for a user in Pakistan.
        User Query Language: {language}
        Service: {intent.service_type}
        Provider: {provider.name}
        Arrival Time: {booking.estimated_arrival}
        
        The message should be polite and match the user's language style (English, Urdu, or Roman Urdu).
        Keep it brief.
        """

        response = self.model.generate_content(prompt)
        msg = response.text.strip()
        self.add_log(logs, "Follow-Up Generation", thought, msg)
        return msg
