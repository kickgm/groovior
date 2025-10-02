package kr.or.ddit.mapper;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.NoticeMemberVO;

@Mapper
public interface IProfileMapper {

	public NoticeMemberVO selectMember(String memId);

	public int profileUpdate(NoticeMemberVO memberVO);

}
