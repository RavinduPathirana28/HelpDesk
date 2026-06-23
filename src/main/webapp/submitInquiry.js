const inquiryField = document.getElementById('inquiry');
const emailField = document.getElementById('email');
const phoneField = document.getElementById('phone');
const submitBtn = document.querySelector('.btn-submit');

// Initially hide and disable the button
submitBtn.style.display = 'none';
submitBtn.disabled = true;

function validateForm() {
    const inquiry = inquiryField.value.trim();
    const email = emailField.value.trim();
    const phone = phoneField.value.trim();

    const inquiryValid = inquiry.length > 0;
    const emailValid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    const phoneValid = /^0\d{9}$/.test(phone);

    if (inquiryValid && emailValid && phoneValid) {
        submitBtn.style.display = 'block';
        submitBtn.disabled = false;
    } else {
        submitBtn.style.display = 'none';
        submitBtn.disabled = true;
    }
}

inquiryField.addEventListener('input', validateForm);
emailField.addEventListener('input', validateForm);
phoneField.addEventListener('input', validateForm);
