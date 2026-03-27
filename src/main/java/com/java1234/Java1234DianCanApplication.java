package com.java1234;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import java.io.IOException;

@SpringBootApplication
@MapperScan("com.java1234.mapper")
public class Java1234DianCanApplication implements CommandLineRunner {

    public static void main(String[] args) {
        SpringApplication.run(Java1234DianCanApplication.class, args);
    }

    @Override
    public void run(String... args) throws Exception {

        String back = "http://localhost:80/";
        try {
            Runtime.getRuntime().exec(
                    "cmd   /c   start  "+back);
        } catch (IOException e) {

            e.printStackTrace();
        }

    }

}
