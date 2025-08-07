from robot.api.deco import keyword

class Validator:

    @keyword("Validate IBAN with MOD97")
    def check_iban_mod97(self, iban: str) -> bool:
        iban = iban.replace(" ", "")
        if len(iban)<4 or not iban.isalnum():
            return False
        try:
            control = int(iban[2:4])
            if not (2 <= control <= 98):
                return False
        except ValueError:
            return False
        rearranged_iban = iban[4:] + iban[:4]
        numeric_iban = ""
        for char in rearranged_iban:
            if char.isalpha():
                numeric_iban += str(ord(char) - 55)
            else:
                numeric_iban += char
        try:
            iban_number = int(numeric_iban)
            return iban_number % 97 == 1
        except ValueError:
            return False