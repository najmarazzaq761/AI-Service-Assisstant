from pydantic import BaseModel
from typing import List, Optional, Dict, Any

class ServiceRequest(BaseModel):
    user_id: str
    query: str
    language: str

class ServiceIntent(BaseModel):
    service_type: str
    location: str
    urgency: str
    details: Optional[str] = None
    language_detected: str

class UserRegistration(BaseModel):
    name: str
    address: str
    email: str
    contact_number: str
    password: str

class ProviderRegistration(BaseModel):
    name: str
    profession: str # Maps to service_type
    work_experience: str
    address: str # Maps to location
    email: str
    contact_number: str
    availability_hours: str
    password: str

class LoginRequest(BaseModel):
    email: str
    password: str

class Provider(BaseModel):
    id: str
    name: str
    service_type: str
    rating: float
    hourly_rate: float
    location: str
    availability: bool
    distance_km: Optional[float] = None
    email: Optional[str] = None
    contact_number: Optional[str] = None
    work_experience: Optional[str] = None
    availability_hours: Optional[str] = None
    password: Optional[str] = None

class BookingSimulation(BaseModel):
    booking_id: str
    provider_id: str
    status: str
    estimated_arrival: str

class ReasoningLog(BaseModel):
    agent: str
    action: str
    thought: str
    output: Any

class OrchestrationResponse(BaseModel):
    intent: ServiceIntent
    providers: List[Provider]
    selected_provider: Optional[Provider]
    booking: Optional[BookingSimulation]
    logs: List[ReasoningLog]
    final_response: str

class AdminStats(BaseModel):
    active_users: int
    active_providers: int
    active_bookings: int
    visitors: int
