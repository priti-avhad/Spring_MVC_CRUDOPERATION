package org.techhub.service;

import java.util.List;

import org.techhub.model.Product;

public interface ProdService {
	void save(Product product); //insert
	Product get(int id);		//view
	List<Product> list();
	void delete(int id);		//delete
	void update(Product product);		//update
}
