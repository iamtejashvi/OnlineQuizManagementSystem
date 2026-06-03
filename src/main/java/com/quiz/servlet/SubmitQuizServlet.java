package com.quiz.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.quiz.util.DBConnection;

@WebServlet("/SubmitQuizServlet")
public class SubmitQuizServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;

        try {

            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM questions";

            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                int id = rs.getInt("id");

                String correct =
                    rs.getString("correct_answer");

                String userAnswer =
                    request.getParameter("q" + id);

                if(correct.equals(userAnswer)) {

                    score++;

                }
            }

            String user =
            	    (String) request.getSession()
            	    .getAttribute("user");

            	String insertQuery =
            	    "INSERT INTO results(user_email, score) VALUES(?, ?)";

            	PreparedStatement ps2 =
            	    con.prepareStatement(insertQuery);

            	ps2.setString(1, user);

            	ps2.setInt(2, score);

            	ps2.executeUpdate();

            	response.sendRedirect(
            	    "result.jsp?score=" + score
            	);

        } catch(Exception e) {

            e.printStackTrace();

        }
    }
}