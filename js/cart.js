document.addEventListener('DOMContentLoaded', renderCart);

function renderCart() {
    const wrap = document.getElementById('cartItems');
    if (!wrap) return;

    const c = getSweetbiteCart();
    const content = document.getElementById('cartContent');
    const empty = document.getElementById('emptyCart');

    if (!c.length) {
        content.style.display = 'none';
        empty.style.display = 'block';
        totals([]);
        updateCartCount();
        return;
    }

    content.style.display = 'grid';
    empty.style.display = 'none';
    wrap.innerHTML = '';

    c.forEach((p, i) => {
        const row = document.createElement('article');
        row.className = 'cart-item';

        const img = document.createElement('div');
        img.className = 'cart-item-image';

        const image = document.createElement('img');
        image.src = p.image;
        image.alt = p.name;

        image.onerror = () => {
            image.onerror = null;
            image.src = 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=500&q=80';
        };

        img.append(image);

        const info = document.createElement('div');

        const title = document.createElement('h3');
        title.textContent = p.name;

        const price = document.createElement('p');
        price.textContent = '₹' + Number(p.price).toLocaleString('en-IN') + ' each';

        const controls = document.createElement('div');
        controls.className = 'quantity-controls';

        const minus = document.createElement('button');
        minus.textContent = '−';
        minus.setAttribute('aria-label', 'Decrease quantity');
        minus.onclick = () => changeQuantity(i, -1);

        const qty = document.createElement('span');
        qty.textContent = p.quantity;

        const plus = document.createElement('button');
        plus.textContent = '+';
        plus.setAttribute('aria-label', 'Increase quantity');
        plus.onclick = () => changeQuantity(i, 1);

        controls.append(minus, qty, plus);
        info.append(title, price, controls);

        const right = document.createElement('div');
        right.className = 'cart-item-price';

        const line = document.createElement('strong');
        line.textContent = '₹' + (
            Number(p.price) * Number(p.quantity)
        ).toLocaleString('en-IN');

        const remove = document.createElement('button');
        remove.className = 'remove-btn';
        remove.innerHTML = '<i class="bi bi-trash"></i> Remove';
        remove.onclick = () => removeItem(i);

        right.append(line, remove);
        row.append(img, info, right);
        wrap.append(row);
    });

    totals(c);
    updateCartCount();
}

function changeQuantity(i, d) {
    const c = getSweetbiteCart();

    if (!c[i]) return;

    c[i].quantity = Number(c[i].quantity) + d;

    if (c[i].quantity <= 0) {
        c.splice(i, 1);
    }

    saveSweetbiteCart(c);
    renderCart();
}

function removeItem(i) {
    const c = getSweetbiteCart();

    c.splice(i, 1);

    saveSweetbiteCart(c);
    renderCart();
}

function totals(c) {
    const sub = c.reduce(
        (s, p) => s + Number(p.price) * Number(p.quantity),
        0
    );

    const delivery = sub ? 50 : 0;

    const count = c.reduce(
        (s, p) => s + Number(p.quantity),
        0
    );

    document.getElementById('cartSubtotal').textContent =
        '₹' + sub.toLocaleString('en-IN');

    document.getElementById('cartDelivery').textContent =
        '₹' + delivery;

    document.getElementById('cartTotal').textContent =
        '₹' + (sub + delivery).toLocaleString('en-IN');

    document.getElementById('itemCount').textContent =
        count + ' ' + (count === 1 ? 'item' : 'items');
}

function checkout() {
    const c = getSweetbiteCart();

    if (!c.length) {
        return alert('Your cart is empty.');
    }

    const sub = c.reduce(
        (s, p) => s + Number(p.price) * Number(p.quantity),
        0
    );

    const total = sub + (sub ? 50 : 0);

    if (
        confirm(
            'Order Summary\n' +
            'Subtotal: ₹' + sub + '\n' +
            'Delivery: ₹' + (sub ? 50 : 0) + '\n' +
            'Total: ₹' + total + '\n\n' +
            'Place this demo order?'
        )
    ) {
        alert(
            'Thank you! This demo does not process payments or submit real orders.'
        );
    }
}