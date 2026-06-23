function validatePassword() {
  const password = document.getElementById("password");
  const confirmPassword = document.getElementById("confirmPassword");
  const errorIcon = document.getElementById("error-icon");
  const errorMsg = document.getElementById("error-msg");

  if (password.value !== confirmPassword.value) {
    errorIcon.style.display = "inline";
    errorMsg.style.display = "block";
    confirmPassword.classList.add("input-error");
    return false;
  } else {
    errorIcon.style.display = "none";
    errorMsg.style.display = "none";
    confirmPassword.classList.remove("input-error");
    return true;
  }
}
