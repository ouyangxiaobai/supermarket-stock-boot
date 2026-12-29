package cn.tedu.drug.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import cn.tedu.drug.entity.DrugCategory;
import cn.tedu.drug.entity.domain.PaginationVO;
import cn.tedu.drug.service.exception.CategoryNameDuplicateException;
import cn.tedu.drug.service.exception.DeleteException;
import cn.tedu.drug.service.exception.ForeignKeyReferenceException;
import cn.tedu.drug.service.exception.InsertException;
import cn.tedu.drug.service.exception.UpdateException;
/**
 * 添加商品类别，业务层，接口
 * @author PHP
 *
 */
public interface IDrugCategoryService {
	/**
	 * 添加商品类别
	 * @param drugCategory
	 * @throws CategoryNameDuplicateException
	 * @throws InsertException
	 */
	void addDrugCategory(DrugCategory drugCategory) throws CategoryNameDuplicateException,InsertException;
	
	/**
	 * 根据条件查询商品类别所有数据
	 */
	PaginationVO<DrugCategory> getSelectDrugCategory(Map<String,Object> map);
	
	/**
	 * 查询商品类别表的categoryId和categoryName
	 * @return
	 */
	List<DrugCategory> getfindByCategoryIdCategoryName();
	
	/**
	 * 根据商品类别id查询商品类别名称
	 * @param CategoryId
	 * @return
	 */
	DrugCategory getfindByCategoryId(Integer CategoryId);
	
	/**
	 * 根据商品类别id删除商品类别
	 * @param categoryId
	 * @return
	 */
	void getdeleteDrugCategory(String[] categoryIds) throws DeleteException,ForeignKeyReferenceException;
	
	/**
	 * 根据商品类别id，查询改条数据,用于修改和详情查询
	 * @param categoryId
	 * @return
	 */
	DrugCategory getselectDrugCategoryBycategoryId(Integer categoryId);
	
	/**
	 * 根据id，进行修改数据
	 * @param categoryId
	 * @return
	 */
	void getupdateDrugCategoryBycategoryId(DrugCategory drugCategory) throws UpdateException;

	List<HashMap> shan();
}
