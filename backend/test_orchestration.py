import asyncio
from core.orchestrator import ServiceOrchestrator
import os
import sys

# Ensure terminal can handle UTF-8 output
if sys.platform == "win32":
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

# Set dummy API key for testing to trigger mock mode
os.environ["GEMINI_API_KEY"] = "your_gemini_api_key_here"

async def test_flow():
    orchestrator = ServiceOrchestrator()
    queries = [
        "I need a plumber in Lahore",
        "Mujhe electrician chahiye",
        "صفائی والا لاہور"
    ]
    
    for query in queries:
        print(f"\n--- Testing Query: {query} ---")
        response = await orchestrator.execute("test_user", query)
        print(f"Final Response: {response.final_response}")
        print(f"Selected Provider: {response.selected_provider.name if response.selected_provider else 'None'}")
        print(f"Number of reasoning logs: {len(response.logs)}")

if __name__ == "__main__":
    asyncio.run(test_flow())
