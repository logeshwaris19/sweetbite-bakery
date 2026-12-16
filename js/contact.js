document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('contactForm');
    const out = document.getElementById('formMessage');

    if (!form || !out) return;

    form.addEventListener('submit', e => {
        e.preventDefault();

        const name = document.getElementById('name').value.trim();
        const email = document.getElementById('email').value.trim();
        const phone = document.getElementById('phone').value.replace(/\s/g, '');
        const occasion = document.getElementById('occasion').value;
        const message = document.getElementById('message').value.trim();

        const show = (t, ok = false) => {
            out.textContent = t;
            out.style.color = ok ? '#34794b' : '#b34755';
        };

        if (!name || !email || !phone || !message) {
            return show('Please fill in all required fields.');
        }

        if (name.length < 2) {
            return show('Please enter a valid name.');
        }

        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
            return show('Please enter a valid email address.');
        }

        if (!/^[6-9]\d{9}$/.test(phone)) {
            return show('Please enter a valid 10-digit Indian mobile number.');
        }

        if (message.length < 10) {
            return show('Please enter at least 10 characters in your message.');
        }

        console.log('SweetBite enquiry', {
            name,
            email,
            phone,
            occasion,
            message
        });

        show(
            'Your details are validated. This demo form does not send data to a server.',
            true
        );

        form.reset();
    });
});