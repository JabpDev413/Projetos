package com.jabpDev.app_spring_api.exceptions;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(RecursoNaoEncontradoException.class)
    public ResponseEntity<Object> handleRecursoNaoEncontrado(RecursoNaoEncontradoException ex){
        Map<String, Object> body = new LinkedHashMap<>();

        StackTraceElement[] stack = ex.getStackTrace();
        String fileName = stack.length > 0 ? stack[0].getFileName() : null;
        Integer lineNumber = stack.length > 0 ? stack[0].getLineNumber() : null;
        String methodName = stack.length > 2 ? stack[2].getMethodName() : null;

        body.put("timestamp", LocalDateTime.now());
        body.put("status", HttpStatus.NOT_FOUND.value());
        body.put("error","Recurso não encontrado");
        body.put("message",ex.getMessage());
        body.put("fileName", fileName);
        body.put("lineNumber", lineNumber);
        body.put("methodName", methodName);
        return new ResponseEntity<>(body,HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Object> handleException(Exception ex){
        Map<String, Object> body = new LinkedHashMap<>();

        StackTraceElement[] stack = ex.getStackTrace();
        String fileName = stack.length > 0 ? stack[0].getFileName() : null;
        Integer lineNumber = stack.length > 0 ? stack[0].getLineNumber() : null;
        String methodName = stack.length > 2 ? stack[2].getMethodName() : null;

        body.put("timestamp", LocalDateTime.now());
        body.put("status", HttpStatus.INTERNAL_SERVER_ERROR.value());
        body.put("error","Error interno do servidor");
        body.put("message",ex.getMessage());
        body.put("fileName", fileName);
        body.put("lineNumber", lineNumber);
        body.put("methodName", methodName);
        return new ResponseEntity<>(body,HttpStatus.INTERNAL_SERVER_ERROR);
    }

}