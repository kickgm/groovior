package kr.or.ddit.service;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.mapper.ICommentMapper;
import kr.or.ddit.mapper.ILoginMapper;
import kr.or.ddit.mapper.INoticeMapper;
import kr.or.ddit.mapper.IProfileMapper;
import kr.or.ddit.vo.NoticeCommentVO;
import kr.or.ddit.vo.NoticeFileVO;
import kr.or.ddit.vo.NoticeMemberVO;
import kr.or.ddit.vo.NoticeVO;
import kr.or.ddit.vo.PagenationInfoVO;

/**
 *	<pre>
 *	PROJ : NoticeCRUDProject
 *	NAME : NoticeServiceImpl
 *	DESC : 공지사항 게시판 로그인 관련/게시판 관련 기능 클래스
 * 	</pre>
 * 
 * @author [대덕인재개발원/능력개발팀] jhj
 * @version 1.0, 2025.07.18
 */

@Service
public class NoticeServiceImpl implements INoticeService{

	@Autowired
	private INoticeMapper noticeMapper;
	
	@Autowired
	private ILoginMapper loginMapper;
	
	@Autowired
	private ICommentMapper commentMapper;

	@Autowired
	private IProfileMapper profileMapper;	
	
	
	@Value("${kr.or.ddit.upload.path}")
	private String uploadPath;
	
	/**
	 * 	<p>아이디 중복 확인</p>
	 * 
	 * 	@date 2025.07.18
	 * 	@author jhj(ddit)
	 *  @param memId 아이디
	 *  @return ServiceResult 일치 여부에 따른 상태 (EXIST, NOTEXIST)
	 */
	@Override
	public ServiceResult idCheck(String memId) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		NoticeMemberVO member = loginMapper.idCheck(memId);
		if(member != null) {
			result = ServiceResult.EXIST;
		}else {
			result = ServiceResult.NOTEXIST;
		}
		return result;
	}

	/**
	 * 	<p>회원가입</p>
	 * 
	 * 	@date 2025.07.18
	 * 	@author jhj(ddit)
	 *  @param memberVO 회원가입을 위한 회원정보
	 *  @return ServiceResult 회원가입 후 결과(OK,FAILED )
	 */
	@Override
	public ServiceResult signup(NoticeMemberVO memberVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		// 회원가입 시, 프로필 이미지로 파일을 업로드 하는데 이때 업로드 할 서버 경로를 설정한다.
		String path = uploadPath + "profile";
		File file = new File(path);
		if(!file.exists()) {
			file.mkdirs();
		}
		
		String profileImg = "";	// 회원정보에 추가될 프로필 이미지 경로
		try {
			// 넘겨받은 회원정보에서 파일 데이터 가져오기
			MultipartFile profileImgFile = memberVO.getImgFile();
			
			if(profileImgFile != null && !profileImgFile.getOriginalFilename().equals("")) {
				// UUID_원본파일명으로 파일명 생성
				String fileName = UUID.randomUUID().toString() + "_" + profileImgFile.getOriginalFilename();
				
				path += "/" + fileName;
				profileImgFile.transferTo(new File(path));// 해당 위치에 파일 복사
				// 파일 복사가 일어난 파일의 위치로 접근하기 위한 URI 설정
				profileImg = "/uploads/profile/" + fileName;
			}
			memberVO.setMemProfileimg(profileImg);
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
		int status = loginMapper.signup(memberVO);
		if(status > 0) {	// 회원가입 성공
			result = ServiceResult.OK;
		}else {		// 회원가입 실패
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	/**
	 * 	<p>로그인</p>
	 * 
	 * 	@date 2025.07.21
	 * 	@author jhj(ddit)
	 *  @param memberVO 회원 로그인 정보
	 *  @return member id,pw 해당하는 회원정보
	 */
	
	@Override
	public NoticeMemberVO loginCheck(NoticeMemberVO member) {
		// TODO Auto-generated method stub
		return loginMapper.loginCheck(member);
	}

	/**
	 * 	<p>공지사항 게시글 등록</p>
	 * 
	 * 	@date 2025.07.21
	 * 	@author jhj(ddit)
	 *  @param noticeVO 게시글 데이터
	 *  @return ServiceResult(OK : 등록 성공, Failed : 등록실패)
	 */	
	
	@Override
	public ServiceResult insertNotice(NoticeVO noticeVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		int status = noticeMapper.insertNotice(noticeVO);
		if(status > 0) {	// 등록 처리가 완료되었을 때
			// 공지사항 게시글 등록 시 업로드 한 파일 목록으로 업로드를 진행한다.
			List<NoticeFileVO> noticeFileList = noticeVO.getNoticeFileList();
			
			try {
				noticeFileUpload(noticeFileList, noticeVO.getBoNo());
			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	
	/**
	 * 	<p>공지사항 파일 업로드</p>
	 * 
	 * 	@date 2025.07.21
	 * 	@author jhj(ddit)
	 *  @param 파일 목록 
	 *  @throws IOException
	 */		
	
	private void noticeFileUpload(List<NoticeFileVO> noticeFileList, int boNo) throws IOException {
		// TODO Auto-generated method stub
		if(noticeFileList != null && noticeFileList.size() > 0) {	// 넘겨받은 파일 데이터가 존재할 때
			for(NoticeFileVO noticeFileVO :  noticeFileList) {
				// UUID_원본파일명, 파일명을 설정할 때 원본 파일명의 공백을 '_'로 변경한다.
				String savedName = UUID.randomUUID().toString() + "_" + noticeFileVO.getFileName().replaceAll(" ", "_");
				
				String saveLocate = uploadPath + "notice/" + boNo;
				File file = new File(saveLocate);
				if(!file.exists()) {
					file.mkdirs();
				}
				
				saveLocate += "/" + savedName;
				noticeFileVO.setBoNo(boNo);						// 게시글 번호 설정
				noticeFileVO.setFileSavepath(saveLocate);		//  파일 업로드 경로 설정
				noticeMapper.insertNoticeFile(noticeFileVO);	// 게시글 파일 데이터 추가
				
				File saveFile = new File(saveLocate);
				noticeFileVO.getItem().transferTo(saveFile);	// 파일 복사
			}
		}
	}

	/**
	 * 	<p>공지사항 게시판 총 게시글 수 가져오기</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param pagingVO
	 *  @return totalRecord 총 게시글 수
	 */
	@Override
	public int selectNoticeCount(PagenationInfoVO<NoticeVO> pagingVO) {
		// TODO Auto-generated method stub
		return noticeMapper.selectNoticeCount(pagingVO);
	}

	
	
	/**
	 * 	<p>공지사항 게시판 1페이지 목록 가져오기</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param pagingVO
	 *  @return List<NoticeVO> 1페이지 범위(startRow-endRow) 내 목록 게시글들
	 *  
	 */	
	@Override
	public List<NoticeVO> selectNoticeList(PagenationInfoVO<NoticeVO> pagingVO) {
		// TODO Auto-generated method stub
		return noticeMapper.selectNoticeList(pagingVO);
	}

	/**
	 * 	<p>공지사항 게시판 1페이지 목록 가져오기</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param boNo 게시글 번호
	 *  @return noticeVO 공지사항 게시글 번호에 해당하는 게시글 정보
	 *  
	 */	
	
	@Override
	public NoticeVO selectNotice(int boNo) {
		// TODO Auto-generated method stub
		noticeMapper.incrementHit(boNo);
		return noticeMapper.selectNotice(boNo);
	}

	/**
	 * 	<p>공지사항 파일 다운로드</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param fileNo 파일번호
	 *  @return NoticeFileVO 파일 번호에 해당하는 파일 정보
	 *  
	 */	
	
	@Override
	public NoticeFileVO noticeDownload(int fileNo) {
		// TODO Auto-generated method stub
		NoticeFileVO noticeFileVO = noticeMapper.noticeDownload(fileNo);
		if(noticeFileVO == null) {
			throw new RuntimeException();
		}
		
		noticeMapper.incrementNoticeDowncount(fileNo);	// 파일 다운로드 횟수 증가
		
		return noticeFileVO;
	}

	/**
	 * 	<p>공지사항 수정</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param NoticeVO 수정된 공지사항 게시글 정보
	 *  @return ServiceResult (OK : 성공, Failed : 실패)
	 *  
	 */		
	
	@Override
	public ServiceResult updateNotice(NoticeVO noticeVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		// 1. 수정된 일반데이터를 DB 수정
		// 2. 새롭게 추가된 파일들의 목록을 이용해서 파일 업로드
		// 3. 기존에 업로드 되어있던 파일들 중, 삭제하겠다고 넘겨준 파일 목록들을 DB 삭제, 폴더 내 파일 삭제
		int status = noticeMapper.updateNotice(noticeVO);
		if(status > 0) {	// 수정 성공
			// 게시글 정보에서 파일 목록 가져오기(수정 시, 새롭게 추가할 파일 목록)
			List<NoticeFileVO> noticeFileList = noticeVO.getNoticeFileList();
			try {
				// 공지사항 파일 업로드 실행
				noticeFileUpload(noticeFileList, noticeVO.getBoNo());
				// 기존에 등록되어 있는 파일 목록들 중, 수정하기 위해서 X버튼을 눌러 삭제 처리로 넘겨준 파일 목록(파일번호)들
				Integer[] delFileNo =  noticeVO.getDelFileNo();
				System.out.println("delFileNo" + delFileNo);
				if(delFileNo != null) {
					for(int i=0; i<delFileNo.length; i++) {
						// 삭제할 파일 번호 목록들 중, 파일 번호에 해당하는 공지사항 파일 정보를 가져온다.
						NoticeFileVO noticeFileVO = noticeMapper.selectNoticeFile(delFileNo[i]);
						// 파일 번호에 해당하는 파일 데이터를 삭제(DB 데이터 삭제)
						noticeMapper.deleteNoticeFile(delFileNo[i]);
						File file = new File(noticeFileVO.getFileSavepath());
						file.delete();	// 기존 파일이 업로드 되어있던 경로에 파일 삭제
					}
				}
			}catch (IOException e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			result = ServiceResult.OK;
		}else {			// 수정 실패
			result = ServiceResult.FAILED;
		}
		return result;
	}

	/**
	 * 	<p>공지사항 게시글 삭제</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param boNo 게시글 번호
	 *  @return ServiceResult (OK :삭제 성공, Failed :삭제 실패)
	 *  
	 */			
	
	@Override
	public ServiceResult deleteNotice(int boNo) {
		// TODO Auto-generated method stub
		// 1. 게시글 정보와 파일 정보를 삭제
		//	 - 게시글 파일 삭제
		//	 - 게시글 댓글 삭제
		//	 - 게시글 정보 삭제
		// 2. 파일데 대한 정보를 가져와서 파일의 경로를 이용한 파일 삭제
		ServiceResult result = null;
		
		// 공지사항 파일 데이터를 삭제하기 위한 준비
		// 게시글 번호에 해당하는 공지사항 게시글 정보 가져오기(파일 정보들을 가져온다)
		NoticeVO noticeVO = noticeMapper.selectNotice(boNo);
		noticeMapper.deleteNoticeFileByBoNo(boNo);	// 게시글 번호에 해당하는 파일 데이터 삭제
		noticeMapper.deleteNoticeComment(boNo);	//	게시글 번호에 해당하는 댓글 데이터 삭제
		// 공지사항 게시글 삭제
		int status = noticeMapper.deleteNotice(boNo);
		if(status > 0) {	// 삭제 성공
			List<NoticeFileVO> noticeFileList = noticeVO.getNoticeFileList();
			if(noticeFileList != null && noticeFileList.size() > 0) {
				String fileSavePath = noticeFileList.get(0).getFileSavepath();
				int pathIndex = fileSavePath.lastIndexOf("/");	// 파일명 제외 전 경로 index
				String path = fileSavePath.substring(0,pathIndex +1);
				
				// 폴더 및 파일 삭제
				deleteFolder(path);
			}
			result = ServiceResult.OK;	
		}else {			// 삭제 실패
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	/**
	 * 	<p>폴더 및 파일 삭제</p>
	 * 
	 * 	@date 2025.07.22
	 * 	@author jhj(ddit)
	 *  @param path 전체 경로
	 *  
	 */			
	
	private void deleteFolder(String path) {
		// TODO Auto-generated method stub
		// UUID_원본파일명 전 폴더경로를 folder 파일 객체로 잡는다.
		File folder = new File(path);
		
		try {
			
			if(folder.exists()) {
				// 폴더 안에 있는 파일들의 목록을 가져온다.
				File[] fileList = folder.listFiles();
				
				for(int i=0; i< fileList.length; i++) {
					if(fileList[i].isFile()) {	// 폴더안의 있는 파일이 파일일때
						fileList[i].delete();	// 폴더안에 파일을 차례대로 삭제
					}else {	// 파일이 아닌 폴더일 때
						// 폴더안의 있는 파일이 폴더일 때 재귀함수 호출(폴더안으로 들어갈라고 함)
						deleteFolder(fileList[i].getPath());
					}
				}
				folder.delete();	// 폴더 삭제
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
	}

	/* -----------------------------------Service 객체 내, 호출할 Method 목록들 end */
	
	@Override
	public ServiceResult noticeInsertComment(NoticeCommentVO noticeCommentVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		int status = commentMapper.noticeInsertComment(noticeCommentVO);
		if(status > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	@Override
	public List<NoticeCommentVO> selectNoticeCommentList(int boNo) {
		// TODO Auto-generated method stub
		return commentMapper.selectNoticeCommentList(boNo);
	}

	@Override
	public ServiceResult noticeInsertSubComment(NoticeCommentVO noticeCommentVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		int status = commentMapper.noticeInsertSubComment(noticeCommentVO);
		if(status > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	@Override
	public ServiceResult noticeUpdateComment(NoticeCommentVO noticeCommentVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		int status = commentMapper.noticeUpdateComment(noticeCommentVO);
		if(status > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	@Override
	public ServiceResult noticeDeleteComment(int cmtNo) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		int status = commentMapper.noticeDeleteComment(cmtNo);
		if(status > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	//------------------마이페이지------------------------------
	
	@Override
	public NoticeMemberVO selectMember(String memId) {
		// TODO Auto-generated method stub
		return profileMapper.selectMember(memId);
	}

	@Override
	public ServiceResult profileUpdate(NoticeMemberVO memberVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		// 프로필 이미지를 업로드하기 위한 서버 경로설정(D:/upload/profile)
		String path = uploadPath+"profile";
		File file = new File(path);
		if(!file.exists()) {
			file.mkdirs();
		}
		
		String profileImg = "";
		try {
			MultipartFile profileImgFile = memberVO.getImgFile();
			if(profileImgFile != null && profileImgFile.getOriginalFilename() != null && !profileImgFile.getOriginalFilename().equals("")) {
				String fileName = UUID.randomUUID().toString() + "_" + profileImgFile.getOriginalFilename();
				path += "/" + fileName;
				profileImgFile.transferTo(new File(path));//파일 복사
				profileImg = "/uploads/profile/" + fileName;
				
			}
			memberVO.setMemProfileimg(profileImg);
			
		} catch (IOException e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
		int status = profileMapper.profileUpdate(memberVO);
		if(status > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	@Override
	public String findId(NoticeMemberVO memberVO) {
		// TODO Auto-generated method stub
		return loginMapper.findId(memberVO);
	}

	@Override
	public String findPw(NoticeMemberVO memberVO) {
		// TODO Auto-generated method stub
		return loginMapper.findPw(memberVO);
	}

	
	
	
}
