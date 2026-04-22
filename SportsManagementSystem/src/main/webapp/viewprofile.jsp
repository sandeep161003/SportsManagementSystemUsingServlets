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

/* BODY */
body {
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    min-height: 100vh;
    padding-top: 150px;
    transition: background-image 0.5s ease;
}

/* WELCOME BAR */
.welcome-bar {
    position: fixed;
    top: 0;
    width: 100%;
    text-align: center;
    padding: 18px 0;
    font-size: 26px;
    font-weight: 600;
    color: #fff;
    z-index: 1000;

    background: linear-gradient(90deg,#0f2027,#203a43,#2c5364);
    letter-spacing: 1px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.4);
    backdrop-filter: blur(6px);
}

.welcome-bar:hover{
    color: #f5deb3;
}

/* NAVBAR */
nav {
    position: fixed;
    top: 65px;
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 30px;
    padding: 12px 0;
    z-index: 999;

    background: rgba(0,0,0,0.2);
    backdrop-filter: blur(8px);
}

/* NAV LINKS */
nav a {
    color: #fff;
    text-decoration: none;
    font-weight: 500;
    font-size: 18px;
    padding: 6px 14px;
    border-radius: 8px;
    transition: all 0.3s ease;
}

nav a:hover {
    color: #ffe4c4;
    background: rgba(255,255,255,0.2);
    transform: translateY(-2px);
}

/* CONTAINER (GLASS EFFECT) */
.container,
.section-content,
.home-content {
    max-width: 860px;
    margin: 40px auto;

    background: rgba(255, 255, 255, 0.30);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);

    padding: 30px 24px;
    border-radius: 20px;
    border: 1px solid rgba(255,255,255,0.45);

    display: none;

    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);

    transition: all 0.4s ease;
}

.container:hover,
.section-content:hover,
.home-content:hover{
    transform: translateY(-8px) scale(1.01);
    box-shadow: 0 20px 60px rgba(0,0,0,0.6);
}

/* WELCOME HEADING */
.container h2 {
    font-size: 22px;
    font-weight: 600;
    color: #1a2a3a;
    margin-bottom: 20px;
}

/* ─── UPGRADED TABLE ─── */
.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border-radius: 14px;
    box-shadow: 0 6px 24px rgba(0,0,0,0.25);
}

table {
    width: 100%;
    min-width: 560px;
    border-collapse: collapse;
    font-size: 13.5px;
    table-layout: fixed;
}

/* Header row — dark navy like image 2 */
table thead tr {
    background: #1e3a52;
}

table thead th {
    color: #ffffff;
    font-weight: 600;
    padding: 13px 10px;
    text-align: center;
    letter-spacing: 0.4px;
    border: none;
    word-break: break-word;
}

/* Body rows */
table tbody tr {
    background: rgba(255, 255, 255, 0.75);
    transition: background 0.25s ease;
}

table tbody tr:nth-child(even) {
    background: rgba(230, 240, 250, 0.75);
}

table tbody tr:hover {
    background: rgba(200, 225, 245, 0.90);
}

table tbody td {
    padding: 12px 10px;
    text-align: center;
    color: #1a2a3a;
    border: none;
    border-bottom: 1px solid rgba(0,0,0,0.06);
    word-break: break-word;
    overflow-wrap: break-word;
}

/* FORM */
form {
    display: flex;
    flex-direction: column;
}

/* LABELS */
label {
    margin-top: 12px;
    font-weight: 500;
}

/* INPUT FIELDS */
input,
select,
textarea {
    padding: 10px;
    margin-top: 5px;
    border-radius: 8px;
    border: 1px solid rgba(0,0,0,0.2);

    transition: all 0.3s ease;
}

/* INPUT FOCUS EFFECT */
input:focus,
select:focus,
textarea:focus{
    outline: none;
    border-color: #2c5364;
    box-shadow: 0 0 8px rgba(44,83,100,0.6);
    transform: scale(1.02);
}

/* GENDER */
.gender {
    display: flex;
    justify-content: space-around;
    margin-top: 8px;
}

.gender label {
    font-weight: normal;
}

/* BUTTON */
button {
    margin-top: 20px;
    padding: 12px;

    background: linear-gradient(90deg,#36d1dc,#5b86e5);
    color: white;

    border: none;
    border-radius: 25px;
    font-size: 16px;

    cursor: pointer;
    transition: all 0.3s ease;

    box-shadow: 0 6px 15px rgba(0,0,0,0.3);
}

button:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.5);
}

/* HOME TEXT */
.home-content {
    text-align: center;
    font-size: 26px;
    font-weight: 600;
    color: #1f2d3d;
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
        <a href="player.jsp">Home</a>
        <a href="viewprofile">View Profile</a>
        <a href="logout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Welcome to <%=session.getAttribute("email")%></h2>
        <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Email</th>
                    <th>Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>Mobile</th>
                    <th>Department</th>
                    <th>Address</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>${player.email}</td>
                    <td>${player.name}</td>
                    <td>${player.age}</td>
                    <td>${player.gender}</td>
                    <td>${player.mobile}</td>
                    <td>${player.department}</td>
                    <td>${player.address}</td>
                </tr>
            </tbody>
        </table>
        </div>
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
