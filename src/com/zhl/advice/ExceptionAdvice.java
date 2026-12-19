package com.zhl.advice;

import javax.servlet.http.HttpServletRequest;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

/**
 * 异常处理
 *
 */
@ControllerAdvice
public class ExceptionAdvice {

	@ExceptionHandler({Exception.class})
	//@ResponseBody
	public String handException(HttpServletRequest request, Exception exception) throws Exception {
		
		exception.printStackTrace();
		
		return exception.getMessage();

	}
}
