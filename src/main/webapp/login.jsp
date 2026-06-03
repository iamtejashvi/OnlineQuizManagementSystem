<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f4f4f4;
}

.card{
    border-radius:15px;
}

</style>

</head>

<body>

<body class="bg-light">

<div class="container">

    <div class="row justify-content-center align-items-center vh-100">

        <div class="col-md-5 col-lg-4">

            <div class="card shadow-lg border-0 rounded-4">

                <div class="card-body p-5">

                    <div class="text-center mb-4">

                        <i class="bi bi-person-circle display-1 text-primary"></i>

                        <h2 class="fw-bold mt-3">
                            Welcome Back
                        </h2>

                        <p class="text-muted">
                            Login to continue
                        </p>

                    </div>

                    <form action="LoginServlet" method="post">

                        <div class="mb-3">

                            <label class="form-label">
                                Email Address
                            </label>

                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   required>

                        </div>

                        <div class="mb-4">

                            <label class="form-label">
                                Password
                            </label>

                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   required>

                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100">

                            Login

                        </button>

                    </form>

                    <hr>

                    <div class="text-center">

                        <a href="register.jsp"
                           class="text-decoration-none">

                           New User? Register Here

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</body>
</html>