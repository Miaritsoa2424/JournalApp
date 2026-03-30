package com.journal.journalapp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class WelcomeController {

    @GetMapping("/")
    public String welcome(Model model) {
        model.addAttribute("message", "Bienvenue dans JournalApp!");
        model.addAttribute("description", "Votre application de gestion de journal");
        return "welcome";
    }

    @GetMapping("/welcome")
    public String welcomePage(Model model) {
        model.addAttribute("message", "Bienvenue dans JournalApp!");
        model.addAttribute("description", "Votre application de gestion de journal");
        return "articles/test";
    }
}
