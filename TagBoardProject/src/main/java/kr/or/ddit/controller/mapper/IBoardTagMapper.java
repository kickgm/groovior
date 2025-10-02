package kr.or.ddit.controller.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.Tag;
import kr.or.ddit.vo.TagBoard;

@Mapper
public interface IBoardTagMapper {

	public void insertBoard(TagBoard board);

	public void insertTag(Tag tag);

	public List<TagBoard> list();

	public TagBoard read(int boNo);

	public List<Tag> tagread(int boNo);

	public void updateHit(int boNo);

	public void updateBoard(TagBoard board);

	public void deleteTag(int boNo);

	public List<TagBoard> searchList(Map<String, String> searchMap);

	public void deleteBoard(int boNo);

}
