package org.techhub.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.techhub.model.Product;
import org.techhub.service.ProdService;

@Controller
public class ProdCtrl {
	
	@Autowired
	private ProdService prodService;
	
	//homepage
	@GetMapping("/")
	public String Home()
	{
		return "HomePage";
	}

	//insert
	@GetMapping("/add")
	public String addForm(Model model)
	{
		model.addAttribute("product", new Product());
		return "Add";
	}
	
	
	@PostMapping("/save")
	public String save(@ModelAttribute("product") Product product)
	{ 
		prodService.save(product);	
		return "Add";
	}
	
	//view
	@GetMapping("/view")
	public String listProduct(Model model) {
		model.addAttribute("product", prodService.list());
		return "viewData";
		
	}
	
	
	//delete
	@GetMapping("/delete/{id}")
	public String delete(@PathVariable int id)
	{
		prodService.delete(id);
		return "redirect:/view";
		
	}
	
	//update
	 @GetMapping("/edit/{id}")
	    public String updateForm(@PathVariable int id, Model model) {
	        Product product = prodService.get(id);
	        model.addAttribute("product", product);
	        return "EditForm";
	    }
	    
	   
	    @PostMapping("/edit/update")
	    public String updateProduct(@ModelAttribute("product") Product product) {
	        prodService.update(product);
	        return "redirect:/view";
	    }
}

	
	
	

