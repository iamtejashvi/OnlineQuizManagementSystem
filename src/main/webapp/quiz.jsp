<%

String user = (String)session.getAttribute("user");

if(user == null){

    response.sendRedirect("login.jsp");

}
%>

<%@ page import="java.sql.*" %>
<%@ page import="com.quiz.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Quiz</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
.card{
    transition: all 0.3s ease;
}

.card:hover{
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

.btn{
    border-radius: 10px;
}

body{
    background: linear-gradient(
        135deg,
        #f8f9fa,
        #e9ecef
    );
}
</style>

</head>

<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="dashboard.jsp">

            <i class="bi bi-journal-check"></i>
            Online Quiz App

        </a>

        <span class="navbar-text text-white">

            Welcome,
            <%= session.getAttribute("user") %>

        </span>

    </div>

</nav>
<div class="container mt-5">

    <div class="card shadow p-4">

        <h2 class="text-center mb-4">
            Online Quiz
        </h2>
        
        <div class="alert alert-danger text-center fs-5 fw-bold">
			<i class="bi bi-clock-fill"></i>
		    Time Remaining:
		    <span id="timer">60</span> seconds
		
		</div>

        <form action="SubmitQuizServlet" method="post">

<%

try{

    Connection con = DBConnection.getConnection();

    String query = "SELECT * FROM questions";

    PreparedStatement ps = con.prepareStatement(query);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

%>

        <div class="mb-4">

			<div class="card shadow-sm mb-4">

    				<div class="card-body">
		            <h5 class="fw-bold text-primary">
		                <%= rs.getInt("id") %>.
		                <%= rs.getString("question") %>
		            </h5>
		
		            <div class="form-check">
		
		                <input class="form-check-input"
		                       type="radio"
		                       name="q<%= rs.getInt("id") %>"
		                       value="<%= rs.getString("option1") %>">
		
		                <label class="form-check-label">
		                    <%= rs.getString("option1") %>
		                </label>
		
		            </div>
		
		            <div class="form-check">
		
		                <input class="form-check-input"
		                       type="radio"
		                       name="q<%= rs.getInt("id") %>"
		                       value="<%= rs.getString("option2") %>">
		
		                <label class="form-check-label">
		                    <%= rs.getString("option2") %>
		                </label>
		
		            </div>
		
		            <div class="form-check">
		
		                <input class="form-check-input"
		                       type="radio"
		                       name="q<%= rs.getInt("id") %>"
		                       value="<%= rs.getString("option3") %>">
		
		                <label class="form-check-label">
		                    <%= rs.getString("option3") %>
		                </label>
		
		            </div>
		
		            <div class="form-check">
		
		                <input class="form-check-input"
		                       type="radio"
		                       name="q<%= rs.getInt("id") %>"
		                       value="<%= rs.getString("option4") %>">
		
		                <label class="form-check-label">
		                    <%= rs.getString("option4") %>
		                </label>
		            </div>
				</div>
			</div>
        </div>

<%

    }

}catch(Exception e){

    out.println(e);

}

%>
			<div class="text-center mb-3">

			    <a href="dashboard.jsp"
			       class="btn btn-outline-secondary">
			
			       Back to Dashboard
			
			    </a>
			
			</div>

            <div class="text-center">

			    <button type="submit"
			            class="btn btn-success btn-lg px-5">
			
			        Submit Quiz
			
			    </button>
			
			</div>

        </form>

    </div>

</div>

<script>

let timeLeft = 60;

let timer = document.getElementById("timer");

let quizTimer = setInterval(function(){

    timeLeft--;

    timer.innerText = timeLeft;

    if(timeLeft <= 0){

        clearInterval(quizTimer);

        alert("Time is up!");

        document.forms[0].submit();

    }

}, 1000);

</script>
<footer class="text-center text-muted mt-5 mb-3">

    <hr>

    <p>

        © 2026 Online Quiz Application

        <br>

        Developed using JSP, Servlets, JDBC & MySQL

    </p>

</footer>
</body>
</html>