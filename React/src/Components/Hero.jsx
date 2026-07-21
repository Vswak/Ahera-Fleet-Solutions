import { Link } from "react-router-dom";
function Hero() {
  return (
    <section>
        <h1>Welcome to Taxi Management System</h1>

        <p>
           Reliable Fleet Solutions
        </p>

        <Link className="button" to='/admin-login'>
            Register
        </Link>

        <Link className="button" to='/driver-login'>
            Login
        </Link>
    
    </section>
    
  );
}

export default Hero;