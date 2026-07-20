import "../styles/DriverLogin.css";
import { useNavigate } from "react-router-dom";
import { useState } from "react";
import { Link } from "react-router-dom";


function AdminLogin(){
     const [username, setUsername] = useState("");
     const [password, setPassword] = useState("");

     const navigate = useNavigate();

     async function handleLogin(event) {
    event.preventDefault();

    // console.log("Username:", username);
    // console.log("Password:", password);

    const response = await fetch("http://localhost:5000/admin/login", {

    method: "POST",

    headers: {
        "Content-Type": "application/json"
    },

    body: JSON.stringify({
        username,
        password
    })

});
const data = await response.json();
if (data.success) {

        navigate("/admin-dashboard");

    } else {

        alert(data.message);

    }

}
    return(

        <div >
            <h1>Admin Login</h1>
            <p> Welcome Admin</p>
            <div  className="login-container">

            <form onSubmit={handleLogin}>
                <label>Username</label>
                <input
                  type="text"
                  placeholder="Enter username"
                  value={username}
                  onChange={(event) => setUsername(event.target.value)}
                  />

                  <label>Password</label>
                  <input
                  type="password"
                  placeholder="Enter password"
                  value={password}
                  onChange={(event) => setPassword(event.target.value)}
                  />

                  <button type="submit">
                    Login
                  </button>
                    <Link className="back-link" to="/">
                Back to Home
            </Link>
            </form>
            </div>

          
           

        </div>
    );
}
export default AdminLogin;