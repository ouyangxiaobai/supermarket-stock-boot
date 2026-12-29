package cn.tedu.drug.service;

import java.util.Map;

import cn.tedu.drug.entity.LogOperation;
import cn.tedu.drug.entity.domain.PaginationVO;

public interface ILogOperationService {
	
	/**
	 * 根据条件查询商品类别所有数据
	 */
	PaginationVO<LogOperation> getSelectLogOperation(Map<String,Object> map);
}
