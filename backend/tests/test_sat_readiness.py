from pathlib import Path
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app


def client_for(**overrides):
    values = dict(
        app_env="production",
        supabase_url="https://fixture.invalid",
        supabase_anon_key="fixture-public",
        supabase_service_role_key="fixture-service",
        revenuecat_product_id="legacy",
        revenuecat_sat_product_id="nebula_sat_pro",
        revenuecat_sat_android_base_plan="monthly",
        revenuecat_sat_entitlement_id="sat_pro",
        revenuecat_sat_android_key="goog_fixture",
        sat_billing_webhook_secret="fixture-webhook",
    )
    settings = Settings(_env_file=None, **(values | overrides))
    app = create_app()
    app.dependency_overrides[get_settings] = lambda: settings
    return TestClient(app)


def test_sat_probe_leaves_legacy_readiness_available():
    legacy = client_for(revenuecat_sat_product_id="", revenuecat_secret_key="")
    assert legacy.get("/ready").status_code == 200
    assert legacy.get("/ready/sat").status_code == 503
    response = client_for().get("/ready/sat")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"


@pytest.mark.parametrize("changes", [
    {"app_env": "development"},
    {"revenuecat_sat_product_id": "other"},
    {"revenuecat_sat_android_base_plan": "annual"},
    {"revenuecat_product_id": "legacy,nebula_sat_pro:monthly"},
    {"revenuecat_sat_entitlement_id": "nebula_pro"},
    {"revenuecat_sat_android_key": "", "revenuecat_ios_key": "ios_fixture"},
    {"revenuecat_sat_android_key": "test_fixture"},
    {"billing_webhook_secret": "fixture-webhook"},
    {"sat_billing_webhook_secret": "Bearer fixture-webhook"},
    {"sat_billing_webhook_secret": ""},
    {"sat_billing_webhook_secret": "goog_fixture"},
    {"revenuecat_secret_key": "fixture-webhook"},
    {"supabase_service_role_key": ""},
])
def test_sat_probe_fails_without_exposing_settings(changes):
    response = client_for(**changes).get("/ready/sat")
    assert response.status_code == 503
    assert response.json() == {"detail": "SAT configuration is incomplete"}


def test_render_overlay_and_production_webhook():
    example = Path(__file__).resolve().parents[2] / "deploy/render-sat.env.example"
    with patch.dict("os.environ", {}, clear=True):
        shared = dict(
            app_env="production",
            SUPABASE_URL="https://fixture.invalid",
            SUPABASE_ANON_KEY="fixture-public",
            supabase_service_role_key="fixture-service",
            revenuecat_product_id="legacy",
        )
        incomplete = Settings(_env_file=example, **shared)
        assert not incomplete.sat_android_production_ready()
        assert not incomplete.production_configuration_errors()
        assert not incomplete.subscriber_key("sat")
        config = Settings(
            _env_file=example, **shared, revenuecat_sat_android_key="goog_fixture",
            sat_billing_webhook_secret="fixture-webhook",
        )
    assert config.sat_android_production_ready()
    assert config.products_for("ged") == {"legacy"}
    with patch("app.main.get_settings", new=lambda: config):
        app = create_app()
    app.dependency_overrides[get_settings] = lambda: config
    path = "/study-hub/entitlement/webhook"
    with TestClient(app) as client:
        for probe in ("/health", "/ready", "/ready/sat"):
            assert client.get(probe).status_code == 200
        assert client.post(path, json={}).status_code == 401
        for kind in ("RENEWAL", "TRANSFER"):
            event = dict(type=kind, product_id="nebula_sat_pro", environment="SANDBOX")
            response = client.post(path, headers={"Authorization": "Bearer fixture-webhook"},
                                   json={"event": event})
            assert response.json() == {"status": "ignored"}
