package com.jabpDev.app_spring_api.controller;

import com.jabpDev.app_spring_api.service.HelloService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/hello")
@AllArgsConstructor
public class HelloController {

    private HelloService helloService;

    @GetMapping
    public String hello(){
        return helloService.hello("Jorge");
    }

}
