import unittest
from fastapi import HTTPException
from app import calculate_progression_sum, get_sum


class TestArithmeticProgression(unittest.TestCase):
    def test_sum_zero_elements(self):
        self.assertEqual(calculate_progression_sum(0), 0)

    def test_sum_single_element(self):
        self.assertEqual(calculate_progression_sum(1), 4)

    def test_sum_multiple_elements(self):
        # 4 + 7 + 10 = 21
        self.assertEqual(calculate_progression_sum(3), 21)
        # 4 + 7 + 10 + 13 + 16 = 50
        self.assertEqual(calculate_progression_sum(5), 50)

    def test_negative_n_raises_value_error(self):
        with self.assertRaises(ValueError):
            calculate_progression_sum(-1)
        with self.assertRaises(ValueError):
            calculate_progression_sum(-25)

    def test_api_endpoint_valid_and_invalid(self):
        self.assertEqual(get_sum(3), {"n": 3, "sum": 21})
        with self.assertRaises(HTTPException) as ctx:
            get_sum(-2)
        self.assertEqual(ctx.exception.status_code, 400)


if __name__ == "__main__":
    unittest.main()