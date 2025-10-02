package kr.or.ddit.controller.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.controller.mapper.IBoardTagMapper;
import kr.or.ddit.vo.Tag;
import kr.or.ddit.vo.TagBoard;

@Service
public class BoardServiceImpl implements IBoardService{

	@Autowired
	private IBoardTagMapper mapper;
	
	@Override
	public void insert(TagBoard board) {
		// TODO Auto-generated method stub
		mapper.insertBoard(board);
		
		Tag tag = new Tag();  
		tag.setBoNo(board.getBoNo());
		String[] tagList = board.getTag().split(" ");
		for(int i=0; i<tagList.length; i++) {
			if(tagList[i] != null && tagList[i] != "") {
			tag.setTag(tagList[i]);
			mapper.insertTag(tag);
			}
		}
	}

	@Override
	public List<TagBoard> list() {
		// TODO Auto-generated method stub
		return mapper.list();
	}

	@Override
	public TagBoard read(int boNo) {
		// TODO Auto-generated method stub
		mapper.updateHit(boNo);
		List<Tag> tagNames = mapper.tagread(boNo);
		String tagname = "";
		for(int i=0; i <tagNames.size(); i++) {
			if(i == tagNames.size()) {
				tagname += tagNames.get(i).getTag();
			}else {				
				tagname += tagNames.get(i).getTag()+" ";
			}
		}
		
		TagBoard tagboard = new TagBoard();
		tagboard = mapper.read(boNo);
		tagboard.setTag(tagname);
		return tagboard;
	}

	@Override
	public void update(TagBoard board) {
		// TODO Auto-generated method stub
		mapper.updateBoard(board);
		mapper.deleteTag(board.getBoNo());
		Tag tag = new Tag();  
		tag.setBoNo(board.getBoNo());
		String[] tagList = board.getTag().split(" ");
		for(int i=0; i<tagList.length; i++) {
			if(tagList[i] != null && tagList[i] != "") {
			tag.setTag(tagList[i]);
			mapper.insertTag(tag);
			}
		}
	}

	@Override
	public List<TagBoard> searchList(Map<String, String> searchMap) {
		// TODO Auto-generated method stub
		
		return mapper.searchList(searchMap);
	}

	@Override
	public void delete(int boNo) {
		// TODO Auto-generated method stub
		mapper.deleteTag(boNo);
		mapper.deleteBoard(boNo);
	}



}
