<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sports Management System</title>
	<style>
	
	/* Modern Font */
	@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');
	
	* {
	    margin: 0;
	    padding: 0;
	    box-sizing: border-box;
	    font-family: 'Poppins', sans-serif;
	}
	
	/* Body Background */
	body {
	    background-size: cover;
	    background-position: center;
	    background-repeat: no-repeat;
	    min-height: 100vh;
	    padding-top: 150px;
	    transition: background-image 0.5s ease;
	}
	
	/* Welcome Bar */
	.welcome-bar {
	    position: fixed;
	    top: 0;
	    width: 100%;
	    text-align: center;
	    padding: 15px 0;
	    font-size: 24px;
	    font-weight: bold;
	    color: whitesmoke;
	    z-index: 1000;
	
	    background: linear-gradient(90deg,#0f2027,#203a43,#2c5364);
	    letter-spacing: 1px;
	    box-shadow: 0 4px 12px rgba(0,0,0,0.3);
	    backdrop-filter: blur(4px);
	}
	
	.welcome-bar:hover{
	    text-decoration: none;
	    color: beige;
	}
	
	/* Navigation */
	nav {
	    position: fixed;
	    top: 55px;
	    width: 100%;
	    display: flex;
	    justify-content: center;
	    gap: 30px;
	    padding: 15px 0;
	    z-index: 999;
	    background-color: transparent;
	}
	
	/* Navigation Links */
	nav a {
	    color: white;
	    text-decoration: none;
	    font-weight: bold;
	    font-size: 18px;
	    cursor: pointer;
	
	    padding: 6px 12px;
	    border-radius: 8px;
	    transition: all 0.3s ease;
	}
	
	nav a:hover {
	    text-decoration: underline;
	    color: bisque;
	    background: rgba(255,255,255,0.15);
	}
	
	/* Content Containers */
	.container{
    max-width: 420px;
    margin: 120px auto;
    padding: 35px;

    border-radius: 20px;

    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);

    border: 1px solid rgba(255,255,255,0.4);

    box-shadow: 0 10px 40px rgba(0,0,0,0.4);

    text-align: left;
    color: #111;

    transition: all 0.4s ease;
}

.container:hover{
    transform: translateY(-8px) scale(1.02);
    box-shadow: 0 20px 60px rgba(0,0,0,0.6);
}
	
	.home-content:hover{
	    text-decoration: none;
	    color: black;
	}
	
	/* Form */
	form {
	    display: flex;
	    flex-direction: column;
	}
	
	/* Labels */
	label {
	    margin-top: 12px;
	    font-weight: bold;
	}
	
	/* Inputs */
	input,
	select,
	textarea {
	    padding: 10px;
	    margin-top: 5px;
	    border: 1px solid #aaa;
	    border-radius: 5px;
	    transition: 0.3s;
	}
	
	input:focus,
	select:focus,
	textarea:focus{
	    border-color:#2c5364;
	    box-shadow:0 0 5px rgba(44,83,100,0.5);
	    outline:none;
	}
	
	/* Gender Section */
	.gender {
	    display: flex;
	    justify-content: space-around;
	    margin-top: 5px;
	}
	
	.gender label {
	    font-weight: normal;
	}
	
	/* Button */
	button {
	    margin-top: 20px;
	    padding: 12px;
	    background-color: lightblue;
	    color: white;
	    border: none;
	    border-radius: 25px;
	    font-size: 16px;
	    cursor: pointer;
	    transition: background-color 0.3s ease;
	
	    box-shadow:0 4px 10px rgba(0,0,0,0.25);
	}
	
	button:hover {
	    background-color: #005f9e;
	}
	
	/* Home Content */
	.home-content {
	    text-align: center;
	    font-size: 24px;
	    font-weight: bold;
	    color: darkslategray;
	}
	
	</style>
</head>

<body>
    <div class="welcome-bar" >
        <h3>WELCOME TO SPORTS MANAGEMENT SYSTEM</h3>
    </div>

    <nav>
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Registration</a>
        <a href="login.jsp">Login</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>
    </nav>

    <div id="home" class="container">
		
		<h2>Contact Us</h2>
		
		<div class="contact-info">
		<p><span>Email:</span> sayanedisandeep16@gmail.com</p>
		<p><span>Phone:</span> +91 7989843256</p>
		<p><span>Address:</span> Near Shivalayam</p>
		<p>Eluru, India</p>
		</div>
	
	</div>
    <div id="registration" class="container">
        
    </div>
    <div id="login" class="container">
        
    </div>

    <div id="admin" class="section-content">
    </div>

    <div id="about" class="section-content">
        
    </div>

    <div id="contact" class="section-content">
        
    </div>

    <script>
        function showSection(sectionId) {
            const sections = ['home', 'registration', 'login', 'admin', 'about', 'contact'];
            const backgrounds = {
            	    home: "url('https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=1920&q=80')",
            	    registration: "url('https://images.unsplash.com/photo-1521412644187-c49fa049e84d?auto=format&fit=crop&w=1920&q=80')",
            	    login: "url('https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=1920&q=80')",
            	    admin: "url('https://images.unsplash.com/photo-1508098682722-e99c43a406b2?auto=format&fit=crop&w=1920&q=80')",
            	    about: "url('https://images.unsplash.com/photo-1505253213348-cd54c3e94c89?auto=format&fit=crop&w=1920&q=80')",
            	    contact: "url('https://images.unsplash.com/photo-1517927033932-b3d18e61fb3a?auto=format&fit=crop&w=1920&q=80')"
            	};


            sections.forEach(id => {
                document.getElementById(id).style.display = (id === sectionId) ? 'block' : 'none';
            });

            document.body.style.backgroundImage = backgrounds[sectionId] || '';
        }

        showSection('home');
    </script>

</body>

</html>