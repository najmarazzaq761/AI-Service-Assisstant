# AI Service Orchestrator for Informal Economy
**Team Name:** AiGineers

## Overview
This project is a hackathon-level MVP of an agentic AI system designed to bridge the gap between service providers in the informal economy and users in Pakistan. It supports English, Urdu, and Roman Urdu queries.

## Architecture
The system uses a **Multi-Agent Orchestration** architecture built with FastAPI and Google Gemini.

### Agents
1. **Intent Understanding Agent**: Parses multilingual queries into structured intent.
2. **Provider Discovery Agent**: Finds matching providers in the local area.
3. **Ranking Agent**: Scores providers based on rating, distance, and availability.
4. **Booking Agent**: Simulates the booking process.
5. **Notification Agent**: Handles status updates (FCM simulation).
6. **Follow-Up Agent**: Generates conversational multilingual confirmation.

## Tech Stack
- **Frontend:** Flutter
- **Backend:** FastAPI (Python)
- **AI:** Google Gemini API
- **Database:** Firebase (Simulation & Mock Data)

## Setup Instructions

### Backend Setup
1. Navigate to the `backend` directory.
2. Create a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Configure environment variables in a `.env` file (see `.env.example`):
   ```env
   GEMINI_API_KEY=your_key
   ```
5. Run the server:
   ```bash
   python main.py
   ```

### Frontend Setup
1. Ensure Flutter is installed.
2. Navigate to the `frontend` directory.
3. Update `lib/services/api_service.dart` with your backend server's IP address.
4. Run the app:
   ```bash
   flutter run
   ```

## Example Queries
- **English**: "I need a plumber for my kitchen leak in Gulberg."
- **Roman Urdu**: "Mujhe electrician chahiye DHA phase 5 mein switch theek karne ke liye."
- **Urdu**: "مجھے لاہور میں صفائی کرنے والے کی ضرورت ہے۔"

## AI Reasoning Logs
The app features a transparency layer where users can see the "thought process" of each agent in real-time, enhancing trust in the AI orchestration.
