import "../styles/ForgotPassword.css";

function ForgotPassword() {
    return (
        <div className="forgot-container">
            <h1>Forgot Password</h1>

            <p>
                Enter your Driver ID or Admin Username to reset your password.
            </p>

            <input
                type="text"
                placeholder="Enter Driver ID or Username"
            />

            <button>Send Reset Link</button>
        </div>
    );
}

export default ForgotPassword;