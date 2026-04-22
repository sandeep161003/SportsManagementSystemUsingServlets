<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sports Management System</title>
    <style>
	@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');
	
	*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:'Poppins',sans-serif;
	}
	
	body{
	background-size:cover;
	background-position:center;
	background-repeat:no-repeat;
	min-height:100vh;
	padding-top:150px;
	transition:background-image 0.6s ease;
	background-attachment:fixed;
	}
	
	.welcome-bar{
	position:fixed;
	top:0;
	width:100%;
	text-align:center;
	padding:15px 0;
	font-size:24px;
	font-weight:bold;
	color:white;
	z-index:1000;
	background:linear-gradient(90deg,#141e30,#243b55);
	box-shadow:0 6px 20px rgba(0,0,0,0.3);
	letter-spacing:2px;
	animation:slideDown 1s ease;
	}
	
	.welcome-bar:hover{ color:beige; }
	
	nav{
	position:fixed;
	top:55px;
	width:100%;
	display:flex;
	justify-content:center;
	gap:30px;
	padding:15px 0;
	z-index:999;
	backdrop-filter:blur(8px);
	}
	
	nav a{
	color:white;
	text-decoration:none;
	font-weight:bold;
	font-size:18px;
	padding:8px 16px;
	border-radius:20px;
	transition:all .3s ease;
	}
	
	nav a:hover{
	background:rgba(255,255,255,0.2);
	color:bisque;
	transform:translateY(-2px);
	}
	
	/* ============================= */
	/* FIXED Container               */
	/* ============================= */
	.container,
	.section-content,
	.home-content{
	width: 90%;
	max-width: 960px;
	margin: 30px auto;
	background: rgba(255,255,255,0.6);
	padding: 30px;
	border-radius: 25px;
	border: 2px solid #444;
	display: none;
	box-shadow: 0 10px 30px rgba(0,0,0,0.3);
	backdrop-filter: blur(10px);
	animation: fadeUp .8s ease;
	overflow: hidden;           /* prevents content from breaking out     */
	}
	
	.container:hover{ transform:translateY(-6px); }
	
	/* ============================= */
	/* FIXED Table                   */
	/* ============================= */
	.table-wrapper{
	width: 100%;
	overflow: hidden;
	border-radius: 10px;
	margin-top: 20px;
	}

	table{
	width: 100%;
	border-collapse: collapse;
	background: white;
	border-radius: 10px;
	overflow: hidden;
	table-layout: auto;
	font-size: 12px;
	}
	
	table th{
	background: #243b55;
	color: white;
	padding: 10px 5px;
	text-align: center;
	white-space: nowrap;
	}
	
	table td{
	padding: 10px 5px;
	text-align: center;
	white-space: normal;
	word-break: break-all;
	}

	/* Email column — full visibility */
	table td:nth-child(1),
	table th:nth-child(1){
	min-width: 130px;
	word-break: break-all;
	white-space: normal;
	}

	/* Name column */
	table td:nth-child(2),
	table th:nth-child(2){
	min-width: 75px;
	white-space: normal;
	word-break: break-word;
	}

	table tr:nth-child(even){ background:#f2f2f2; }
	table tr:hover{ background:#d9edf7; transition:0.3s; }
	
	/* Edit Button */
	a[href*="edit"]{
	background:#28a745;
	color:white;
	padding:6px 12px;
	border-radius:15px;
	text-decoration:none;
	transition:.3s;
	display:inline-block;
	}
	a[href*="edit"]:hover{ background:#1e7e34; transform:scale(1.05); }
	
	/* Delete Button */
	a[href*="delete"]{
	background:#dc3545;
	color:white;
	padding:6px 12px;
	border-radius:15px;
	text-decoration:none;
	transition:.3s;
	display:inline-block;
	}
	a[href*="delete"]:hover{ background:#a71d2a; transform:scale(1.05); }
	
	form{ display:flex; flex-direction:column; }
	label{ margin-top:12px; font-weight:bold; }
	
	input,select,textarea{
	padding:10px;
	margin-top:5px;
	border:1px solid #aaa;
	border-radius:5px;
	transition:.3s;
	}
	
	input:focus{
	border-color:#243b55;
	box-shadow:0 0 6px rgba(36,59,85,0.5);
	outline:none;
	}
	
	button{
	background:#28a745;
	color:white;
	border:none;
	padding:10px 15px;
	border-radius:20px;
	cursor:pointer;
	transition:.3s;
	box-shadow:0 4px 12px rgba(0,0,0,0.2);
	margin-top:15px;
	}
	button:hover{ background:#1e7e34; transform:scale(1.05); }
	
	@keyframes fadeUp{
	from{ opacity:0; transform:translateY(40px); }
	to{ opacity:1; transform:translateY(0); }
	}
	
	@keyframes slideDown{
	from{ transform:translateY(-60px); opacity:0; }
	to{ transform:translateY(0); opacity:1; }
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

    <div class="welcome-bar">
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
        <form action="findByEmail">
            <h1 style="text-align:center;">Search Player Here</h1>
            <% if(request.getAttribute("status") != null){ %>
            	<h1 style="text-align:center; color:#dc3545;"><%=request.getAttribute("status")%></h1>
            <%} %>
            <label for="loginEmail">Email</label>
            <input type="text" name="email" required />
            <button type="submit">Search</button>
        </form>

        <!-- Search result table (shown after search) -->
        <% if(request.getAttribute("player") != null){ %>
        <div class="table-wrapper">
	        <table>
	        	<tr>
	        		<th>Email</th>
	        		<th>Name</th>
	        		<th>Age</th>
	        		<th>Gender</th>
	        		<th>Mobile</th>
	        		<th>Department</th>
	        		<th>Address</th>
	        	</tr>
	        	<tr>
	        		<td>${player.email}</td>
	        		<td>${player.name}</td>
	        		<td>${player.age}</td>
	        		<td>${player.gender}</td>
	        		<td>${player.mobile}</td>
	        		<td>${player.department}</td>
	        		<td>${player.address}</td>
	        	</tr>
	        </table>
        </div>
        <% } %>
    </div>

    <div id="registration" class="container"></div>
    <div id="login" class="container"></div>
    <div id="admin" class="section-content"></div>
    <div id="about" class="section-content"></div>
    <div id="contact" class="section-content"></div>

    <script>
        function showSection(sectionId) {
            const sections = ['home', 'registration', 'login', 'admin', 'about', 'contact'];
            const backgrounds = {
            	home:         "url('https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=1920&q=80')",
            	registration: "url('https://images.unsplash.com/photo-1521412644187-c49fa049e84d?auto=format&fit=crop&w=1920&q=80')",
            	login:        "url('https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=1920&q=80')",
            	admin:        "url('https://images.unsplash.com/photo-1508098682722-e99c43a406b2?auto=format&fit=crop&w=1920&q=80')",
            	about:        "url('https://images.unsplash.com/photo-1505253213348-cd54c3e94c89?auto=format&fit=crop&w=1920&q=80')",
            	contact:      "url('https://images.unsplash.com/photo-1517927033932-b3d18e61fb3a?auto=format&fit=crop&w=1920&q=80')"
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
