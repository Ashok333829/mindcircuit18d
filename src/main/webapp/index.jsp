from dataclasses import dataclass


@dataclass(frozen=True)
class LineItem:
    name: str
    quantity: int
    unit_price: float

    @property
    def total(self) -> float:
        return self.quantity * self.unit_price


def render_invoice(client: str, items: list[LineItem], tax_rate: float = 0.08) -> str:
    subtotal = sum(item.total for item in items)
    tax = subtotal * tax_rate
    grand_total = subtotal + tax

    lines = [
        f"INVOICE FOR: {client}",
        "=" * 44,
        f"{'ITEM':<22} {'QTY':>4} {'PRICE':>8} {'TOTAL':>8}",
        "-" * 44,
    ]

    for item in items:
        lines.append(
            f"{item.name:<22} {item.quantity:>4} "
            f"${item.unit_price:>7.2f} ${item.total:>7.2f}"
        )

    lines.extend([
        "-" * 44,
        f"{'Subtotal:':<35} ${subtotal:>7.2f}",
        f"{f'Tax ({tax_rate:.0%}):':<35} ${tax:>7.2f}",
        f"{'Total Due:':<35} ${grand_total:>7.2f}",
    ])

    return "\n".join(lines)


if __name__ == "__main__":
    sample_items = [
        LineItem("UI Wireframes", 1, 450.00),
        LineItem("Frontend Setup", 3, 120.00),
        LineItem("Accessibility Audit", 1, 200.00),
    ]
    print(render_invoice("Northstar Studio", sample_items))
