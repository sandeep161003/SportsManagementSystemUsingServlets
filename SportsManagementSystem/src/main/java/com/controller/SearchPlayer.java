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


@WebServlet("/findByEmail")
public class SearchPlayer extends HttpServlet 
{
	
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		
			String email = request.getParameter("email");
			PlayerDAO dao = new PlayerDAO();
			
			try {
				Player player = dao.searchPlayer(email);
				if(player.getEmail() != null) {
					RequestDispatcher dispatcher = request.getRequestDispatcher("viewplayer.jsp");
					request.setAttribute("player", player);
					dispatcher.forward(request, response);
				}else {
					RequestDispatcher dispatcher = request.getRequestDispatcher("search.jsp");
					request.setAttribute("status", "Player not found.....");
					dispatcher.forward(request, response);
				}
				
			} catch (ClassNotFoundException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}

}
