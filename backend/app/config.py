from functools import lru_cache
from typing import Literal
from urllib.parse import urlsplit

from pydantic import AliasChoices, Field
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

    supabase_url: str = Field(
        default="",
        validation_alias=AliasChoices("SUPABASE_URL", "NEXT_PUBLIC_SUPABASE_URL"),
    )
    supabase_anon_key: str = Field(
        default="",
        validation_alias=AliasChoices(
            "SUPABASE_ANON_KEY",
            "SUPABASE_PUBLISHABLE_KEY",
            "NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY",
        ),
    )
    supabase_service_role_key: str = ""
    supabase_jwt_secret: str = ""
    app_env: Literal["development", "production"] = "development"
    backend_cors_origins: str = "http://localhost:3000"
    revenuecat_secret_key: str = ""
    revenuecat_entitlement_id: str = "pro"
    revenuecat_product_id: str = "jlpt_n5_pro_monthly"
    billing_webhook_secret: str = ""

    @property
    def cors_origins_list(self) -> list[str]:
        return [origin.strip() for origin in self.backend_cors_origins.split(",") if origin.strip()]

    def production_configuration_errors(self) -> list[str]:
        errors = []
        try:
            url = urlsplit(self.supabase_url)
            if url.scheme != "https" or not url.hostname or url.username or url.password:
                errors.append("SUPABASE_URL must be an HTTPS URL")
        except ValueError:
            errors.append("SUPABASE_URL must be an HTTPS URL")
        if not self.supabase_anon_key.strip():
            errors.append("SUPABASE_ANON_KEY is required")
        if not self.supabase_service_role_key.strip():
            errors.append("SUPABASE_SERVICE_ROLE_KEY is required")
        if "*" in self.cors_origins_list:
            errors.append("BACKEND_CORS_ORIGINS must list explicit origins")
        return errors

    @property
    def jwks_url(self) -> str:
        base = self.supabase_url.rstrip("/")
        return f"{base}/auth/v1/.well-known/jwks.json"


@lru_cache
def get_settings() -> Settings:
    return Settings()
