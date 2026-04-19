<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    height: 100vh;
    background: linear-gradient(135deg, #4facfe, #00f2fe);
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Segoe UI';
}

.login-card {
    background: rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
    padding: 40px;
    border-radius: 15px;
    width: 350px;
    color: white;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

.login-card input {
    border-radius: 10px;
}

.login-btn {
    border-radius: 10px;
    transition: 0.3s;
}

.login-btn:hover {
    transform: scale(1.05);
}
</style>

</head>

<body>

<div class="login-card text-center">

    <h2 class="mb-4">🔐 Admin Login</h2>

    <form action="login" method="post">

        <input type="text" name="username"
               class="form-control mb-3"
               placeholder="Username" required>

        <input type="password" name="password"
               class="form-control mb-3"
               placeholder="Password" required>

        <button class="btn btn-dark w-100 login-btn">Login</button>

    </form>

</div>

</body>
</html>