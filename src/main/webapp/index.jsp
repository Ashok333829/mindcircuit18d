
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AshokDevops Hospital | Healthcare</title>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  scroll-behavior: smooth;
  font-family: 'Segoe UI', sans-serif;
}

body {
  background: #f4f9ff;
  color: #18324b;
}

header {
  background: white;
  padding: 18px 7%;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
  z-index: 100;
  box-shadow: 0 3px 15px #00000012;
}

.logo {
  font-size: 25px;
  font-weight: bold;
  color: #0879ce;
}

.logo span { color: #ef4444; }

nav {
  display: flex;
  gap: 25px;
}

nav a {
  text-decoration: none;
  color: #263e55;
  font-weight: 600;
  transition: .3s;
}

nav a:hover { color: #0785df; }

.menu {
  display: none;
  font-size: 27px;
  cursor: pointer;
}

.hero {
  min-height: 570px;
  padding: 90px 7%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 35px;
  background: linear-gradient(120deg,#e4f5ff,#f7fbff);
}

.hero-content { max-width: 550px; }

.hero h1 {
  font-size: clamp(38px,5vw,60px);
  line-height: 1.15;
  margin: 20px 0;
  color: #123d64;
}

.hero h1 span { color: #0785df; }

.hero p {
  color: #60768a;
  font-size: 17px;
  line-height: 1.8;
}

.tag {
  color: #0785df;
  font-weight: bold;
}

.btn {
  display: inline-block;
  padding: 14px 25px;
  margin-top: 25px;
  border-radius: 8px;
  background: #087fd2;
  color: white;
  text-decoration: none;
  border: none;
  cursor: pointer;
  font-size: 15px;
  font-weight: bold;
  transition: .3s;
}

.btn:hover {
  background: #ef4444;
  transform: translateY(-4px);
}

.hero img {
  width: 48%;
  max-width: 580px;
  border-radius: 25px;
  box-shadow: 0 15px 40px #174e7525;
  animation: float 4s infinite ease-in-out;
}

@keyframes float {
  0%,100% { transform: translateY(0); }
  50% { transform: translateY(-13px); }
}

section { padding: 75px 7%; }

.heading {
  text-align: center;
  margin-bottom: 40px;
}

.heading h2 {
  font-size: 35px;
  color: #123d64;
}

.heading p {
  color: #71869a;
  margin-top: 10px;
}

.services {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
  gap: 25px;
}

.card {
  background: white;
  padding: 30px 22px;
  border-radius: 15px;
  text-align: center;
  box-shadow: 0 5px 25px #174e7510;
  transition: .4s;
  border-bottom: 3px solid transparent;
}

.card:hover {
  transform: translateY(-10px);
  border-color: #087fd2;
  box-shadow: 0 15px 35px #087fd220;
}

.card .icon { font-size: 43px; }

.card h3 {
  margin: 17px 0 10px;
  color: #087fd2;
}

.card p {
  color: #71869a;
  line-height: 1.6;
}

.about {
  background: #e8f5ff;
  display: flex;
  align-items: center;
  gap: 45px;
}

.about img {
  width: 45%;
  border-radius: 20px;
}

.about-content h2 {
  font-size: 35px;
  margin-bottom: 20px;
}

.about-content p {
  color: #60768a;
  line-height: 1.8;
}

.doctors {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
  gap: 25px;
}

.doctor {
  background: white;
  text-align: center;
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 5px 20px #00000010;
  transition: .3s;
}

.doctor:hover { transform: scale(1.035); }

.doctor img {
  width: 100%;
  height: 230px;
  object-fit: cover;
}

.doctor h3 { margin: 15px 0 5px; }

.doctor p {
  color: #0785df;
  padding-bottom: 20px;
}

.appointment {
  background: linear-gradient(120deg,#087fd2,#07528e);
  color: white;
}

.appointment .heading h2,
.appointment .heading p { color: white; }

form {
  max-width: 750px;
  margin: auto;
  padding: 35px;
  background: white;
  border-radius: 15px;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 18px;
}

form input, form select, form textarea {
  padding: 14px;
  width: 100%;
  border: 1px solid #d5e1ed;
  border-radius: 7px;
  outline: none;
  font-size: 15px;
}

form input:focus, form select:focus,
form textarea:focus { border-color: #0785df; }

form textarea {
  grid-column: 1/-1;
  resize: vertical;
}

form button {
  grid-column: 1/-1;
  margin-top: 0;
}

.emergency {
  background: #fff0f0;
  text-align: center;
}

.emergency h2 { color: #e53935; }

.emergency p {
  margin-top: 15px;
  color: #65788a;
}

.emergency a {
  color: #e53935;
  font-size: 27px;
  font-weight: bold;
  text-decoration: none;
}

footer {
  background: #102f4b;
  color: white;
  padding: 45px 7%;
  text-align: center;
}

footer p {
  color: #b7c8d8;
  margin-top: 12px;
}

footer .logo { color: white; }

@media(max-width:850px) {
  nav {
    display: none;
    position: absolute;
    top: 70px;
    left: 0;
    width: 100%;
    background: white;
    flex-direction: column;
    padding: 25px;
    box-shadow: 0 8px 15px #00000015;
  }

  nav.active { display: flex; }
  .menu { display: block; }

  .hero, .about {
    flex-direction: column;
    text-align: center;
  }

  .hero img, .about img { width: 100%; }
}

@media(max-width:550px) {
  form { grid-template-columns: 1fr; padding: 22px; }
  form textarea, form button { grid-column: 1; }
  section { padding: 55px 5%; }
}
</style>
</head>

<body>

<header>
  <div class="logo">Ashok<span>Devops</span> Hospital 🏥</div>
  <div class="menu" onclick="toggleMenu()">☰</div>
  <nav id="navbar">
    <a href="#home">Home</a>
    <a href="#about">About</a>
    <a href="#services">Services</a>
    <a href="#doctors">Doctors</a>
    <a href="#appointment">Appointment</a>
  </nav>
</header>

<div class="hero" id="home">
  <div class="hero-content">
    <span class="tag">❤ YOUR HEALTH IS OUR PRIORITY</span>
    <h1>Care That Makes You <span>Feel Better</span></h1>
    <p>
      Welcome to AshokDevops Hospital. We provide quality
      healthcare, advanced medical facilities and compassionate
      care for every patient.
    </p>
    <a href="#appointment" class="btn">Book Appointment →</a>
  </div>

  <img src="https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=1000"
       alt="Modern hospital">
</div>

<section id="about" class="about">
  <img src="https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=900"
       alt="Healthcare professionals">

  <div class="about-content">
    <span class="tag">ABOUT OUR HOSPITAL</span>
    <h2>Healthcare With Trust & Technology</h2>
    <p>
      AshokDevops Hospital is designed around patient-focused
      healthcare. Our goal is to combine modern medical technology,
      professional healthcare teams and a welcoming environment.
    </p>
    <a href="#services" class="btn">Explore Services</a>
  </div>
</section>

<section id="services">
  <div class="heading">
    <h2>Our Medical Services</h2>
    <p>Complete healthcare solutions under one roof.</p>
  </div>

  <div class="services">
    <div class="card">
      <div class="icon">❤️</div>
      <h3>Cardiology</h3>
      <p>Heart health consultations and cardiac care services.</p>
    </div>

    <div class="card">
      <div class="icon">🧠</div>
      <h3>Neurology</h3>
      <p>Diagnosis and treatment of neurological conditions.</p>
    </div>

    <div class="card">
      <div class="icon">🦷</div>
      <h3>Dental Care</h3>
      <p>Complete dental checkups and oral healthcare.</p>
    </div>

    <div class="card">
      <div class="icon">👶</div>
      <h3>Pediatrics</h3>
      <p>Specialized healthcare for infants and children.</p>
    </div>

    <div class="card">
      <div class="icon">🩺</div>
      <h3>General Medicine</h3>
      <p>Regular checkups and general medical consultations.</p>
    </div>

    <div class="card">
      <div class="icon">🚑</div>
      <h3>Emergency Care</h3>
      <p>Emergency assessment and urgent medical assistance.</p>
    </div>
  </div>
</section>

<section id="doctors">
  <div class="heading">
    <h2>Meet Our Specialists</h2>
    <p>Professional care from dedicated medical teams.</p>
  </div>

  <div class="doctors">
    <div class="doctor">
      <img src="https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=600" alt="Doctor">
      <h3>Dr. Rahul Sharma</h3>
      <p>Cardiologist</p>
    </div>

    <div class="doctor">
      <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=600" alt="Doctor">
      <h3>Dr. Priya Reddy</h3>
      <p>Neurologist</p>
    </div>

    <div class="doctor">
      <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=600" alt="Doctor">
      <h3>Dr. Arjun Kumar</h3>
      <p>General Physician</p>
    </div>
  </div>
</section>

<section class="appointment" id="appointment">
  <div class="heading">
    <h2>Book Your Appointment</h2>
    <p>Fill in your details to request a consultation.</p>
  </div>

  <form id="appointmentForm">
    <input type="text" placeholder="Patient Name" required>
    <input type="email" placeholder="Email Address" required>
    <input type="tel" placeholder="Phone Number"
           pattern="[0-9]{10}" maxlength="10" required>

    <select required>
      <option value="">Select Department</option>
      <option>Cardiology</option>
      <option>Neurology</option>
      <option>Dental Care</option>
      <option>Pediatrics</option>
      <option>General Medicine</option>
    </select>

    <input type="date" id="date" required>
    <textarea rows="4" placeholder="Describe your concern"></textarea>

    <button class="btn" type="submit">Submit Appointment</button>
  </form>
</section>

<section class="emergency">
  <h2>🚨 Emergency Medical Assistance</h2>
  <p>For emergencies, contact your local emergency services immediately.</p>
  <p>India Emergency Number</p>
  <a href="tel:112">112</a>
</section>

<footer>
  <div class="logo">AshokDevops Hospital 🏥</div>
  <p>Quality Healthcare | Modern Technology | Patient Care</p>
  <p>© 2026 AshokDevops Hospital. All Rights Reserved.</p>
  <p>Designed with ❤️ for Better Healthcare</p>
</footer>

<script>
function toggleMenu() {
  document.getElementById("navbar").classList.toggle("active");
}

document.querySelectorAll("#navbar a").forEach(link => {
  link.addEventListener("click", () => {
    document.getElementById("navbar").classList.remove("active");
  });
});

document.getElementById("date").min =
  new Date().toISOString().split("T")[0];

document.getElementById("appointmentForm").addEventListener("submit",
  function(event) {
    event.preventDefault();
    alert("Appointment request submitted successfully! Please contact the hospital to confirm your booking.");
    this.reset();
  }
);
</script>

</body>
</html>
