package com.app.dao;

import java.util.List;
import java.util.Optional;

import org.apache.ibatis.session.SqlSession;

import com.app.myBatis.config.MyBatisConfig;
import com.app.vo.ProductVO;

public class ProductDAO {
	
	public SqlSession sqlSession;
	
	public ProductDAO() {
		sqlSession = MyBatisConfig.getSqlSessionFactory().openSession(true);
	}
	
//	상품 추가
	public void insert(ProductVO productVo) {
		sqlSession.insert("product.insert", productVo);
	}
	
//	상품 전체 조회(목록)
	public List<ProductVO> selectAll() {
		List<ProductVO> products = sqlSession.selectList("product.selectAll");
		return products;
	}
	
//	상품 조회(상제 조회)
	public Optional<ProductVO> select(Long id) {
		return Optional.ofNullable(sqlSession.selectOne("product.select", id));
	}
	
//	상품 수정
	public void update(ProductVO productVo) {
		sqlSession.update("product.update", productVo);
	}
//	상품 삭제
	public void delete(Long id) {
		sqlSession.delete("product.delete", id);
	}
}
