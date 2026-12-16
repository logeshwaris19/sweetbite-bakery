const products = [
    {
        name: 'Chocolate Cake',
        category: 'cakes',
        price: 450,
        image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=85',
        desc: 'Rich chocolate with berries',
        tag: 'Bestseller'
    },
    {
        name: 'Vanilla Cake',
        category: 'cakes',
        price: 400,
        image: 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=85',
        desc: 'Soft vanilla and cream',
        tag: 'Popular'
    },
    {
        name: 'Red Velvet Cake',
        category: 'cakes',
        price: 480,
        image: 'https://images.unsplash.com/photo-1586788680434-30d324b2d46f?auto=format&fit=crop&w=800&q=85',
        desc: 'Velvety layers and cream',
        tag: 'Favourite'
    },
    {
        name: 'Choco Truffle Cake',
        category: 'cakes',
        price: 520,
        image: 'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?auto=format&fit=crop&w=800&q=85',
        desc: 'A chocolate lover’s dream',
        tag: 'Premium'
    },
    {
        name: 'Butter Croissant',
        category: 'pastries',
        price: 120,
        image: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=800&q=85',
        desc: 'Flaky, buttery and fresh',
        tag: 'Fresh'
    },
    {
        name: 'Chocolate Chip Cookies',
        category: 'cookies',
        price: 80,
        image: 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=85',
        desc: 'Golden cookies with chips',
        tag: 'Popular'
    },
    {
        name: 'Fudgy Brownies',
        category: 'pastries',
        price: 100,
        image: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=85',
        desc: 'Rich chocolate bites',
        tag: 'Bestseller'
    },
    {
        name: 'Vanilla Cupcakes',
        category: 'cakes',
        price: 120,
        image: 'https://images.unsplash.com/photo-1486427944299-d1955d23e34d?auto=format&fit=crop&w=800&q=85',
        desc: 'Little cakes with a swirl',
        tag: 'Party Pick'
    },
    {
        name: 'Artisan Bread',
        category: 'bread',
        price: 150,
        image: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=85',
        desc: 'Freshly baked every morning',
        tag: 'Daily Fresh'
    },
    {
        name: 'Strawberry Pastry',
        category: 'pastries',
        price: 90,
        image: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=800&q=85',
        desc: 'Light cream and strawberry',
        tag: 'Sweet Pick'
    },
    {
        name: 'Fruit Celebration Cake',
        category: 'cakes',
        price: 550,
        image: 'https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?auto=format&fit=crop&w=800&q=85',
        desc: 'A colourful celebration cake',
        tag: 'Custom'
    },
    {
        name: 'Oatmeal Cookies',
        category: 'cookies',
        price: 70,
        image: 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=85',
        desc: 'Crunchy, comforting cookies',
        tag: 'Classic'
    }
];

function card(p, menu = false) {
    return `
        <article class="product-card ${menu ? 'menu-card' : ''}" data-category="${p.category}">
            <div class="product-image">
                <img src="${p.image}" alt="${p.name}" loading="lazy">
                <span class="product-tag">${p.tag}</span>
                <button class="quick-cart" data-add="${p.name}" aria-label="Add ${p.name} to cart">
                    <i class="bi bi-bag-plus"></i>
                </button>
            </div>

            <div class="product-info">
                ${menu ? `<p class="eyebrow dark">${p.category}</p>` : ''}
                <h3>${p.name}</h3>
                <p>${p.desc}</p>

                <div class="product-bottom">
                    <strong>₹${p.price}</strong>
                    <button data-add="${p.name}">Add to Cart</button>
                </div>
            </div>
        </article>
    `;
}

document.addEventListener('DOMContentLoaded', () => {
    const f = document.getElementById('featuredProducts');
    const m = document.getElementById('menuProducts');

    if (f) {
        f.innerHTML = products.slice(0, 4).map(p => card(p)).join('');
    }

    if (m) {
        m.innerHTML = products.map(p => card(p, true)).join('');
    }

    document.querySelectorAll('[data-add]').forEach(b => {
        b.addEventListener('click', () => {
            const p = products.find(x => x.name === b.dataset.add);

            if (p) {
                addToCart(p.name, p.price, p.image);
            }
        });
    });

    document.querySelectorAll('.filter-btn').forEach(b => {
        b.addEventListener('click', () => {
            document.querySelectorAll('.filter-btn').forEach(x => {
                x.classList.remove('active');
            });

            b.classList.add('active');

            document.querySelectorAll('.menu-card').forEach(c => {
                c.style.display =
                    b.dataset.filter === 'all' ||
                    c.dataset.category === b.dataset.filter
                        ? ''
                        : 'none';
            });
        });
    });
});