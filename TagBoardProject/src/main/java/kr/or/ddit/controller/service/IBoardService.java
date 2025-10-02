package kr.or.ddit.controller.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.vo.TagBoard;

public interface IBoardService {

	public void insert(TagBoard board);

	public List<TagBoard> list();

	public TagBoard read(int boNo);

	public void update(TagBoard board);

	public List<TagBoard> searchList(Map<String, String> searchMap);

	public void delete(int boNo);

}
