<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quiz Result</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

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

<div class="card shadow-lg border-0 text-center p-5">

    <div class="display-1">
        BOOOYAAH!!
    </div>

    <h1 class="fw-bold text-success">
        Quiz Completed!
    </h1>

    <p class="text-muted">
        Your quiz has been submitted successfully.
    </p>

    <div class="mt-4">

        <span class="badge bg-success fs-2 p-3">

            Score:
            <%= request.getParameter("score") %>

        </span>

    </div>

    <div class="mt-5">

        <a href="quiz.jsp"
           class="btn btn-primary me-2">

            Attempt Again

        </a>

        <a href="dashboard.jsp"
           class="btn btn-secondary">

            Dashboard

        </a>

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