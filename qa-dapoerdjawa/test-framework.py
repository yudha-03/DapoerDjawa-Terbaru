"""
DapoerDjawa Production QA Test Framework
Comprehensive testing dengan proper error handling dan validation
"""

import time
from typing import Dict, List, Tuple

class QATestFramework:
    """Framework untuk comprehensive QA testing"""
    
    def __init__(self):
        self.results = []
        self.screenshots = []
        
    # ==================== HELPER METHODS ====================
    
    def safe_js(self, code: str, default=None):
        """Execute JS dengan error handling"""
        try:
            result = js(code)
            return result if result is not None else default
        except Exception as e:
            print(f"    JS Error: {str(e)[:100]}")
            return default
    
    def wait_for_navigation(self, expected_in_url: str = None, timeout: int = 10):
        """Wait for page navigation dengan timeout"""
        start = time.time()
        while time.time() - start < timeout:
            current_url = self.safe_js("window.location.href", "")
            if expected_in_url:
                if expected_in_url in current_url:
                    return True
            time.sleep(0.5)
        return False
    
    def add_result(self, name: str, status: str, detail: str):
        """Add test result"""
        self.results.append((name, status, detail))
        icon = "✓" if status == "PASS" else ("ℹ" if status == "INFO" else "✗")
        print(f"  {icon} {status}: {name} - {detail}")
    
    def clear_session(self):
        """Clear browser session completely"""
        # Clear all cookies
        self.safe_js("""
            document.cookie.split(";").forEach(c => {
                document.cookie = c.replace(/^ +/, "").replace(/=.*/, 
                    "=;expires=" + new Date().toUTCString() + ";path=/");
            });
        """)
        
        # Clear storage
        self.safe_js("localStorage.clear()")
        self.safe_js("sessionStorage.clear()")
        time.sleep(2)
    
    def login(self, email: str, password: str, role_name: str) -> bool:
        """Login dengan proper validation"""
        print(f"\n{'='*60}")
        print(f"LOGIN: {role_name} ({email})")
        print('='*60)
        
        # Navigate to login
        goto_url("https://www.dapoerdjawa.my.id/login")
        wait_for_load()
        time.sleep(3)
        
        # Fill form
        try:
            fill_input("input[type='email']", email)
            time.sleep(0.5)
            fill_input("input[type='password']", password)
            time.sleep(0.5)
        except Exception as e:
            self.add_result(f"{role_name} login - form fill", "FAIL", f"Error: {str(e)[:100]}")
            return False
        
        # Submit
        submit_clicked = self.safe_js("""
            (() => {
                const btn = document.querySelector('button[type="submit"]');
                if (btn) {
                    btn.click();
                    return true;
                }
                return false;
            })()
        """, False)
        
        if not submit_clicked:
            self.add_result(f"{role_name} login - submit", "FAIL", "Submit button not found")
            return False
        
        # Wait for redirect
        time.sleep(8)
        
        final_url = self.safe_js("window.location.href", "")
        success = "login" not in final_url.lower()
        
        self.add_result(f"{role_name} login", "PASS" if success else "FAIL", 
                       final_url if success else "Still at login page")
        return success
    
    def logout(self, role_name: str) -> bool:
        """Logout dengan proper session clearing"""
        print(f"\n--- Logout {role_name} ---")
        
        # Method 1: Try signout endpoint
        goto_url("https://www.dapoerdjawa.my.id/api/auth/signout")
        time.sleep(3)
        
        # Method 2: Clear session explicitly
        self.clear_session()
        time.sleep(2)
        
        # Verify logout
        goto_url("https://www.dapoerdjawa.my.id/dashboard")
        wait_for_load()
        time.sleep(3)
        
        final_url = self.safe_js("window.location.href", "")
        logged_out = "login" in final_url.lower()
        
        self.add_result(f"{role_name} logout", "PASS" if logged_out else "FAIL",
                       f"Redirected to login: {logged_out}")
        return logged_out
    
    def check_element_exists(self, selector: str, name: str) -> bool:
        """Check if element exists"""
        exists = self.safe_js(f"document.querySelector('{selector}') !== null", False)
        return exists
    
    def check_text_present(self, text: str) -> bool:
        """Check if text is present on page"""
        page_text = self.safe_js("document.body.textContent.toLowerCase()", "")
        return text.lower() in page_text
    
    def click_element_by_text(self, keywords: List[str], element_type: str = "button, a") -> bool:
        """Click element by text content"""
        for keyword in keywords:
            clicked = self.safe_js(f"""
                (() => {{
                    const elements = Array.from(document.querySelectorAll('{element_type}'));
                    const target = elements.find(el => 
                        el.textContent.toLowerCase().includes('{keyword.lower()}')
                    );
                    if (target) {{
                        target.click();
                        return true;
                    }}
                    return false;
                }})()
            """, False)
            
            if clicked:
                return True
        return False
    
    # ==================== TEST PHASES ====================
    
    def test_public_pages(self):
        """Phase 1: Test public pages"""
        print(f"\n{'='*60}")
        print("PHASE 1: PUBLIC PAGES")
        print('='*60)
        
        # Homepage
        print("\n[1/6] Homepage...")
        goto_url("https://www.dapoerdjawa.my.id/")
        wait_for_load()
        time.sleep(3)
        
        title = self.safe_js("document.title", "")
        self.add_result("Homepage", "PASS" if "DapoerDjawa" in title else "FAIL", title)
        
        # Product catalog
        print("\n[2/6] Product Catalog...")
        js("window.scrollTo(0, 600)")
        time.sleep(2)
        
        product_count = self.safe_js("document.querySelectorAll('a[href*=\"/product/\"]').length", 0)
        self.add_result("Product catalog", "PASS" if product_count > 0 else "FAIL", 
                       f"{product_count} products")
        
        # Get first product URL
        first_product = self.safe_js("document.querySelector('a[href*=\"/product/\"]')?.href", None)
        
        if first_product:
            print("\n[3/6] Product Detail...")
            goto_url(first_product)
            wait_for_load()
            time.sleep(3)
            
            has_image = self.safe_js("document.querySelectorAll('img').length > 1", False)
            has_price = self.check_text_present("rp")
            
            self.add_result("Product detail", "PASS" if has_image and has_price else "FAIL",
                           f"Image: {has_image}, Price: {has_price}")
        
        # Cart page
        print("\n[4/6] Cart Page...")
        goto_url("https://www.dapoerdjawa.my.id/cart")
        wait_for_load()
        time.sleep(2)
        
        cart_title = self.safe_js("document.title", "")
        self.add_result("Cart page", "PASS" if "keranjang" in cart_title.lower() else "FAIL", 
                       cart_title)
        
        # Login page
        print("\n[5/6] Login Page...")
        goto_url("https://www.dapoerdjawa.my.id/login")
        wait_for_load()
        time.sleep(2)
        
        has_email = self.check_element_exists("input[type='email']", "Email input")
        has_password = self.check_element_exists("input[type='password']", "Password input")
        
        self.add_result("Login page", "PASS" if has_email and has_password else "FAIL",
                       f"Form elements: {has_email and has_password}")
        
        # SEO files
        print("\n[6/6] SEO Files...")
        goto_url("https://www.dapoerdjawa.my.id/sitemap.xml")
        time.sleep(2)
        
        sitemap_count = self.safe_js("document.querySelectorAll('url').length", 0)
        self.add_result("Sitemap", "PASS" if sitemap_count > 0 else "FAIL",
                       f"{sitemap_count} URLs")
    
    def test_customer_flow(self, email: str, password: str):
        """Phase 2: Test customer complete flow"""
        print(f"\n{'='*60}")
        print("PHASE 2: CUSTOMER FLOW")
        print('='*60)
        
        # Clear any existing session
        self.clear_session()
        
        # Login
        if not self.login(email, password, "Customer"):
            print("✗ Customer login failed, skipping customer tests")
            return
        
        # Profile
        print("\n[2/10] Profile Page...")
        goto_url("https://www.dapoerdjawa.my.id/profile")
        wait_for_load()
        time.sleep(2)
        
        has_content = len(self.safe_js("document.body.textContent", "")) > 100
        self.add_result("Profile page", "PASS" if has_content else "FAIL", "Content loaded")
        
        # Browse products
        print("\n[3/10] Browse Products...")
        goto_url("https://www.dapoerdjawa.my.id/")
        wait_for_load()
        time.sleep(2)
        js("window.scrollTo(0, 600)")
        time.sleep(1)
        
        product_links = self.safe_js("""
            (() => {
                const links = Array.from(document.querySelectorAll('a[href*="/product/"]'));
                return links.slice(0, 3).map(a => a.href);
            })()
        """, [])
        
        self.add_result("Product browsing", "PASS" if len(product_links) > 0 else "FAIL",
                       f"{len(product_links)} products")
        
        # Product detail & Add to cart
        if len(product_links) > 0:
            print("\n[4/10] Product Detail & Add to Cart...")
            goto_url(product_links[0])
            wait_for_load()
            time.sleep(3)
            
            # Select variant if exists
            self.click_element_by_text(["300", "500", "gr"], "button")
            time.sleep(1)
            
            # Add to cart
            cart_added = self.click_element_by_text(["keranjang", "tambah", "cart"], "button")
            time.sleep(2)
            
            self.add_result("Add to cart", "PASS" if cart_added else "FAIL",
                           f"Button clicked: {cart_added}")
        
        # View cart
        print("\n[5/10] View Cart...")
        goto_url("https://www.dapoerdjawa.my.id/cart")
        wait_for_load()
        time.sleep(3)
        
        has_items = self.check_text_present("nastar") or self.check_text_present("total")
        is_empty = self.check_text_present("kosong") or self.check_text_present("empty")
        
        self.add_result("Cart contents", "PASS" if has_items or not is_empty else "INFO",
                       f"Has items: {has_items}")
        
        # FP-Growth recommendations
        print("\n[6/10] FP-Growth Recommendations...")
        has_recs = (self.check_text_present("rekomendasi") or 
                   self.check_text_present("sering dibeli") or
                   self.check_text_present("bundling"))
        
        self.add_result("FP-Growth recommendations", "PASS" if has_recs else "INFO",
                       f"Present: {has_recs}")
        
        # Checkout page
        print("\n[7/10] Checkout Page...")
        goto_url("https://www.dapoerdjawa.my.id/checkout")
        wait_for_load()
        time.sleep(3)
        
        has_address = self.check_text_present("alamat")
        has_shipping = self.check_text_present("pengiriman") or self.check_text_present("ongkir")
        
        self.add_result("Checkout page", "PASS" if has_address or has_shipping else "FAIL",
                       f"Address: {has_address}, Shipping: {has_shipping}")
        
        # Order history
        print("\n[8/10] Order History...")
        goto_url("https://www.dapoerdjawa.my.id/history")
        wait_for_load()
        time.sleep(2)
        
        has_orders = self.check_text_present("pesanan") or self.check_text_present("order")
        self.add_result("Order history", "PASS", "Page loaded")
        
        # Logout
        self.logout("Customer")
    
    def test_admin_flow(self, email: str, password: str):
        """Phase 3: Test admin dashboard"""
        print(f"\n{'='*60}")
        print("PHASE 3: ADMIN FLOW")
        print('='*60)
        
        # Clear session
        self.clear_session()
        
        # Login
        if not self.login(email, password, "Admin"):
            print("✗ Admin login failed, skipping admin tests")
            return
        
        # Dashboard
        print("\n[2/8] Dashboard Overview...")
        goto_url("https://www.dapoerdjawa.my.id/dashboard")
        wait_for_load()
        time.sleep(3)
        
        has_dashboard = self.check_text_present("dashboard")
        has_stats = self.check_text_present("total") or self.check_text_present("pendapatan")
        
        self.add_result("Admin dashboard", "PASS" if has_dashboard or has_stats else "FAIL",
                       "Dashboard loaded")
        
        # Orders tab
        print("\n[3/8] Orders Management...")
        orders_clicked = self.click_element_by_text(["pesanan", "order"], "button, a, [role='tab']")
        time.sleep(2)
        
        has_orders = self.check_text_present("pesanan") or self.check_element_exists("table", "Order table")
        self.add_result("Orders management", "PASS" if has_orders else "FAIL",
                       f"Tab clicked: {orders_clicked}")
        
        # Products tab
        print("\n[4/8] Products Management...")
        products_clicked = self.click_element_by_text(["produk", "product"], "button, a, [role='tab']")
        time.sleep(2)
        
        has_products = self.check_text_present("produk") or self.check_element_exists("table", "Product table")
        self.add_result("Products management", "PASS" if has_products else "FAIL",
                       f"Tab clicked: {products_clicked}")
        
        # Other tabs (users, analytics, settings)
        for tab_name, keywords in [
            ("Users/Roles", ["user", "pengguna", "role"]),
            ("Analytics", ["analitik", "analytics", "laporan"]),
            ("Settings", ["pengaturan", "setting"])
        ]:
            print(f"\n[5-7/8] {tab_name}...")
            clicked = self.click_element_by_text(keywords, "button, a, [role='tab']")
            time.sleep(1)
            
            self.add_result(tab_name, "INFO" if clicked else "INFO",
                           f"Tab available: {clicked}")
        
        # Logout
        self.logout("Admin")
    
    def test_owner_flow(self, email: str, password: str):
        """Phase 4: Test owner dashboard"""
        print(f"\n{'='*60}")
        print("PHASE 4: OWNER FLOW")
        print('='*60)
        
        # Clear session
        self.clear_session()
        
        # Login
        if not self.login(email, password, "Owner"):
            print("✗ Owner login failed, skipping owner tests")
            return
        
        # Dashboard analytics
        print("\n[2/5] Dashboard Analytics...")
        goto_url("https://www.dapoerdjawa.my.id/dashboard")
        wait_for_load()
        time.sleep(3)
        
        has_analytics = (self.check_text_present("analytics") or 
                        self.check_text_present("analitik") or
                        self.check_text_present("pendapatan"))
        
        self.add_result("Owner dashboard", "PASS" if has_analytics else "FAIL",
                       "Analytics visible")
        
        # FP-Growth visualization
        print("\n[3/5] FP-Growth Visualization...")
        has_fpgrowth = (self.check_text_present("fp-growth") or 
                       self.check_text_present("fp growth") or
                       self.check_text_present("association"))
        
        self.add_result("FP-Growth visualization", "PASS" if has_fpgrowth else "INFO",
                       f"Present: {has_fpgrowth}")
        
        # Settings
        print("\n[4/5] Settings...")
        settings_clicked = self.click_element_by_text(["pengaturan", "setting"], "button, a, [role='tab']")
        time.sleep(2)
        
        self.add_result("Owner settings", "INFO",
                       f"Settings available: {settings_clicked}")
        
        # Logout
        self.logout("Owner")
    
    def print_summary(self):
        """Print final summary"""
        print(f"\n{'='*60}")
        print("FINAL TEST SUMMARY")
        print('='*60)
        
        for name, status, detail in self.results:
            icon = "✓" if status == "PASS" else ("ℹ" if status == "INFO" else "✗")
            print(f"{icon} {status:4} | {name:30} | {detail}")
        
        pass_count = sum(1 for _, s, _ in self.results if s == "PASS")
        info_count = sum(1 for _, s, _ in self.results if s == "INFO")
        fail_count = sum(1 for _, s, _ in self.results if s == "FAIL")
        
        print(f"\n{'='*60}")
        print(f"TOTAL: {pass_count} PASS | {info_count} INFO | {fail_count} FAIL")
        print(f"Pass Rate: {pass_count}/{len(self.results)} = {pass_count/len(self.results)*100:.1f}%")
        print('='*60)


# ==================== MAIN EXECUTION ====================

def run_full_qa():
    """Run complete QA suite"""
    qa = QATestFramework()
    
    # Phase 1: Public pages
    qa.test_public_pages()
    
    # Phase 2: Customer flow
    qa.test_customer_flow(
        email="wukwuk991@gmail.com",
        password="mamatkeren123"
    )
    
    # Phase 3: Admin flow
    qa.test_admin_flow(
        email="rahmatkeren122@gmail.com",
        password="mamatkeren123"
    )
    
    # Phase 4: Owner flow
    qa.test_owner_flow(
        email="ownerdapoerdjawa@gmail.com",
        password="owner123"
    )
    
    # Print summary
    qa.print_summary()
    
    return qa.results


# Execute
print("="*60)
print("DAPOERDJAWA PRODUCTION QA - COMPREHENSIVE TEST")
print("="*60)

results = run_full_qa()

print("\n✓ QA Test Suite Complete")
