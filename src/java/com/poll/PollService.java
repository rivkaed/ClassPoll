/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.poll;


import java.io.StringWriter;
import javax.ws.rs.GET;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.xml.bind.JAXB;




@Path("poll")
public class PollService {
    
    private static final Poll currentPoll = new Poll();
    
    @GET
    @Produces("application/xml")
    public String getPollStatus() {
        // 4. אריזת האובייקט לטקסט XML:
        return pollToXml();
    }
    
    @GET
    @Path("vote/{choice}")
    @Produces("application/xml")
    public String vote(@PathParam("choice") String choice) {
        if (choice.equalsIgnoreCase("A")) {
            currentPoll.voteForA();}
        else if (choice.equalsIgnoreCase("B")) {
                   currentPoll.voteForB();
        }
        return pollToXml();   
    }
    
    
    private String pollToXml() {
        StringWriter writer = new StringWriter();
        JAXB.marshal(currentPoll, writer);
        return writer.toString();
    }
    
}
    

