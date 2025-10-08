package com.spring.mvc;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.DAO.Student;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class myController {
	@GetMapping("/")
	public String homePage() {
		return "home.jsp";
	}

	@GetMapping("/user")
	public String userPage() {
		return "user.jsp";
	}

	@GetMapping("/studentInfo")
	public String studentDetails(Model model) {
		model.addAttribute("sName", "Sagar Raj");
		model.addAttribute("sid", "101");
		model.addAttribute("sAge", "24");
		return "StudentDetails.jsp";
	}

	@GetMapping("/employeeInfo")
	public String employeeDetails(ModelMap map) {
		map.put("eid", "121");
		map.put("eName", "Xyzabc");
		map.put("eSalary", "1540000");
		return "Employee.jsp";
	}

	@GetMapping("/application")
	public ModelAndView getAppInfo() {
		ModelAndView view = new ModelAndView("view.jsp");
		view.addObject("appName", "Instagram");
		view.addObject("appVersion", "87.5");

		return view;
	}

	@PostMapping("/submitUser")
	public String submitUser(HttpServletRequest req, Model model) {
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String username = req.getParameter("username");
		model.addAttribute("name", name);
		model.addAttribute("email", email);
		model.addAttribute("username", username);

		return "userDetails.jsp";
	}
	
	@PostMapping("/submitStudent")
	public ModelAndView submitStudent(@ModelAttribute Student student) {
		ModelAndView view =new ModelAndView("StudentDetails.jsp");
		return view;
	}

//	@PostMapping("/submitUser")
//	public String submitUser(@RequestParam("name") String name, @RequestParam("email") String email,
//			@RequestParam("username") String username, Model model) {
//
//		model.addAttribute("name", name);
//		model.addAttribute("email", email);
//		model.addAttribute("username", username);
//
//		return "userDetails.jsp";
//	}
	
	
	@PostMapping("/login")
	public String loginEmployee(HttpServletRequest req) {
		String email=req.getParameter("email");
		String pass=req.getParameter("password");
		if(email.equals("sagarraj@gmail.com") && pass.equals("sagar123")) {
			return "EmployeeLeave.jsp";
		}
		else {
			return "EmployeeLogin.jsp";
		}
	}
	@PostMapping("/submitLeave")
	public ModelAndView submitLeave(HttpServletRequest req) {
		ModelAndView view=new ModelAndView("LeaveData.jsp");
		String reason=req.getParameter("reason");
		String sdate=req.getParameter("sDate");
		String eDate=req.getParameter("eDate");
		String leave=req.getParameter("leave");
		
		view.addObject("reason",reason);
		view.addObject("sDate",sdate);
		view.addObject("eDate",eDate);
		view.addObject("leave",leave);
		
		return view;
	}
	
}