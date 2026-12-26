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
    revenuecat_product_id: str = ""
    revenuecat_sat_android_key: str = ""
    sat_billing_webhook_secret: str = ""
    revenuecat_sat_product_id: str = ""
    revenuecat_sat_android_base_plan: str = ""
    revenuecat_sat_entitlement_id: str = "sat_pro"
    revenuecat_ios_key: str = ""
    revenuecat_android_key: str = ""
    supabase_auth_forward_ip: bool = False
    billing_webhook_secret: str = ""

    @property
    def pro_products(self) -> set[str]:
        return {p.strip() for p in self.revenuecat_product_id.split(",") if p.strip()}

    @property
    def sat_products(self) -> set[str]:
        product = self.revenuecat_sat_product_id.strip()
        plan = self.revenuecat_sat_android_base_plan.strip()
        if not product:
            return set()
        return {product, f"{product}:{plan}"} if plan else {product}

    @property
    def billing_environment(self) -> str:
        return "PRODUCTION" if self.app_env == "production" else "SANDBOX"

    def subscriber_key(self, exam: str) -> str:
        # The Android app key supports the v1 subscriber read and receipt POST.
        # Never enable legacy restores by setting a shared credential for SAT.
        if exam == "sat" and self.app_env == "production":
            return self.revenuecat_sat_android_key.strip() if self.sat_android_production_ready() else ""
        return self.revenuecat_secret_key.strip()

    def products_for(self, exam: str) -> set[str]:
        sat = self.sat_products
        if exam == "ged":
            return self.pro_products - sat
        if (exam == "sat" and sat and sat.isdisjoint(self.pro_products)
                and self.revenuecat_sat_entitlement_id.strip()
                and self.revenuecat_sat_entitlement_id != self.revenuecat_entitlement_id):
            return sat
        return set()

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

    def sat_android_production_ready(self) -> bool:
        """Keep invalid SAT credentials out of billing and independent of GED startup."""
        key = self.revenuecat_sat_android_key.strip()
        hook = self.sat_billing_webhook_secret.strip()
        return (
            self.app_env == "production"
            and not self.production_configuration_errors()
            and self.products_for("sat") == {"nebula_sat_pro", "nebula_sat_pro:monthly"}
            and self.revenuecat_sat_entitlement_id == "sat_pro"
            and key.startswith("goog_") and len(key) > 5
            and key.isascii() and not any(c.isspace() for c in key)
            and bool(hook) and hook.isascii() and not any(c.isspace() for c in hook)
            and hook not in {
                key, self.billing_webhook_secret.strip(), self.revenuecat_secret_key.strip(),
                self.revenuecat_android_key.strip(), self.revenuecat_ios_key.strip(),
            }
        )

    @property
    def jwks_url(self) -> str:
        base = self.supabase_url.rstrip("/")
        return f"{base}/auth/v1/.well-known/jwks.json"


@lru_cache
def get_settings() -> Settings:
    return Settings()
