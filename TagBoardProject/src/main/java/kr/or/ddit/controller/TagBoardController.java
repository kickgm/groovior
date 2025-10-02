package kr.or.ddit.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.or.ddit.controller.service.IBoardService;
import kr.or.ddit.vo.Tag;
import kr.or.ddit.vo.TagBoard;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/board")
public class TagBoardController {

	@Autowired
	private IBoardService service;
	
	@GetMapping("/list")
	public String boardList(String searchType,String searchWord,Model model) {
		List<TagBoard> boardList = null;
		Map<String, String> searchMap = new HashMap<>();
		if(searchWord != null && searchWord != "") {
			searchMap.put("searchWord", searchWord);
			searchMap.put("searchType", searchType);
			
			boardList  = service.searchList(searchMap);
		}else {			
			boardList = service.list();
		}
		model.addAttribute("boardList", boardList);
		return "board/list";
	}
	
	
	@GetMapping("/register")
	public String boardRegisterForm() {
		return "board/register";
	}
	
	@PostMapping("/register")
	public String boardRegister(TagBoard board 
			,Model model) {
		board.setBoWriter("관리자");
		log.info("boardRegister() 실행...! ");
		log.info("board : " + board.getTag());
		service.insert(board);
		model.addAttribute("msg", "등록이 완료됐습니다.");
		return "board/success";
	}
	
	@GetMapping("/read")
	public String boardRead(int boNo,Model model) {
		TagBoard tBoard = service.read(boNo);
		
		model.addAttribute("tboard", tBoard);
		
		return "board/read";
	}
	
	@GetMapping("/modify")
	public String boardModifyForm(int boNo,Model model) {
		TagBoard tBoard = service.read(boNo);
		model.addAttribute("flag", "u");
		model.addAttribute("tboard", tBoard);
		return "board/register";
	}

	@PostMapping("/modify")
	public String boardModify(TagBoard board 
			,Model model) {
		board.setBoWriter("사용자");
		log.info("boardModify() 실행...! ");
		service.update(board);
		model.addAttribute("msg", "수정이 완료됐습니다.");
		return "board/success";
	}

	@PostMapping("/delete")
	public String boardDelete(int boNo
			,Model model) {

		service.delete(boNo);
		model.addAttribute("msg", "삭제완료됐습니다.");
		return "board/success";
	}
	
	
}
