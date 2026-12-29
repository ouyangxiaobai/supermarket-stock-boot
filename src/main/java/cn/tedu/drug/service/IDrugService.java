package cn.tedu.drug.service;

import java.util.List;
import java.util.Map;

import cn.tedu.drug.entity.Drug;
import cn.tedu.drug.entity.DrugANDDrugCategory;
import cn.tedu.drug.entity.domain.PaginationVO;
import cn.tedu.drug.service.exception.BarCodeDuplicateException;
import cn.tedu.drug.service.exception.InsertException;
/**
 * 商品，业务层，接口
 * @author PHP
 *
 */
public interface IDrugService {
	/**
	 * 添加商品类别
	 * @param drug
	 * @param username
	 * @throws BarCodeDuplicateException
	 * @throws InsertException
	 */
	void addDrug(Drug drug,String username) throws BarCodeDuplicateException,InsertException;
	
	/**
	 * 查询商品数据（关联查询）商品类别表
	 * @return
	 */
	PaginationVO<DrugANDDrugCategory> getselectDrug(Map<String,Object> map);
	
	/**
	 * 根据uid查询商品全部数据
	 * @param uid
	 * @return
	 */
	Drug getfindId(Integer id);
	
	/**
	 * 修改商品数据
	 * @param drug
	 * @return
	 */
	void getupdateIdDrug(Drug drug,String username);
	
	/**
	 * 删除商品
	 * @param id
	 * @return 
	 */
	void getdeleteIdDrug(String[] ids,String username);
	
	/**
	 * 查询商品数量
	 * @return
	 */
	Long getselectIdCount();
	
	/**
	 * 查询商品所有数据
	 * @return
	 */
	List<DrugANDDrugCategory> findselectIsdelete(Map<String,Object> map);
}
