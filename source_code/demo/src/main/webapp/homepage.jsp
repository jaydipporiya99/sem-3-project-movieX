

<%@ page import="com.dao.MovieDAOImpl" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="java.util.List" %>
<%@ page import="com.entity.MoviesDetails" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Moviex: Home</title>
    <link rel="stylesheet" href="stylesheet/main.css">
    <link rel="icon" href="assets/popcorn.png">
    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css?family=Inter:100,200,300,regular,500,600,700,800,900">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>

<body>

<!-- Main Container -->
<div class="container">
<br>
    <!-- MAIN SECTION START -->
    <main>

        <!-- BANNER SECTION START -->
        <section class="banner">
            <div class="banner-card">
                <img src="assets/squid-1.jpg" alt="John Wick 2"
                     class="banner-img">
                <div class="card-content">
                    <div class="card-info">
                        <div class="genre">
                            <span>Action</span>
                        </div>
                        <div class="year">
                            <span>2024</span>
                        </div>
                        <div class="duration">
                            <span>6h 2m</span>
                        </div>
                    </div>
                    <h2 class="card-title">squid game the game challenge</h2>
                </div>
            </div>
        </section>
        <!-- BANNER SECTION END -->

        <!-- MOVIES SECTION START -->
        <section class="movies">
            <div class="filter-bar">
                <div class="filter-dropdowns">
                    <h1>MOVIEX</h1>
                </div>
                <div class="search-bar">
                    <form action="search.jsp" method="post">
                        <input type="search" placeholder="Search movies..." name="ch">
                        <button type="submit"><i class="fas fa-search"></i></button>
                    </form>
                </div>
                <div class="filter-radios" style="display: flex; align-items: center; gap: 10px;">
    
    <!-- Pay Now बटन -->
    <button id="rzp-button1" style="background-color: #e50914; color: white; padding: 8px 16px; border-radius: 10%; border: none; cursor: pointer;">
        Pay Now
    </button>

    <!-- Logout बटन -->
    <a href="#" onclick="goBack()" style="background-color: #e50914; color: white; padding: 8px 16px; border-radius: 10%; text-decoration: none;">
        Logout
    </a>
</div>


            </div>


            <!-- ACTION SECTION -->
            <h1 style="margin-bottom: 20px">Action</h1>
            <div class="movies-grid">

                <%
                    MovieDAOImpl dao = new MovieDAOImpl(DBConnect.getConn());
                    List<MoviesDetails> list = dao.getActionMovie();

                    for (MoviesDetails b : list) {
                %>
                <div class="movie-card">
                    <div class="card-head">

                        <img src="assets/images/<%=b.getImageName()%>" alt="" class="card-img">
                        <a href="<%=b.getUrlYoutube()%>">
                            <div class="play-icon">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </a>
                    </div>
                    <div class="card-body">
                        <a href="<%=b.getUrlYoutube()%>"><h3 class="card-title"><%=b.getMovieTitle()%>
                        </h3></a>
                        <div class="card-info">
                            <span class="genre"><%=b.getMovieGenre()%></span> <span
                                class="year"><%=b.getMovieYear()%></span>
                        </div>
                    </div>
                </div>
                <%
                    }

                %>
            </div>


            <!-- ADVENTURE SECTION -->
            <h1 style="margin-bottom: 20px">Adventure</h1>
            <div class="movies-grid">
                <%
                    MovieDAOImpl dao2 = new MovieDAOImpl(DBConnect.getConn());
                    List<MoviesDetails> list2 = dao2.getAdventureMovie();

                    for (MoviesDetails b : list2) {
                %>
                <div class="movie-card">
                    <div class="card-head">

                        <img src="assets/images/<%=b.getImageName()%>" alt="" class="card-img">
                        <a href="<%=b.getUrlYoutube()%>">
                            <div class="play-icon">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </a>
                    </div>
                    <div class="card-body">
                        <a href="<%=b.getUrlYoutube()%>"><h3 class="card-title"><%=b.getMovieTitle()%>
                        </h3></a>
                        <div class="card-info">
                            <span class="genre"><%=b.getMovieGenre()%></span> <span
                                class="year"><%=b.getMovieYear()%></span>
                        </div>
                    </div>
                </div>
                <%
                    }

                %></div>

            <!-- FAMILY SECTION -->
            <h1 style="margin-bottom: 20px">Family</h1>
            <div class="movies-grid">
                <%
                    MovieDAOImpl dao3 = new MovieDAOImpl(DBConnect.getConn());
                    List<MoviesDetails> list3 = dao3.getFamilyMovie();

                    for (MoviesDetails b : list3) {
                %>
                <div class="movie-card">
                    <div class="card-head">

                        <img src="assets/images/<%=b.getImageName()%>" alt="" class="card-img">
                        <a href="<%=b.getUrlYoutube()%>">
                            <div class="play-icon">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </a>
                    </div>
                    <div class="card-body">
                        <a href="<%=b.getUrlYoutube()%>"><h3 class="card-title"><%=b.getMovieTitle()%>
                        </h3></a>
                        <div class="card-info">
                            <span class="genre"><%=b.getMovieGenre()%></span> <span
                                class="year"><%=b.getMovieYear()%></span>
                        </div>
                    </div>
                </div>
                <%
                    }

                %></div>

            <!-- HORROR SECTION -->
            <h1 style="margin-bottom: 20px">Horror</h1>
            <div class="movies-grid">
                <%
                    MovieDAOImpl dao4 = new MovieDAOImpl(DBConnect.getConn());
                    List<MoviesDetails> list4 = dao4.getHorrorMovie();

                    for (MoviesDetails b : list4) {
                %>
                <div class="movie-card">
                    <div class="card-head">

                        <img src="assets/images/<%=b.getImageName()%>" alt="" class="card-img">
                        <a href="<%=b.getUrlYoutube()%>">
                            <div class="play-icon">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </a>
                    </div>
                    <div class="card-body">
                        <a href="<%=b.getUrlYoutube()%>"><h3 class="card-title"><%=b.getMovieTitle()%>
                        </h3></a>
                        <div class="card-info">
                            <span class="genre"><%=b.getMovieGenre()%></span> <span
                                class="year"><%=b.getMovieYear()%></span>
                        </div>
                    </div>
                </div>
                <%
                    }

                %></div>

            <!-- THRILLER SECTION -->
            <h1 style="margin-bottom: 20px">Thriller</h1>
            <div class="movies-grid">
                <%
                    MovieDAOImpl dao5 = new MovieDAOImpl(DBConnect.getConn());
                    List<MoviesDetails> list5 = dao5.getThrillerMovie();

                    for (MoviesDetails b : list5) {
                %>
                <div class="movie-card">
                    <div class="card-head">

                        <img src="assets/images/<%=b.getImageName()%>" alt="" class="card-img">
                        <a href="<%=b.getUrlYoutube()%>">
                            <div class="play-icon">
                                <i class="fa-solid fa-play"></i>
                            </div>
                        </a>
                    </div>
                    <div class="card-body">
                        <a href="<%=b.getUrlYoutube()%>"><h3 class="card-title"><%=b.getMovieTitle()%>
                        </h3></a>
                        <div class="card-info">
                            <span class="genre"><%=b.getMovieGenre()%></span> <span
                                class="year"><%=b.getMovieYear()%></span>
                        </div>
                    </div>
                </div>
                <%
                    }

                %></div>
        </section>
        <!-- MOVIES SECTION END -->

    </main>
    <!-- MAIN SECTION END -->

</div>
<script>/* Toggle between adding and removing the "responsive" class to topnav when the user clicks on the icon */
function myFunction() {
    var x = document.getElementById("myTopnav");
    if (x.className === "topnav") {
        x.className += " responsive";
    } else {
        x.className = "topnav";
    }


}

function goBack() {
    window.location.href = "login.jsp";
    window.history.pushState({}, '', 'login.jsp');

}</script>
<script src="https://kit.fontawesome.com/7c7f68c3e5.js"
        crossorigin="anonymous"></script>
        <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
<script>
    var options = {
        "key": "rzp_test_RRkhxaUmrEKTtj", // 👉 यहां अपनी Razorpay Test या Live Key डालें
        "amount": 199 * 100, // राशि (₹199) पैसे में
        "currency": "INR",
        "name": "MovieX",
        "description": "Test Transaction",
        "image": "https://example.com/logo.png",
        "handler": function (response) {
            alert("🎉 Payment Successful! Payment ID: " + response.razorpay_payment_id);
        },
        "prefill": {
            "name": "Moviex",
            "email": "moviexsupport@gmail.com",
            "contact": "6356312540"
        },
        "theme": {
            "color": "#3399cc"
        }
    };

    var rzp1 = new Razorpay(options);
    document.getElementById('rzp-button1').onclick = function (e) {
        rzp1.open();
        e.preventDefault();
    }
</script>
        
</body>

</html>