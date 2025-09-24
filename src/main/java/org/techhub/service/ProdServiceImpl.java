package org.techhub.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.techhub.model.Product;
import org.techhub.repository.ProductRepo;
@Service
public class ProdServiceImpl implements ProdService{

	@Autowired
	private ProductRepo productRepo;
	@Override
	public void save(Product product) {
		productRepo.save(product);
		
	}
	@Override
	public Product get(int id) {
		// TODO Auto-generated method stub
		return productRepo.get(id);
	}
	@Override
	public List<Product> list() {
		// TODO Auto-generated method stub
		return productRepo.list();
	}
	@Override
	public void delete(int id) {
		productRepo.delete(id);
		
	}
	@Override
	public void update(Product product) {
		productRepo.update(product);
		
	}
	
}
