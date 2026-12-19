package com.poll;

import javax.ws.rs.ApplicationPath;
import javax.ws.rs.core.Application;

@ApplicationPath("webresources")
public class ApplicationConfig extends Application {
    // מחלקה ריקה! התגית @ApplicationPath למעלה מגדירה את שער הכניסה לשרת
}