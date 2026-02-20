package com.jabpDev.app_spring_api.service;

import org.springframework.stereotype.Service;

@Service
public class HelloService {

    public String hello(String name){
        return "Hello "+ name;
    }
}
