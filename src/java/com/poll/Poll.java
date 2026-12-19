/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.poll;

import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author User
 */
@XmlRootElement
public class Poll {
    
    private String question;
    private String answer1;
    private String answer2;
    private int votesA;
    private int votesB;
    
    public Poll()
    {   
      question = "Computer Science Degree in the AI Era: Still relevant?";
      answer1 = "100% Yes — We build & control the AI";
      answer2 = "Not sure — Juniors are in trouble";

      votesA=0;
      votesB=0;         
    }
    
     public Poll(String qauition,String answer1,String answer2)
    {   
      this.question= qauition;  
      this.answer1=answer1;
      this.answer2= answer2;
      votesA=0;
      votesB=0;        
    }

    public String getQuestion() {
        return question;
    }

    public String getAnswer1() {
        return answer1;
    }

    public String getAnswer2() {
        return answer2;
    }

    public int getVotesA() {
        return votesA;
    }

    public int getVotesB() {
        return votesB;
    }

    public void setQuestion(String question) {
        this.question = question;
    }

    public void setAnswer1(String answer1) {
        this.answer1 = answer1;
    }

    public void setAnswer2(String answer2) {
        this.answer2 = answer2;
    }

    public void setVotesA(int votesA) {
        this.votesA = votesA;
    }

    public void setVotesB(int votesB) {
        this.votesB = votesB;
    }
     
    public void voteForA(){
        this.votesA++;
    }
    
    public void voteForB(){
        this.votesB++;
    }
   
    
    
    
    
}
