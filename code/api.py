from fastapi import FastAPI
from fastapi import HTTPException, status
from fastapi.middleware.cors import CORSMiddleware

from pydantic import BaseModel


Assobio = FastAPI (title = "Assobio API")
Assobio.add_middleware (
    CORSMiddleware,
    allow_origins = ["http://localhost:5173"],
    allow_credentials = True,
    allow_methods = ["*"],
    allow_headers = ["*"]
)


class API_Teste_OUT (BaseModel):
    # Isto é o que deve sair da API
    message: str
    success: bool

@Assobio.get ("/teste", response_model = API_Teste_OUT)
def teste ():
    return {
        "message": f"Message: c",
        "success": True
    }





class API_Teste_IN (BaseModel):
    # Isto é o que deve entrar na API
    message: str
    language: str
    num1: int
    num2: int

class API_Teste_OUT_2 (BaseModel):
    add: int
    minus: int
    multi: int
    success: bool

@Assobio.post ("/teste/post", response_model = API_Teste_OUT_2)
def teste (data: API_Teste_IN):
    return {
        "add": data.num1 + data.num2,
        "minus": data.num1 - data.num2,
        "multi": data.num1 * data.num2,
        "success": True
    }