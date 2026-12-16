from fastapi.testclient import TestClient
from app import create_app

def test_signup_login_post(tmp_path):
    app = create_app(tmp_path / "test.db")
    with TestClient(app) as client:
        client.post("/create_user", data={"username": "tester", "password": "pw", "confirm": "pw"})
        client.post("/login", data={"username": "tester", "password": "pw"})
        client.post("/create_message", data={"message": "hello from my test"})
        page = client.get("/")
        assert "hello from my test" in page.text
        assert "tester" in page.text

def test_rejected_requests(tmp_path):
    app = create_app(tmp_path / "test.db")
    with TestClient(app) as client:
        client.post("/create_user", data={"username": "tester", "password": "pw", "confirm": "pw"})
        client.post("/login", data={"username": "tester", "password": "wrong"})
        page = client.get("/")
        assert "Logout" not in page.text
        client.post("/create_message", data={"message": "sneaky post"})
        page = client.get("/")
        assert "sneaky post" not in page.text

def test_sql_injection(tmp_path):
    app = create_app(tmp_path / "test.db")
    with TestClient(app) as client:
        client.post("/create_user", data={"username": "tester", "password": "pw", "confirm": "pw"})
        client.post("/login", data={"username": "tester", "password": "' OR '1'='1"})
        page = client.get("/")
        assert "Logout" not in page.text
        client.post("/login", data={"username": "tester", "password": "pw"})
        page = client.get("/")
        assert "Logout" in page.text