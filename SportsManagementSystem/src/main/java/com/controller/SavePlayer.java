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


@WebServlet("/save")
public class SavePlayer extends HttpServlet 
{
	
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		Player player = new Player();
		
		player.setName(request.getParameter("name"));
		player.setEmail(request.getParameter("email"));
		player.setPassword(request.getParameter("password"));
		player.setAge(Integer.parseInt(request.getParameter("age")));
		player.setGender(request.getParameter("gender"));
		player.setMobile(request.getParameter("mobile"));
		player.setDepartment(request.getParameter("department"));
		player.setAddress(request.getParameter("address"));
		
		PlayerDAO dao = new PlayerDAO();
		
		try {
			boolean status = dao.savePlayer(player);
			RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");
			if(status) {
				dao.commit();
				request.setAttribute("status", "Registered successfully....");
				dispatcher.forward(request, response);
			}else {
				dao.rollback();
				request.setAttribute("status", "Registration failed.....");
				dispatcher.forward(request, response);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
