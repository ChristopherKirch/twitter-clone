"""Server setup is supplied. Add your routes inside create_app."""
from contextlib import asynccontextmanager, contextmanager
from pathlib import Path
import sqlite3
import secrets
from fastapi import FastAPI, Request, Form
from fastapi.responses import RedirectResponse
from fastapi.staticfiles import StaticFiles
from fastapi.templating import Jinja2Templates
from db_create import initialize_database
from markdown_it import MarkdownIt

HERE = Path(__file__).resolve().parent


@contextmanager
def connect(request):
    """Use with connect(request) as db to save changes and close the connection."""
    connection = sqlite3.connect(request.app.state.database_path)
    connection.row_factory = sqlite3.Row
    try:
        with connection:
            yield connection
    finally:
        connection.close()

def create_app(database_path="social.db"):
    # Initialization waits until the server or TestClient starts this app.
    # Importing this module does not open the normal database.
    @asynccontextmanager
    async def lifespan(app):
        initialize_database(app.state.database_path)
        yield

    app = FastAPI(lifespan=lifespan)
    app.state.database_path = Path(database_path).resolve()
    app.mount("/static", StaticFiles(directory=HERE / "static"), name="static")
    templates = Jinja2Templates(directory=HERE / "templates")
    md = MarkdownIt("js-default")
    templates.env.filters["markdown"] = md.render

    @app.get("/health")
    def health():
        return {"status": "ready"}

    # Add the five HTML routes here, before return app.
    # Use connect(request) whenever a route needs the database.
    # Use templates.TemplateResponse to render your HTML files.
    @app.get("/login")
    def Login (request: Request):
        return templates.TemplateResponse(request=request,
                               name="login.html", context={})

    @app.get("/logout")
    def Logout(request: Request):
        token = request.cookies.get('session')
        if token in sessions:
            del sessions[token]
        response = RedirectResponse("/", status_code=303)
        response.delete_cookie('session')
        return response

    @app.get("/create_message")
    def Create_Message (request: Request):
        token = request.cookies.get('session')
        username = sessions.get(token)
        if username is None:
            return RedirectResponse("/login", status_code=303)
        return templates.TemplateResponse(request=request,
                                          name="create_message.html", context={"logged_in": True})

    @app.post("/create_message")
    def create_message_submit(request: Request,
                              message: str = Form('')):
        token = request.cookies.get('session')
        username = sessions.get(token)
        if username is None:
            return RedirectResponse("/login", status_code=303)
        with connect(request) as db:
            user = db.execute("SELECT id FROM users WHERE username = ?",
                              [username]).fetchone()
            db.execute("INSERT INTO messages (sender_id, message) VALUES (?, ?)",
                       [user['id'], message])

        return RedirectResponse("/", status_code=303)

    @app.get("/create_user")
    def Create_user (request: Request):
        return templates.TemplateResponse(request=request,
                               name="create_user.html", context={})

    @app.post("/create_user")
    def create_user_submit(request: Request,
                        username: str = Form(''),
                        password: str = Form(''),
                        confirm: str = Form('')):
        if password != confirm:
            return templates.TemplateResponse(request=request, name="create_user.html", context={"error": "passwords do not match"})

        with connect(request) as db:
            taken = db.execute("SELECT id FROM users WHERE username = ?",
                            [username]).fetchone()
            if taken is not None:
                return templates.TemplateResponse(request=request, name="create_user.html", context={"error": "username taken"})

            db.execute("INSERT INTO users (username, password) VALUES (?,?)",
                    [username, password])

        return RedirectResponse ("/login", status_code=303)


    sessions = {}

    @app.post("/login")
    def login_subit(request: Request,
                    username: str = Form(''),
                    password: str = Form('')):
        with connect(request) as db:
            user = db.execute("SELECT id FROM users WHERE username = ? AND password = ?",
                            [username, password]).fetchone()
        if user is None:
            return templates.TemplateResponse(request=request, name="login.html",
                                            context={"error": "Wrong username and password"})

        token = secrets.token_urlsafe(32)
        sessions[token] = username
        response = RedirectResponse("/", status_code=303)
        response.set_cookie("session", token, httponly=True, samesite="lax")
        return response

    @app.get("/search")
    def Search (request: Request):
        q = request.query_params.get('q', '')
        with connect(request) as db:
            rows = db.execute("""
                SELECT messages.id, messages.message, messages.created_at, users.username
                FROM messages
                JOIN users ON messages.sender_id = users.id
                WHERE messages.message LIKE ?
                ORDER BY messages.created_at DESC, messages.id DESC
            """, ['%' + q + '%']).fetchall()
        token = request.cookies.get('session')
        username = sessions.get(token)
        return templates.TemplateResponse(request=request, name="search.html",
                                          context={"posts": rows, "logged_in": username is not None})

    @app.get("/")
    def Home (request: Request):
        page = int(request.query_params.get('page', '1'))
        with connect(request) as db:
            rows = db.execute("""
                SELECT messages.id, messages.message, messages.created_at, users.username
                FROM messages
                JOIN users ON messages.sender_id = users.id
                ORDER BY messages.created_at DESC, messages.id DESC
                LIMIT ? OFFSET ?
            """, [50, (page - 1) * 50]).fetchall()
        token = request.cookies.get('session')
        username = sessions.get(token)
        return templates.TemplateResponse(request=request, name="index.html",
                                          context={"posts": rows, "logged_in": username is not None, "page": page})

    @app.get("/user/{username}")
    def profile(request: Request, username: str):
        with connect(request) as db:
            user = db.execute("SELECT description FROM users WHERE username = ?",
                              [username]).fetchone()
            rows = db.execute("""
                SELECT messages.id, messages.message, messages.created_at, users.username
                FROM messages
                JOIN users ON messages.sender_id = users.id
                WHERE users.username = ?
                ORDER by messages.created_at DESC, messages.id DESC
            """, [username]).fetchall()
        token = request.cookies.get('session')
        current = sessions.get(token)
        return templates.TemplateResponse(request=request, name="profile.html", context={
            "posts": rows,
            "description": user['description'] if user else None,
            "profile_name": username,
            "logged_in": current is not None,
            "is_owner": current == username,
        })

    @app.post("/user/{username}")
    def save_description(request: Request, username: str,
                         description: str = Form('')):
        token = request.cookies.get('session')
        current = sessions.get(token)
        if current != username:
            return RedirectResponse("/login", status_code=303)
        with connect(request) as db:
            db.execute("UPDATE users SET description = ? WHERE username = ?",
                       [description, username])
        return RedirectResponse("/user/" + username, status_code=303)

    return app

app = create_app()
