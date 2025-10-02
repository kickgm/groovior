package kr.or.ddit.vo;

import java.util.ArrayList;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import lombok.Data;

@Data
public class NoticeVO {

	private int boNo;
	private String boTitle;
	private String boContent;
	private String boWriter;
	private String boDate;
	private int boHit;
	
	private MultipartFile[] boFile;
	private List<NoticeFileVO> noticeFileList;
	// 게시글 입력 시, 추가된 파일들을 수정할 때 담아올 파일 번호 그룹
	private Integer[] delFileNo;
	// 하나의 게시글 정보에 담겨진 파일 갯수
	private int fileCount;	
	
	
	public void setBoFile(MultipartFile[] boFile) {
		this.boFile = boFile;
		
		if(boFile != null) {
			List<NoticeFileVO> noticeFileList = new ArrayList<>();
			for(MultipartFile item : boFile) {
				if(StringUtils.isBlank(item.getOriginalFilename())) {
					continue;
				}
				
				NoticeFileVO noticeFileVO = new NoticeFileVO(item);
				noticeFileList.add(noticeFileVO);
			}
			this.noticeFileList = noticeFileList;
		}
		
	}
}
