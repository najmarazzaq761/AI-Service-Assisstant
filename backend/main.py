from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
import uvicorn
import uuid
from core.orchestrator import ServiceOrchestrator
from models.models import ServiceRequest, OrchestrationResponse, UserRegistration, ProviderRegistration, Provider, AdminStats, LoginRequest
from db.mock_data import MOCK_USERS, MOCK_PROVIDERS, MOCK_BOOKINGS, save_db
app = FastAPI(title="AI Service Orchestrator API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Allows all origins (good for local dev)
    allow_credentials=True,
    allow_methods=["*"],  # Allows all methods
    allow_headers=["*"],  # Allows all headers
)
orchestrator = ServiceOrchestrator()

@app.get("/")
async def root():
    return {"message": "Welcome to AI Service Orchestrator API - Team AiGineers"}

@app.post("/orchestrate", response_model=OrchestrationResponse)
async def orchestrate_service(request: ServiceRequest):
    try:
        response = await orchestrator.execute(request.user_id, request.query)
        return response
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/register/user")
async def register_user(user: UserRegistration):
    try:
        new_user = user.dict()
        new_user['id'] = f"u-{uuid.uuid4().hex[:8]}"
        MOCK_USERS.append(new_user)
        save_db()
        return {"message": "User registered successfully", "user_id": new_user['id']}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/register/provider")
async def register_provider(provider_reg: ProviderRegistration):
    try:
        new_provider = Provider(
            id=f"p-{uuid.uuid4().hex[:8]}",
            name=provider_reg.name,
            service_type=provider_reg.profession,
            rating=5.0, # default rating
            hourly_rate=500, # default rate
            location=provider_reg.address,
            availability=True,
            email=provider_reg.email,
            contact_number=provider_reg.contact_number,
            work_experience=provider_reg.work_experience,
            availability_hours=provider_reg.availability_hours,
            password=provider_reg.password
        )
        MOCK_PROVIDERS.append(new_provider)
        save_db()
        return {"message": "Provider registered successfully", "provider_id": new_provider.id}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/login/user")
async def login_user(login_data: LoginRequest):
    for user in MOCK_USERS:
        if user.get("email") == login_data.email and user.get("password") == login_data.password:
            return {"message": "Login successful", "user_id": user.get("id"), "role": "user"}
    raise HTTPException(status_code=401, detail="Invalid credentials")

@app.post("/login/provider")
async def login_provider(login_data: LoginRequest):
    for provider in MOCK_PROVIDERS:
        if provider.email == login_data.email and provider.password == login_data.password:
            return {"message": "Login successful", "provider_id": provider.id, "role": "provider"}
    raise HTTPException(status_code=401, detail="Invalid credentials")

@app.post("/login/admin")
async def login_admin(login_data: LoginRequest):
    if login_data.email == "admin@aigineers.com" and login_data.password == "admin":
        return {"message": "Login successful", "role": "admin"}
    raise HTTPException(status_code=401, detail="Invalid credentials")

@app.get("/admin/dashboard", response_model=AdminStats)
async def get_admin_dashboard():
    try:
        stats = AdminStats(
            active_users=len(MOCK_USERS),
            active_providers=len(MOCK_PROVIDERS),
            active_bookings=len(MOCK_BOOKINGS),
            visitors=150 # Mock visitor count
        )
        return stats
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
