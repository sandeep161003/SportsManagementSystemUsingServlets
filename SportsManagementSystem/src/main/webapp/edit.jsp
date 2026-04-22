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
		
		/* Background */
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
		
		    background: linear-gradient(90deg,#1e3c72,#2a5298);
		    letter-spacing: 1px;
		    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
		    backdrop-filter: blur(5px);
		    transition: all 0.3s ease;
		}
		
		.welcome-bar:hover{
		    text-decoration: none;
		    color: beige;
		    letter-spacing: 2px;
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
		    backdrop-filter: blur(6px);
		}
		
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
		    transform: translateY(-2px);
		}
		
		/* Containers */
		.container,
		.section-content,
		.home-content {
		    max-width: 500px;
		    margin: 30px auto;
		    background: rgba(255, 255, 255, 0.6);
		    padding: 30px;
		    border-radius: 25px;
		    border: 2px solid #444;
		    display: none;
		    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
		
		    backdrop-filter: blur(8px);
		    transition: all 0.3s ease;
		}
		
		.container:hover,
		.section-content:hover,
		.home-content:hover{
		    transform: translateY(-5px);
		    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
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
		    transition: all 0.3s ease;
		}
		
		input:focus,
		select:focus,
		textarea:focus{
		    border-color:#2a5298;
		    box-shadow:0 0 6px rgba(42,82,152,0.4);
		    outline:none;
		}
		
		/* Gender */
		.gender {
		    display: flex;
		    justify-content: space-around;
		    margin-top: 5px;
		}
		.department{
		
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
		    transform: scale(1.05);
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
	
	<% 
			String email = (String)session.getAttribute("email");
			if(email == null){
				response.sendRedirect("login.jsp");
			}
		%>
    <div class="welcome-bar" >
        <h3>WELCOME TO SPORTS MANAGEMENT SYSTEM</h3>
    </div>

    <nav>
        <a href="dean.jsp">Home</a>
        <a href="findAll">View Players</a>
        <a href="search.jsp">Search Player</a>
        <a href="logout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Welcome to <%=session.getAttribute("email")%></h2>
        <form action = 'edituser'>
            <h1 style="text-align: center;">Edit Player Here</h1>
            
            <% if(request.getAttribute("status") != null){ %>
            		<h1 style="text-align: center;"><%=request.getAttribute("status")%> </h1>
            <%} %>
			
            <label for="name">Name</label>
            <input type="text" name="name" value = '<%=request.getParameter("name") %>' required />

            <label for="email">Email</label>
            <input type="text" name="email" value = '<%=request.getParameter("email") %>' required readonly/>

            <label for="age">Enter Age</label>
            <input type="text" name="age" value = '<%=request.getParameter("age") %>' required />


			<label>Gender</label>
            <div class="gender">
                <label><input type="radio" name="gender" value="male" required /> Male</label>
                <label><input type="radio" name="gender" value="female" required /> Female</label>
                <label><input type="radio" name="gender" value="others" required /> Others</label>
            </div>

            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" value = '<%=request.getParameter("mobile") %>' pattern="[0-9]{10}" required />


            <label for="department">Sports Department</label>

				<select name="department" id="department" required>
				    <option value="">-- Select Department --</option>
				    <option value="cricket">Cricket</option>
				    <option value="football">Football</option>
				    <option value="volleyball">Volleyball</option>
				    <option value="basketball">Basketball</option>
				    <option value="badminton">Badminton</option>
				    <option value="tabletennis">Table Tennis</option>
				</select>

            <label for="address">Address</label>
            <textarea name="address" rows="3" required> <%=request.getParameter("address") %> </textarea>

            <button type="submit">Update</button>
        </form>
        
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