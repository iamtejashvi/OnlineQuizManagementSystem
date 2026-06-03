<%

String user = (String)session.getAttribute("user");

if(user == null){

    response.sendRedirect("login.jsp");

}

%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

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

	<div class="alert alert-primary shadow-sm">

	  	  <h4 class="mb-1">
		
		        Welcome,
		        <%= session.getAttribute("user") %>
		
		    </h4>
		
		    <small>
		        Manage quizzes and track performance.
		    </small>
		
		</div>

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="dashboard.jsp">

            <i class="bi bi-journal-check"></i>
            Online Quiz Management System

        </a>

        <span class="navbar-text text-white">

            Welcome,
            <%= session.getAttribute("user") %>

        </span>

    </div>

</nav>
<body class="bg-light">

<div class="container mt-5">

    <div class="text-center mb-5">

        <h1 class="fw-bold">
            Online Quiz Dashboard
        </h1>

        <p class="text-muted">
            Manage quizzes, questions and results
        </p>

    </div>

    <div class="row g-4">

        <div class="col-md-6">

            <div class="card shadow-lg border-0 h-100">

                <div class="card-body text-center p-4">

                    <i class="bi bi-pencil-square display-3 text-primary"></i>

                    <h3 class="mt-3">
                        <i class="bi bi-pencil-square"></i>
						Attempt Quiz
                    </h3>

                    <p class="text-muted">
                        Start the online quiz and test your knowledge.
                    </p>

                    <a href="quiz.jsp"
                       class="btn btn-primary">

                        Start Quiz

                    </a>

                </div>

            </div>

        </div>

        <div class="col-md-6">

            <div class="card shadow-lg border-0 h-100">

                <div class="card-body text-center p-4">

                    <i class="bi bi-plus-circle display-3 text-success"></i>

                    <h3 class="mt-3">
                        <i class="bi bi-plus-circle"></i>
						Add Question
                    </h3>

                    <p class="text-muted">
                        Create and manage quiz questions.
                    </p>

                    <a href="addQuestion.jsp"
                       class="btn btn-success">

                        Add Question

                    </a>

                </div>

            </div>

        </div>

        <div class="col-md-6">

            <div class="card shadow-lg border-0 h-100">

                <div class="card-body text-center p-4">

                    <i class="bi bi-bar-chart display-3 text-warning"></i>

                    <h3 class="mt-3">
                        <i class="bi bi-bar-chart"></i>
						View Results
                    </h3>

                    <p class="text-muted">
                        Check previous quiz attempts and scores.
                    </p>

                    <a href="history.jsp"
                       class="btn btn-warning">

                        View History

                    </a>

                </div>

            </div>

        </div>

        <div class="col-md-6">

            <div class="card shadow-lg border-0 h-100">

                <div class="card-body text-center p-4">

                    <i class="bi bi-box-arrow-right display-3 text-danger"></i>

                    <h3 class="mt-3">
                        Logout
                    </h3>

                    <p class="text-muted">
                        Securely sign out of the application.
                    </p>

                    <a href="LogoutServlet"
                       class="btn btn-danger">

                        Logout

                    </a>

                </div>

            </div>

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

</body>
</html>