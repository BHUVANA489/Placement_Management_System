
package com.placement.model;

import java.math.BigDecimal;

public class Candidate {

    private int candidateId;
    private String fullName;
    private String email;
    private String mobile;
    private String gender;
    private String qualification;
    private String collegeName;
    private int graduationYear;
    private String skills;
    private BigDecimal experience;
    private String placementStatus;
    private String companyName;
    private BigDecimal packageLpa;

    // Default Constructor
    public Candidate() {
    }

    // Parameterized Constructor
    public Candidate(int candidateId, String fullName, String email,
            String mobile, String gender, String qualification,
            String collegeName, int graduationYear, String skills,
            BigDecimal experience, String placementStatus,
            String companyName, BigDecimal packageLpa) {

        this.candidateId = candidateId;
        this.fullName = fullName;
        this.email = email;
        this.mobile = mobile;
        this.gender = gender;
        this.qualification = qualification;
        this.collegeName = collegeName;
        this.graduationYear = graduationYear;
        this.skills = skills;
        this.experience = experience;
        this.placementStatus = placementStatus;
        this.companyName = companyName;
        this.packageLpa = packageLpa;
    }

    // Getters and Setters

    public int getCandidateId() {
        return candidateId;
    }

    public void setCandidateId(int candidateId) {
        this.candidateId = candidateId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getQualification() {
        return qualification;
    }

    public void setQualification(String qualification) {
        this.qualification = qualification;
    }

    public String getCollegeName() {
        return collegeName;
    }

    public void setCollegeName(String collegeName) {
        this.collegeName = collegeName;
    }

    public int getGraduationYear() {
        return graduationYear;
    }

    public void setGraduationYear(int graduationYear) {
        this.graduationYear = graduationYear;
    }

    public String getSkills() {
        return skills;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public BigDecimal getExperience() {
        return experience;
    }

    public void setExperience(BigDecimal experience) {
        this.experience = experience;
    }

    public String getPlacementStatus() {
        return placementStatus;
    }

    public void setPlacementStatus(String placementStatus) {
        this.placementStatus = placementStatus;
    }

    public String getCompanyName() {
        return companyName;
    }

    public void setCompanyName(String companyName) {
        this.companyName = companyName;
    }

    public BigDecimal getPackageLpa() {
        return packageLpa;
    }

    public void setPackageLpa(BigDecimal packageLpa) {
        this.packageLpa = packageLpa;
    }
}