package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PlayerDAO;
import com.model.Player;


@WebServlet("/delete")
public class DeletePlayer extends HttpServlet 
{
	
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		Player player = new Player();
		
		String email = request.getParameter("email");	
		
		PlayerDAO dao = new PlayerDAO();
		
		try {
			boolean status = dao.deletePlayer(email);
			
			if(status) {
				dao.commit();
				response.sendRedirect("findAll");
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
