import "../styles/DriverLogin.css";
import { useNavigate } from "react-router-dom";
import { useState } from "react";
import { Link } from "react-router-dom";

function DriverLogin(){
     const [driverid, setDriverid] = useState("");
     const [password, setPassword] = useState("");

    const navigate = useNavigate();
    
     async function handleLogin(event) {
    event.preventDefault();

    // console.log("Username:", username);
    // console.log("Password:", password);

    const response = await fetch("http://localhost:5000/driver/login", {

    method: "POST",

    headers: {
        "Content-Type": "application/json"
    },

    body: JSON.stringify({
        driverid,
        password
    })

});
const data = await response.json();
if (data.success) {

        alert(data.message);

        navigate("/driver-dashboard");

    } 
else {

        alert(data.message);

    }
}

    return(
        <div>
            <h1>Driver Login</h1>
            <p>Welcome Driver</p>

            <div className="login-container" >

            <form onSubmit={handleLogin}>
                <label>Driver ID</label>
                <input
                type="text"
                placeholder="Enter Driver ID"
                value={driverid}
                onChange={(event) => setDriverid(event.target.value)}
                /> 
                <label>Password</label>
                <input
                type="password"
                placeholder="Passsword"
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
export default DriverLogin;