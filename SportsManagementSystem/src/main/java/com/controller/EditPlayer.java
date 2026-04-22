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


@WebServlet("/edituser")
public class EditPlayer extends HttpServlet 
{
	
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		Player player = new Player();
		
		player.setName(request.getParameter("name"));
		player.setEmail(request.getParameter("email"));
		player.setAge(Integer.parseInt(request.getParameter("age")));
		player.setGender(request.getParameter("gender"));
		player.setMobile(request.getParameter("mobile"));
		player.setDepartment(request.getParameter("department"));
		player.setAddress(request.getParameter("address"));
		
		PlayerDAO dao = new PlayerDAO();
		
		try {
			boolean status = dao.editPlayer(player);
			
			if(status) {
				dao.commit();
				response.sendRedirect("findAll");
			}else {
				RequestDispatcher dispatcher = request.getRequestDispatcher("edit.jsp");
				dao.rollback();
				request.setAttribute("status", "updation failed.....");
				dispatcher.forward(request, response);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
