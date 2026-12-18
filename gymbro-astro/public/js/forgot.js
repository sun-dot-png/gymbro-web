const forgotModal = document.getElementById("forgotModal");
const resetModal = document.getElementById("resetModal");

document.getElementById("forgotLink").addEventListener("click", (e) => {
    e.preventDefault();
    forgotModal.showModal();
});

document.getElementById("forgotForm").addEventListener("submit", async (e) => {
    e.preventDefault();
    try {
        const res = await fetch("/forgot-password", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                email: document.getElementById("forgotEmail").value
            })
        });
        const data = await res.json();
        alert(data.message);
        if (res.ok && data.success) {
            forgotModal.close();
            e.target.reset();
        }
    } catch (err) {
        console.error(err);
        alert("Something went wrong");
    }
});

const resetToken = new URLSearchParams(window.location.search).get("token");
if (resetToken) {
    resetModal.showModal();
}

document.getElementById("resetForm").addEventListener("submit", async (e) => {
    e.preventDefault();
    try {
        const res = await fetch("/reset-password", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                token: resetToken,
                newPassword: document.getElementById("resetNewPassword").value,
                confirmPassword: document.getElementById("resetConfirmPassword").value
            })
        });
        const data = await res.json();
        alert(data.message);
        if (res.ok && data.success) {
            resetModal.close();
            e.target.reset();
            history.replaceState(null, "", "/login");
        }
    } catch (err) {
        console.error(err);
        alert("Something went wrong");
    }
});