package kr.or.ddit.jwt.web;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.or.ddit.config.ParamMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/main")
public class MainController {

	@GetMapping("index.do")
	public String index() {
		return "main/index";
	}
	@GetMapping("attd.do")
	public String attd() {
		return "main/attendence";
	}
}
