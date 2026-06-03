<%@ page import="java.sql.*" %>
<%@ page import="com.quiz.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quiz History</title>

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

        <h2 class="text-center fw-bold mb-4">
            Quiz Result History
        </h2>

		<div class="text-end mb-3">

		    <a href="dashboard.jsp"
		       class="btn btn-outline-primary">
		
		       Dashboard
		
		    </a>
		
		</div>

		<%
		boolean hasRecords = false;
		%>
		
        <table class="table table-striped table-hover table-bordered align-middle">

            <tr class="table-primary">

                <th>Email</th>
                <th>Score</th>
                <th>Date</th>

            </tr>

<%

try{

    Connection con = DBConnection.getConnection();

    String query = "SELECT * FROM results";

    PreparedStatement ps =
        con.prepareStatement(query);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

%>
			<%
				hasRecords = true;
			%>

            <tr>

                <td>
                    <%= rs.getString("user_email") %>
                </td>

                <td>
                    <%= rs.getInt("score") %>
                </td>

                <td>
                    <%= rs.getTimestamp("quiz_date") %>
                </td>

            </tr>

<%

    }

}catch(Exception e){

    out.println(e);

}

%>

        </table>
        
        <div class="alert alert-info">
		    No quiz attempts found.		
		</div>

    </div>

</div>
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