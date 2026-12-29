package cn.tedu.drug.service.impl;

import java.util.Date;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import cn.tedu.drug.dao.DrugDao;
import cn.tedu.drug.entity.Drug;
import cn.tedu.drug.entity.DrugANDDrugCategory;
import cn.tedu.drug.entity.domain.PaginationVO;
import cn.tedu.drug.service.IDrugService;
import cn.tedu.drug.service.ILogOperationService;
import cn.tedu.drug.service.exception.BarCodeDuplicateException;
import cn.tedu.drug.service.exception.DeleteException;
import cn.tedu.drug.service.exception.ForeignKeyReferenceException;
import cn.tedu.drug.service.exception.InsertException;
import cn.tedu.drug.service.exception.UpdateException;
/**
 * 商品，业务层，实现类
 * @author PHP
 *
 */
@Service
public class DrugServiceImpl implements IDrugService{
	@Autowired private DrugDao drugdao;
	
	ILogOperationService logOPerationServiceImpl = new LogOperationServiceImpl();
	
	/**
	 * 添加商品类别
	 * @param drug
	 * @param username
	 * @throws BarCodeDuplicateException
	 * @throws InsertException
	 */
	@Override
	public void addDrug(Drug drug,String username) throws BarCodeDuplicateException, InsertException {
		String barCode = drug.getBarCode();
		Drug resultBarCode = findByBarCode(barCode);
		if( resultBarCode != null ) {
			throw new BarCodeDuplicateException("你添加的商品,条形码（"+barCode+"）已经被使用");
		}
		//判断商品信息是否存在
		
		//设置is_delete
		drug.setIsDelete(0);
		//设置四项日志
		if( drug != null ) {	//杜绝Null字符串一场
			Date time = new Date();
			drug.setCreatedUser(username);
			drug.setCreatedTime(time);
			drug.setModifiedUser(username);
			drug.setModifiedTime(time);
		}
		insertDrug(drug);
	}
	
	/**
	 * 查询商品数据（关联查询）商品类别表
	 * @return
	 */
	public PaginationVO<DrugANDDrugCategory> getselectDrug(Map<String,Object> map){
		List<DrugANDDrugCategory> list = selectDrug(map);
		long count = selectCountDrug(map);
		PaginationVO<DrugANDDrugCategory> VO = new PaginationVO<DrugANDDrugCategory>();
		//把List和long封装成VO
		VO.setCount(count);
		VO.setDataList(list);
		return VO;
	};
	
	/**
	 * 根据uid查询商品全部数据
	 * @param uid
	 * @return
	 */
	public Drug getfindId(Integer id){
		return findId(id);
	};
	
	/**
	 * 修改商品数据
	 * @param drug
	 * @return
	 */
	public void getupdateIdDrug(Drug drug,String username){
		//设置四项日志
		if( drug != null ) {	//杜绝Null字符串一场
			Date time = new Date();
			drug.setModifiedUser(username);
			drug.setModifiedTime(time);
		}
		updateIdDrug(drug);
	};
	
	/**
	 * 根据id删除商品
	 * @param id
	 * @return 
	 */
	public void getdeleteIdDrug(String[] ids,String username)
		throws ForeignKeyReferenceException,DeleteException{
			//判断是否可以删除数据
			String str = "";
			String normalId = "";
			for (String string : ids) {
				Integer count = deleteDrugId( Integer.parseInt(string) );
				if( count != 0 ){
					Drug drug = findId(Integer.parseInt(string));
					str += drug.getDrugName()+",";
				}else{
					normalId+=string+",";
				}
			}	
			if( str.trim().length() != 0 ){
				throw new ForeignKeyReferenceException("（"+str+"）商品,有数据引用，不能删除");
			}
			String[] stringUid = normalId.split(",");
			for(String id:stringUid){
				//设置is_delete
				Integer isDelete = 1;
				String modifiedUser = username;
				Date modifiedTime = new Date();
				deleteIdDrug(Integer.parseInt(id),isDelete,modifiedUser,modifiedTime);
			}
	};
	
	/**
	 * 查询商品数量
	 * @return
	 */
	public Long getselectIdCount(){
		return selectIdCount();
	};
	
	/**
	 * 查询数据导出
	 * @return
	 */
	public List<DrugANDDrugCategory> findselectIsdelete(Map<String,Object> map){
		return selectIsdelete(map);
	};
	
	
	
	/***************************************************************************************************************/
	
	/**
	 * 查询数据导出
	 * @return
	 */
	private List<DrugANDDrugCategory> selectIsdelete(Map<String,Object> map){
		return drugdao.findselectIsdelete(map);
	};
	
	/**
	 * 查询商品数量
	 * @return
	 */
	private Long selectIdCount(){
		return drugdao.selectIdCount();
	};
	
	/**
	 * 修改商品数据
	 * @param drug
	 * @return
	 */
	private void updateIdDrug(Drug drug){
		Integer count = drugdao.updateIdDrug(drug);
		if( count != 1 ) {
			throw new UpdateException("修改数据时出现未知错误！");
		}
	};
	
	/**
	 * 根据uid查询商品全部数据
	 * @param uid
	 * @return
	 */
	private Drug findId(Integer id){
		return drugdao.findId(id);
	};
	
	/**
	 * 查询商品所有数据
	 * @return
	 */
	private List<DrugANDDrugCategory> selectDrug(Map<String,Object> map){
		return drugdao.selectDrug(map);
	};
	
	/**
	 * 查询商品数量
	 * @param map
	 * @return
	 */
	private long selectCountDrug(Map<String,Object> map){
		Long count = drugdao.selectCountDrug(map);
		return count;
	};
	
	/**
	 * 根据条形码查询数据
	 * @param barCode
	 * @return
	 */
	private Drug findByBarCode(String barCode) {
		return drugdao.findByBarCode(barCode);
	};
	
	/**
	 * 判断该条数据是否被引用
	 * @param uid
	 * @return
	 */
	private Integer deleteDrugId(Integer uid){
		return drugdao.deleteDrugId(uid);
	};
	
	/**
	 * 添加商品
	 * @param drug
	 * @return
	 */
	private void insertDrug(Drug drug) {
		Integer count = drugdao.insertDrug(drug);
		if( count < 1 ) {
			throw new InsertException("插入数据时出现未知错误！");
		}
	};
	
	/**
	 * 删除商品
	 * @param id
	 * @return
	 */
	private void deleteIdDrug(Integer id,Integer isDelete, String modifiedUser,Date modifiedTime){
		Integer count = drugdao.deleteIdDrug(id,isDelete,modifiedUser,modifiedTime);
		if( count < 1 ) {
			throw new DeleteException("删除数据时出现未知错误！");
		}
	};
	
	
	
	
	
	
}
