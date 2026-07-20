// import "../styles/Home.css";
import "./App.css";
import {BrowserRouter,Routes, Route} from "react-router-dom"
import Home from "./pages/Home";
import AdminLogin from "./pages/AdminLogin";
import DriverLogin from "./pages/DriverLogin";
import AdminDashboard from "./pages/AdminDashboard";
import DriverDashboard from "./pages/DriverDashboard";
import About from "./pages/About";
import Contact from "./pages/Contact"
import Test from "./pages/Test";
import Navbar from "./components/Navbar";
import Footer from "./components/Footer";


function App() {
  return (
    <>
    <Navbar />
    <main>
    <Routes>
      <Route path="/" element={<Home />}/>
      <Route path="/admin-login" element={<AdminLogin />} />
      <Route path="/driver-login" element={<DriverLogin />}/>
      <Route path="/test" element={<Test />}/>
      <Route path="/admin-dashboard" element={<AdminDashboard />} />
      <Route path="/driver-dashboard" element={<DriverDashboard />} />
      <Route path="/about" element={<About />}/>
      <Route path="/contact" element={<Contact />}/>
    </Routes>
    </main>
    <Footer />
    </>
  );
}

export default App;