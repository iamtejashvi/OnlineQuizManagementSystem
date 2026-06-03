<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Question</title>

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

    <div class="row justify-content-center">

        <div class="col-md-7">

            <div class="card shadow p-4">

                <h2 class="text-center mb-4">
                    Add Quiz Question
                </h2>

                <form action="AddQuestionServlet" method="post">

                    <div class="mb-3">

                        <textarea name="question"
                                  class="form-control"
                                  placeholder="Enter Question"
                                  required></textarea>

                    </div>

                    <div class="mb-3">

                        <input type="text"
                               name="option1"
                               class="form-control"
                               placeholder="Option 1"
                               required>

                    </div>

                    <div class="mb-3">

                        <input type="text"
                               name="option2"
                               class="form-control"
                               placeholder="Option 2"
                               required>

                    </div>

                    <div class="mb-3">

                        <input type="text"
                               name="option3"
                               class="form-control"
                               placeholder="Option 3"
                               required>

                    </div>

                    <div class="mb-3">

                        <input type="text"
                               name="option4"
                               class="form-control"
                               placeholder="Option 4"
                               required>

                    </div>

                    <div class="mb-3">

                        <input type="text"
                               name="correct"
                               class="form-control"
                               placeholder="Correct Answer"
                               required>

                    </div>

                    <button type="submit"
                            class="btn btn-primary w-100">

                        Add Question

                    </button>

                </form>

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
</html>