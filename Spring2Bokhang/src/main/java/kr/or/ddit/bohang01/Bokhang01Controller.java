package kr.or.ddit.bohang01;

import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.vo.ProdVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/bokhang01")
public class Bokhang01Controller {

	@GetMapping("/register")
	public String bokhang01Form() {
		return "bokhang01/form";
	}
	
	@PostMapping("/register")
	public String bokhang01register(
				String prodName,
				String prodBrand,
				String prodType,
				String prodSize,
				String prodDescript
			) {
		log.info("상품명 : " + prodName);
		log.info("상품브랜드 : " + prodBrand);
		log.info("상품타입 : " + prodType);
		log.info("상품크기 : " + prodSize);
		log.info("상품설명 : " + prodDescript);
		
		return "bokhang01/result";
	}
	
	@PostMapping("/register2")
	public String bokhang01register2(ProdVO prodVO) {
		log.info("상품명 : " + prodVO.getProdName());
		log.info("상품브랜드 : " + prodVO.getProdBrand());
		log.info("상품이미지 : " + prodVO.getProdImage().getOriginalFilename());
		log.info("상품타입 : " + prodVO.getProdType());
		log.info("상품크기 : " + prodVO.getProdSize());
		log.info("상품설명 : " + prodVO.getProdDescript());
		return "bokhang01/result";
	}
	
	@ResponseBody	// ResponseEntity가있으면 굳이 필요없음
	@PostMapping("/ajax/register")
	public ResponseEntity<String> bokhang01AjaxRegister(
			@RequestBody ProdVO prodVO
			){
		log.info("상품명 : " + prodVO.getProdName());
		log.info("상품브랜드 : " + prodVO.getProdBrand());
		log.info("상품타입 : " + prodVO.getProdType());
		log.info("상품크기 : " + prodVO.getProdSize());
		log.info("상품설명 : " + prodVO.getProdDescript());
		
		//return new ResponseEntity<String>("OK",HttpStatus.OK);
		//return ResponseEntity.ok("OK");
		return ResponseEntity.status(HttpStatusCode.valueOf(200)).body("OK");
	}

	@ResponseBody	// ResponseEntity가있으면 굳이 필요없음
	@PostMapping("/ajax/register2")
	public ResponseEntity<String> bokhang02AjaxRegister( ProdVO prodVO
			){
		log.info("상품명 : " + prodVO.getProdName());
		log.info("상품브랜드 : " + prodVO.getProdBrand());
		log.info("상품이미지 : " + prodVO.getProdImage().getOriginalFilename());
		log.info("상품타입 : " + prodVO.getProdType());
		log.info("상품크기 : " + prodVO.getProdSize());
		log.info("상품설명 : " + prodVO.getProdDescript());
		
		//return new ResponseEntity<String>("OK",HttpStatus.OK);
		//return ResponseEntity.ok("OK");
		return ResponseEntity.status(HttpStatusCode.valueOf(200)).body("OK");
	}
	
}
