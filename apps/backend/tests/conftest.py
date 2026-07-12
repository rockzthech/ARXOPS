import os

os.environ.setdefault(
    "ARXOPS_DATABASE_URL", "postgresql+asyncpg://arxops:arxops@localhost:5432/arxops"
)
os.environ.setdefault("ARXOPS_REDIS_URL", "redis://localhost:6379/0")
