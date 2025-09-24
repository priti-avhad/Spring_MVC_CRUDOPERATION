package org.techhub.repository;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.techhub.model.Product;

@Repository
public class ProductRepoImpl implements ProductRepo{
	
	@Autowired
	private JdbcTemplate jdbcTemplate;
	
	// for save
	
	public void save(Product product) {
		String sql="insert into products (name,price) values (?,?) ";
		jdbcTemplate.update(sql,product.getName(), product.getPrice());
		
	}

	@Override
	public Product get(int id) {
		String sql="select * from products where id=?";
		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(Product.class),id);
		
	}

	@Override
	public List<Product> list() {
		String sql="select * from products";
		return jdbcTemplate.query(sql,new BeanPropertyRowMapper<>(Product.class));
	}

	@Override
	public void delete(int id) {
		String sql="delete from products where id=?";
		jdbcTemplate.update(sql,id);
	}

	@Override
	public void update(Product product) {
		String sql="update products set name=?, price=? where id=?";
		jdbcTemplate.update(sql,product.getName(), product.getPrice(), product.getId());
	}
}
