package kr.or.ddit.controller.chapt09.item01.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.controller.chapt09.item01.mapper.IItemMapper;
import kr.or.ddit.vo.Item;

@Service
public class ItemServiceImpl implements IItemService{

	@Autowired
	private IItemMapper mapper;
	
	@Override
	public void register(Item item) {
		// TODO Auto-generated method stub
		mapper.create(item);
	}

	@Override
	public List<Item> list() {
		// TODO Auto-generated method stub
		return mapper.list();
	}

	@Override
	public Item read(int itemId) {
		// TODO Auto-generated method stub
		return mapper.read(itemId);
	}

	@Override
	public String getPicture(int itemId) {
		// TODO Auto-generated method stub
		return mapper.getPicture(itemId);
	}

	@Override
	public void modify(Item item) {
		// TODO Auto-generated method stub
		mapper.modify(item);
	}

	@Override
	public void remove(int itemId) {
		// TODO Auto-generated method stub
		mapper.remove(itemId);
	}

}
