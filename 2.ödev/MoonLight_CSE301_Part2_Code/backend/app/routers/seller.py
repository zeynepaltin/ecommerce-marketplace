"""CSE 301 Database Management - Fall 2026 - Project Part 2
Multi-Vendor E-Commerce Marketplace - Group: Moon Light

Group members (Name Surname - Student Number):
  Mehmet Çolaker - 220610028, Emre Sefa Kazan - 230610019,
  Ahmet Yasin Akyüz - 230610015, Hüseyin Gürses - 230610029,
  Zeynep Sümeyra Altın - 230610005, Ulaş Budak - 25060902060

Seller pages: dashboard, product and stock management, shipments.
"""
from decimal import Decimal, InvalidOperation
from itertools import groupby

from fastapi import APIRouter, Depends, Form, Request

from ..database import Database, DatabaseError, get_db
from ..repositories import CatalogRepository, SellerRepository
from ..session import SessionManager, require_role
from ..web import redirect, render

router = APIRouter(prefix="/seller")
seller_only = require_role("SELLER")


def to_price(text: str):
    try:
        return Decimal(text.replace(",", "."))
    except (InvalidOperation, AttributeError):
        return None


def run(request: Request, action, success: str):
    try:
        action()
        SessionManager.flash(request, success)
    except DatabaseError as e:
        SessionManager.flash(request, e.message, "danger")


@router.get("")
def dashboard(request: Request, user=Depends(seller_only), db: Database = Depends(get_db)):
    repo = SellerRepository(db)
    return render(request, "seller/dashboard.html", stats=repo.dashboard(user["seller_id"]),
                  top=repo.top_products(user["seller_id"], 5))


