package cn.tedu.drug.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import cn.tedu.drug.entity.DrugCategory;
/**
 * 商品类别，持久层，接口
 * @author PHP
 *
 */
public interface DrugCategoryDao {
	
	/**
	 * 查询商品类别表的categoryId和categoryName
	 * @return
	 */
	List<DrugCategory> findByCategoryIdCategoryName();
	
	/**
	 * 根据商品类别名称查询
	 * @param categoryName
	 * @return
	 */
	DrugCategory findByCategoryName(String categoryName);
	
	/**
	 * 添加商品类别
	 * @param drugCategory
	 * @return
	 */
	Integer insertDrugCategory(DrugCategory drugCategory);
	
	/**
	 * 根据条件查询商品类别所有数据
	 * @return
	 */
	List<DrugCategory> selectDrugCategoryForPage(Map<String,Object> map);
	
	/**
	 * 根据条件查询商品类别总条数
	 * @param map
	 * @return
	 */
	Long selectCountDrugCategory(Map<String,Object> map);
	
	/**
	 * 根据商品类别id查询商品类别名称
	 * @param CategoryId
	 * @return
	 */			
	DrugCategory findByCategoryId(Integer categoryId);
	
	/**
	 * 根据商品类别id删除商品类别
	 * @param categoryId
	 * @return
	 */
	Integer deleteDrugCategoryByids(String[] categoryIds);
	
	/**
	 * 根据类别id判断，该条数据是否被引用
	 * @param categoryId
	 * @return
	 */
	Integer deleteBycategoryId(Integer categoryId);
	
	/**
	 * 根据商品类别id，查询改条数据
	 * @param categoryId
	 * @return
	 */
	DrugCategory selectDrugCategoryBycategoryId(Integer categoryId);
	
	/**
	 * 根据id，进行修改数据
	 * @param categoryId
	 * @return
	 */
	Integer updateDrugCategoryBycategoryId(DrugCategory drugCategory);
	List<HashMap> shan();
	
}
