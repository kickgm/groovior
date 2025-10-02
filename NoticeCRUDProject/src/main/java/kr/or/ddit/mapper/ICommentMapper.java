package kr.or.ddit.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.NoticeCommentVO;

@Mapper
public interface ICommentMapper {

	public int noticeInsertComment(NoticeCommentVO noticeCommentVO);

	public List<NoticeCommentVO> selectNoticeCommentList(int boNo);

	public int noticeInsertSubComment(NoticeCommentVO noticeCommentVO);

	public int noticeUpdateComment(NoticeCommentVO noticeCommentVO);

	public int noticeDeleteComment(int cmtNo);

}
