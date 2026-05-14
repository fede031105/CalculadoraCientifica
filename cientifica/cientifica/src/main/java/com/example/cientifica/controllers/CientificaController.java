package com.example.cientifica.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class CientificaController {

    @GetMapping("/") // Agrega la diagonal aquí
    public String cientifica() {
        return "cientifica";
    }
}