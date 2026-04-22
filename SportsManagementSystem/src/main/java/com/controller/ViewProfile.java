package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.PlayerDAO;
import com.model.Player;


@WebServlet("/viewprofile")
public class ViewProfile extends HttpServlet 
{
	
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
			HttpSession session = request.getSession(true);
			String email = (String)session.getAttribute("email");
			
			PlayerDAO dao = new PlayerDAO();
			
			try {
				Player player = dao.searchPlayer(email);
				
					RequestDispatcher dispatcher = request.getRequestDispatcher("viewprofile.jsp");
					request.setAttribute("player", player);
					dispatcher.forward(request, response);
				
			} catch (ClassNotFoundException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}

}
