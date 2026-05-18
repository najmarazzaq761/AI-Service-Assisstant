import json
import google.generativeai as genai
from agents.base_agent import BaseAgent
from models.models import ServiceIntent, ReasoningLog
import os
from dotenv import load_dotenv

load_dotenv()

class IntentAgent(BaseAgent):
    def __init__(self):
        super().__init__("Intent Understanding Agent")
        api_key = os.getenv("GEMINI_API_KEY")
        if api_key and api_key.strip() and "your" not in api_key.lower():
            genai.configure(api_key=api_key)
            try:
                self.model = genai.GenerativeModel('gemini-1.5-flash')
            except:
                self.model = None
        else:
            self.model = None

    async def process(self, query: str, logs: list[ReasoningLog]) -> ServiceIntent:
        thought = "Analyzing user query to extract service type, location, and urgency. Supporting English, Urdu, and Roman Urdu."
        
        if not self.model:
            # Mock fallback for demonstration if no API key
            self.add_log(logs, "Intent Extraction (MOCK)", thought, "No API Key provided. Using fallback logic.")
            return ServiceIntent(
                service_type="Plumber",
                location="Lahore",
                urgency="Medium",
                language_detected="en"
            )

        prompt = f"""
        Analyze the following service request query from a user in Pakistan:
        "{query}"

        Extract the following information in JSON format:
        - service_type (e.g., Plumber, Electrician, Cleaner, etc.)
        - location (neighborhood or city)
        - urgency (High, Medium, Low)
        - details (any specific problem mentioned)
        - language_detected (en, ur, roman_ur)

        Return ONLY the JSON object.
        """

        response = self.model.generate_content(prompt)
        try:
            # Simple cleanup of response text in case of markdown blocks
            text = response.text.strip().replace("```json", "").replace("```", "")
            data = json.loads(text)
            intent = ServiceIntent(**data)
            self.add_log(logs, "Intent Extraction", thought, data)
            return intent
        except Exception as e:
            self.add_log(logs, "Intent Extraction Error", thought, str(e))
            # Fallback
            return ServiceIntent(
                service_type="General",
                location="Unknown",
                urgency="Medium",
                language_detected="unknown"
            )
