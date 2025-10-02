package kr.or.ddit.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.NoticeFileVO;
import kr.or.ddit.vo.NoticeVO;
import kr.or.ddit.vo.PagenationInfoVO;

@Mapper
public interface INoticeMapper {

	public void insertNoticeFile(NoticeFileVO noticeFileVO);

	public int insertNotice(NoticeVO noticeVO);

	public int selectNoticeCount(PagenationInfoVO<NoticeVO> pagingVO);

	public List<NoticeVO> selectNoticeList(PagenationInfoVO<NoticeVO> pagingVO);

	public void incrementHit(int boNo);

	public NoticeVO selectNotice(int boNo);

	public NoticeFileVO noticeDownload(int fileNo);

	public void incrementNoticeDowncount(int fileNo);

	public int updateNotice(NoticeVO noticeVO);

	public NoticeFileVO selectNoticeFile(Integer integer);

	public void deleteNoticeFile(Integer integer);

	public void deleteNoticeFileByBoNo(int boNo);

	public int deleteNotice(int boNo);

	public void deleteNoticeComment(int boNo);

}
