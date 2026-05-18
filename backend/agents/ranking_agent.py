from agents.base_agent import BaseAgent
from models.models import Provider, ReasoningLog

class RankingAgent(BaseAgent):
    def __init__(self):
        super().__init__("Ranking Agent")

    async def process(self, providers: list[Provider], logs: list[ReasoningLog]) -> list[Provider]:
        if not providers:
            self.add_log(logs, "Ranking", "Ranking providers based on rating and distance.", "No providers to rank.")
            return []

        import re

        def extract_years(exp: str) -> int:
            if not exp: return 0
            match = re.search(r'\d+', exp)
            return int(match.group()) if match else 0

        # Scoring: rating * 0.5 + experience * 0.3 - distance * 0.2
        # Higher rating and experience is better. Lower distance is better.
        ranked = sorted(
            providers,
            key=lambda p: (p.rating * 0.5) + (extract_years(p.work_experience) * 0.3) - ((p.distance_km or 10) * 0.2),
            reverse=True
        )
        
        top_provider = ranked[0]
        years_exp = extract_years(top_provider.work_experience)
        
        # Advanced Reasoning Generation
        thought = (
            f"Analyzed {len(providers)} available providers. "
            f"Selected {top_provider.name} as the best match. "
            f"Reasoning: {top_provider.name} has an impressive {years_exp} years of experience and a high rating of {top_provider.rating} stars. "
            f"This provider offered the most reliable and optimal balance of expertise and proximity compared to others."
        )
        
        output = [p.dict() for p in ranked]
        self.add_log(logs, "Provider Ranking", thought, f"Top Pick: {top_provider.name}")
        return ranked
