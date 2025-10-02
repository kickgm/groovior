package kr.or.ddit.jwt.web;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.Map;

import org.apache.commons.io.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.jwt.service.IBlogService;
import kr.or.ddit.vo.BlogFileVO;
import kr.or.ddit.vo.BlogMemberVO;
import kr.or.ddit.vo.BlogVO;
import kr.or.ddit.vo.CustomUser;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/api/blog")
public class BlogAPIController {

	@Autowired
	private IBlogService blogService;
	
	// 아이디 중복체크
	@PostMapping("/idCheck")
	public ResponseEntity<String> blogIdCheck(@RequestBody Map<String, String> param){
		log.info("idCheck() 실행...!");
		String memId = param.get("memId");
		ServiceResult result = blogService.idCheck(memId);
		return new ResponseEntity<String>(result.toString(), HttpStatus.OK);
	}
	
	// 회원가입
	@PostMapping("/signup")
	public ResponseEntity<String> blogRegisterProcess(BlogMemberVO memberVO){
		ResponseEntity<String> entity = null;
		
		ServiceResult result = blogService.signup(memberVO);
		if(result.equals(ServiceResult.OK)) {
			entity = new ResponseEntity<String>(result.toString(), HttpStatus.OK);
		}else {
			entity = new ResponseEntity<String>(HttpStatus.BAD_REQUEST);
		}
		
		return entity;
	}
	
	@PostMapping("/signin")
	public ResponseEntity<String> blogLoginCheckProcess(
			@RequestBody BlogMemberVO memberVO){
		ResponseEntity<String> entity = null;
		
		log.info("# blogLoginCheckProcess->id : " + memberVO.getMemId());
		log.info("# blogLoginCheckProcess->pw : " + memberVO.getMemPw());
		
		String token = blogService.signin(memberVO);
		if(token != null) {
			log.info("인증 성공, token : " + token);
			entity = new ResponseEntity<String>(token, HttpStatus.OK);
		}else {
			entity = new ResponseEntity<String>(HttpStatus.BAD_REQUEST);
		}
		
		return entity;
	}
	
	@PreAuthorize("hasAnyRole('ROLE_MEMBER', 'ROLE_ADMIN')")
	@PostMapping("/insert")
	public ResponseEntity<String> blogInsert(BlogVO blogVO){
		log.info("# insert 실행...!");
		
		ResponseEntity<String> entity = null;
		
		CustomUser users = (CustomUser) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
		BlogMemberVO memberVO = users.getMember();
		blogVO.setBlogWriter(memberVO.getMemId());
		
		ServiceResult result = blogService.insert(blogVO);
		if(result.equals(ServiceResult.OK)) {
			entity = new ResponseEntity<String>(result.toString(), HttpStatus.OK);
		}else {
			entity = new ResponseEntity<String>(HttpStatus.BAD_REQUEST);
		}
		return entity;
	}
	
	@PreAuthorize("hasAnyRole('ROLE_MEMBER', 'ROLE_ADMIN')")
	@GetMapping("/list")
	public ResponseEntity<PaginationInfoVO<BlogVO>> blogList(
			int page){
		PaginationInfoVO<BlogVO> pagingVO = new PaginationInfoVO<>(5,3);
		
		pagingVO.setCurrentPage(page);
		
		int totalRecord = blogService.selectBlogCount(pagingVO);
		pagingVO.setTotalRecord(totalRecord);
		
		List<BlogVO> dataList = blogService.selectBlogList(pagingVO);
		pagingVO.setDataList(dataList);
		
		return ResponseEntity.ok().body(pagingVO);
	}
	@PreAuthorize("hasAnyRole('ROLE_MEMBER', 'ROLE_ADMIN')")
	@GetMapping("/detail/{blogNo}")
	public ResponseEntity<BlogVO> blogDetail(@PathVariable int blogNo){
		return ResponseEntity.ok().body(blogService.detail(blogNo));
	}
	@GetMapping("/display")
	public ResponseEntity<byte[]> blogDisplay(int fileNo){
		InputStream in = null;
		ResponseEntity<byte[]> entity = null;
		
		BlogFileVO blogFileVO = blogService.getFileInfo(fileNo);
		
		HttpHeaders headers = new HttpHeaders();
		try {
			in = new FileInputStream(blogFileVO.getFileSavepath());
			headers.setContentType(MediaType.IMAGE_JPEG);
			
			entity = new ResponseEntity<byte[]>(IOUtils.toByteArray(in),headers, HttpStatus.CREATED);
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			entity = new ResponseEntity<byte[]>(HttpStatus.BAD_REQUEST);
		}finally {
			if(in != null) {
				try {
					in.close();
				} catch (IOException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			}
		}
		
		return entity;
	}
	
	
}



























