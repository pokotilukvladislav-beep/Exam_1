def calculate_progression_sum(n: int) -> int:
    """Обчислює суму перших n членів прогресії X_n = 4, 7, 10..."""
    if n < 0:
        raise ValueError("Помилка: значення n не може бути від'ємним (n < 0).")
    return n * (3 * n + 5) // 2


def interactive_menu() -> None:
    while True:
        print("\n=== Арифметична прогресія: 4, 7, 10, ... ===")
        print("1. Обчислити суму перших n членів")
        print("2. Вийти")

        choice = input("Оберіть дію (1 або 2): ").strip()

        if choice == "2":
            print("Роботу програми завершено.")
            break
        elif choice == "1":
            raw_n = input("Введіть ціле число n (n >= 0): ").strip()
            try:
                n = int(raw_n)
                result = calculate_progression_sum(n)
                print(f"Результат: сума перших {n} членів = {result}")
            except ValueError as err:
                print(f"Виняток ValueError: {err}")
        else:
            print("Невідома команда. Введіть 1 або 2.")


if __name__ == "__main__":
    interactive_menu()