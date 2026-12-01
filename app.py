from fastapi import FastAPI, HTTPException

app = FastAPI(title="API суми арифметичної прогресії")


def calculate_progression_sum(n: int) -> int:
    """Обчислює суму перших n членів прогресії X_n = 4, 7, 10..."""
    if n < 0:
        raise ValueError("Параметр n не може бути від'ємним (n < 0)")
    return n * (3 * n + 5) // 2


@app.get("/")
def root():
    return {"status": "ok", "progression": "4, 7, 10, ..."}


@app.get("/sum")
def get_sum(n: int):
    try:
        result = calculate_progression_sum(n)
        return {"n": n, "sum": result}
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc))