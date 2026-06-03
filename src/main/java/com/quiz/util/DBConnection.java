package com.quiz.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            System.out.println("Loading Driver...");

            Class.forName("com.mysql.cj.jdbc.Driver");

            System.out.println("Driver Loaded");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/onlinequiz",
                "root",
                "Ishuisha@123"
            );

            System.out.println("Database Connected Successfully");

        } catch (Exception e) {

            System.out.println("ERROR:");
            e.printStackTrace();

        }

        return con;
    }
}