package kr.or.ddit.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.NoticeCommentVO;
import kr.or.ddit.vo.NoticeFileVO;
import kr.or.ddit.vo.NoticeMemberVO;
import kr.or.ddit.vo.NoticeVO;
import kr.or.ddit.vo.PagenationInfoVO;

public interface INoticeService {

	public ServiceResult idCheck(String memId);

	public ServiceResult signup(NoticeMemberVO memberVO);

	public NoticeMemberVO loginCheck(NoticeMemberVO member);

	public ServiceResult insertNotice(NoticeVO noticeVO);

	public int selectNoticeCount(PagenationInfoVO<NoticeVO> pagingVO);

	public List<NoticeVO> selectNoticeList(PagenationInfoVO<NoticeVO> pagingVO);

	public NoticeVO selectNotice(int boNo);

	public NoticeFileVO noticeDownload(int fileNo);

	public ServiceResult updateNotice(NoticeVO noticeVO);

	public ServiceResult deleteNotice(int boNo);

	// 댓글
	public ServiceResult noticeInsertComment(NoticeCommentVO noticeCommentVO);

	public List<NoticeCommentVO> selectNoticeCommentList(int boNo);

	public ServiceResult noticeInsertSubComment(NoticeCommentVO noticeCommentVO);

	public ServiceResult noticeUpdateComment(NoticeCommentVO noticeCommentVO);

	public ServiceResult noticeDeleteComment(int cmtNo);

	
	// 마이페이지
	public NoticeMemberVO selectMember(String memId);

	public ServiceResult profileUpdate(NoticeMemberVO memberVO);

	public String findId(NoticeMemberVO memberVO);

	public String findPw(NoticeMemberVO memberVO);

}
