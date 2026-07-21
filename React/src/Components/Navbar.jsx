import { Link } from "react-router-dom";
function Navbar() {
  return (
    <nav>
      <h2>Ahera Fleet Solutions</h2>

    <ul className="unordered">
    <li >
        <Link className="links" to="/">Home</Link>
    </li>

    <li>
        <Link className="links" to="/about">About</Link>
    </li>

    <li>
        <Link className="links"  to="/contact">Contact</Link>
    </li>

    </ul>
    </nav>
  );
}

export default Navbar;