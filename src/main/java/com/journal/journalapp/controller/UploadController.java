package com.journal.journalapp.controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;


@RestController
@RequestMapping("/upload")
public class UploadController {

    private final String UPLOAD_DIR = "uploads/";

    @PostMapping("/image")
    public Map<String, String> uploadImage(@RequestParam("file") MultipartFile file) throws IOException {
        return saveFile(file);
    }

    @PostMapping("/file")
    public Map<String, String> uploadFile(@RequestParam("file") MultipartFile file) throws IOException {
        return saveFile(file);
    }

    private Map<String, String> saveFile(MultipartFile file) throws IOException {
        File dir = new File(UPLOAD_DIR);
        if (!dir.exists()) dir.mkdirs();

        String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
        Path path = Paths.get(UPLOAD_DIR + fileName);

        Files.write(path, file.getBytes());

        Map<String, String> response = new HashMap<>();
        response.put("location", "/" + UPLOAD_DIR + fileName);

        return response;
    }
}