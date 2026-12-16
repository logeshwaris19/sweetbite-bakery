
document.addEventListener("DOMContentLoaded", function () {
    const menuBtn = document.getElementById("menuBtn");
    const navMenu = document.getElementById("navMenu");
    const themeToggle = document.getElementById("themeToggle");

    try {
        document.body.classList.toggle(
            "dark-mode",
            localStorage.getItem("sweetbiteTheme") === "dark"
        );
    } catch (error) {
        console.error("Unable to load theme preference:", error);
    }

    function updateThemeToggle() {
        if (!themeToggle) return;

        const isDarkMode = document.body.classList.contains("dark-mode");
        const label = isDarkMode ? "Switch to light mode" : "Switch to dark mode";
        const icon = themeToggle.querySelector("i");

        themeToggle.setAttribute("aria-label", label);
        themeToggle.setAttribute("title", label);

        if (icon) {
            icon.classList.toggle("bi-moon-stars", !isDarkMode);
            icon.classList.toggle("bi-sun", isDarkMode);
        }
    }

    updateThemeToggle();

    if (themeToggle) {
        themeToggle.addEventListener("click", function () {
            const isDarkMode = document.body.classList.toggle("dark-mode");

            try {
                localStorage.setItem(
                    "sweetbiteTheme",
                    isDarkMode ? "dark" : "light"
                );
            } catch (error) {
                console.error("Unable to save theme preference:", error);
            }

            updateThemeToggle();
        });
    }

    // MOBILE MENU
    if (menuBtn && navMenu) {
        menuBtn.addEventListener("click", function () {
            const isOpen = navMenu.classList.toggle("show");
            const icon = menuBtn.querySelector("i");

            if (icon) {
                icon.classList.toggle("bi-list", !isOpen);
                icon.classList.toggle("bi-x", isOpen);
            }

            menuBtn.setAttribute("aria-expanded", String(isOpen));
            menuBtn.setAttribute(
                "aria-label",
                isOpen ? "Close menu" : "Open menu"
            );
        });

        navMenu.querySelectorAll("a").forEach(function (link) {
            link.addEventListener("click", function () {
                navMenu.classList.remove("show");

                const icon = menuBtn.querySelector("i");

                if (icon) {
                    icon.classList.remove("bi-x");
                    icon.classList.add("bi-list");
                }

                menuBtn.setAttribute("aria-expanded", "false");
                menuBtn.setAttribute("aria-label", "Open menu");
            });
        });

        document.addEventListener("click", function (event) {
            if (
                !navMenu.contains(event.target) &&
                !menuBtn.contains(event.target)
            ) {
                navMenu.classList.remove("show");

                const icon = menuBtn.querySelector("i");

                if (icon) {
                    icon.classList.remove("bi-x");
                    icon.classList.add("bi-list");
                }

                menuBtn.setAttribute("aria-expanded", "false");
            }
        });
    }

    // FOOTER YEAR
    document.querySelectorAll(".year").forEach(function (element) {
        element.textContent = new Date().getFullYear();
    });

    // UPDATE CART COUNT
    updateCartCount();
});


// GET CART ITEMS
function getSweetbiteCart() {
    try {
        const cart = JSON.parse(
            localStorage.getItem("sweetbiteCart")
        );

        return Array.isArray(cart) ? cart : [];
    } catch (error) {
        return [];
    }
}


// SAVE CART ITEMS
function saveSweetbiteCart(cart) {
    localStorage.setItem(
        "sweetbiteCart",
        JSON.stringify(cart)
    );
}


// UPDATE CART COUNT
function updateCartCount() {
    const cart = getSweetbiteCart();

    const count = cart.reduce(function (total, item) {
        return total + Math.max(
            0,
            Number(item.quantity) || 0
        );
    }, 0);

    document.querySelectorAll(".cart-count").forEach(function (badge) {
        badge.textContent = count;
        badge.style.display = count > 0 ? "flex" : "none";
    });
}


// ADD PRODUCT TO CART
function addToCart(name, price, image) {
    const cart = getSweetbiteCart();

    const existingItem = cart.find(function (item) {
        return item.name === name;
    });

    if (existingItem) {
        existingItem.quantity =
            (Number(existingItem.quantity) || 0) + 1;
    } else {
        cart.push({
            name: name,
            price: Number(price),
            image: image,
            quantity: 1
        });
    }

    try {
        saveSweetbiteCart(cart);
        updateCartCount();

        alert(name + " added to cart successfully!");
    } catch (error) {
        alert("Unable to add product. Please check your browser storage.");
        console.error("Cart error:", error);
    }
}
