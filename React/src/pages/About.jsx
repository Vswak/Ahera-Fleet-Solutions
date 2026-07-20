import "../styles/About.css";

function About() {
    return (
        <>

            <div className="about-container">

                <h1>About Us</h1>

                <p>
                    The Taxi Management System is designed to help taxi companies
                    manage their daily operations efficiently. It provides a
                    centralized platform for administrators and drivers to access
                    important information and perform their assigned tasks.
                </p>

                <h2>Our Features</h2>

                <ul>
                    <li>Secure Admin Login</li>
                    <li>Secure Driver Login</li>
                    <li>Driver Information Management</li>
                    <li>Trip and Sales Management</li>
                    <li>Vehicle Management</li>
                    <li>Reports and Analytics</li>
                </ul>

                <h2>Our Mission</h2>

                <p>
                    Our mission is to simplify taxi business operations by
                    providing a reliable, secure, and easy-to-use management
                    system that improves efficiency and supports informed
                    decision-making.
                </p>

            </div>

        </>
    );
}
export default About;