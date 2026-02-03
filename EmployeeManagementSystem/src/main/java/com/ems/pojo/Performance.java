package com.ems.pojo;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "performance")
public class Performance {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "performance_id")
    private Integer performanceId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "employee_id", nullable = false)
    private Employee employee;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "reviewer_id", nullable = false)
    private User reviewer;
    
    @Column(name = "review_period", nullable = false, length = 50)
    private String reviewPeriod;
    
    @Column(name = "overall_rating", precision = 3, scale = 2)
    private BigDecimal overallRating;
    
    @Column(name = "communication_rating", precision = 3, scale = 2)
    private BigDecimal communicationRating;
    
    @Column(name = "technical_rating", precision = 3, scale = 2)
    private BigDecimal technicalRating;
    
    @Column(name = "leadership_rating", precision = 3, scale = 2)
    private BigDecimal leadershipRating;
    
    @Column(name = "teamwork_rating", precision = 3, scale = 2)
    private BigDecimal teamworkRating;
    
    @Column(name = "reliability_rating", precision = 3, scale = 2)
    private BigDecimal reliabilityRating;
    
    @Column(name = "strengths", columnDefinition = "TEXT")
    private String strengths;
    
    @Column(name = "areas_for_improvement", columnDefinition = "TEXT")
    private String areasForImprovement;
    
    @Column(name = "overall_comments", columnDefinition = "TEXT")
    private String overallComments;
    
    @Column(name = "goals_next_period", columnDefinition = "TEXT")
    private String goalsNextPeriod;
    
    @Column(name = "training_recommendations", columnDefinition = "TEXT")
    private String trainingRecommendations;
    
    @Column(name = "promotion_recommendation", length = 5)
    private String promotionRecommendation;
    
    @Column(name = "recommendation_reason", columnDefinition = "TEXT")
    private String recommendationReason;
    
    @Column(name = "status", length = 20)
    private String status;
    
    @Temporal(TemporalType.DATE)
    @Column(name = "review_date")
    private Date reviewDate;
    
    @Temporal(TemporalType.DATE)
    @Column(name = "due_date")
    private Date dueDate;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", updatable = false)
    private Date createdAt;
    
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "updated_at")
    private Date updatedAt;
    
    public Performance() {
    }
    
    // Getters and Setters
    public Integer getPerformanceId() {
        return performanceId;
    }
    
    public void setPerformanceId(Integer performanceId) {
        this.performanceId = performanceId;
    }
    
    public Employee getEmployee() {
        return employee;
    }
    
    public void setEmployee(Employee employee) {
        this.employee = employee;
    }
    
    public User getReviewer() {
        return reviewer;
    }
    
    public void setReviewer(User reviewer) {
        this.reviewer = reviewer;
    }
    
    public String getReviewPeriod() {
        return reviewPeriod;
    }
    
    public void setReviewPeriod(String reviewPeriod) {
        this.reviewPeriod = reviewPeriod;
    }
    
    public BigDecimal getOverallRating() {
        return overallRating;
    }
    
    public void setOverallRating(BigDecimal overallRating) {
        this.overallRating = overallRating;
    }
    
    public BigDecimal getCommunicationRating() {
        return communicationRating;
    }
    
    public void setCommunicationRating(BigDecimal communicationRating) {
        this.communicationRating = communicationRating;
    }
    
    public BigDecimal getTechnicalRating() {
        return technicalRating;
    }
    
    public void setTechnicalRating(BigDecimal technicalRating) {
        this.technicalRating = technicalRating;
    }
    
    public BigDecimal getLeadershipRating() {
        return leadershipRating;
    }
    
    public void setLeadershipRating(BigDecimal leadershipRating) {
        this.leadershipRating = leadershipRating;
    }
    
    public BigDecimal getTeamworkRating() {
        return teamworkRating;
    }
    
    public void setTeamworkRating(BigDecimal teamworkRating) {
        this.teamworkRating = teamworkRating;
    }
    
    public BigDecimal getReliabilityRating() {
        return reliabilityRating;
    }
    
    public void setReliabilityRating(BigDecimal reliabilityRating) {
        this.reliabilityRating = reliabilityRating;
    }
    
    public String getStrengths() {
        return strengths;
    }
    
    public void setStrengths(String strengths) {
        this.strengths = strengths;
    }
    
    public String getAreasForImprovement() {
        return areasForImprovement;
    }
    
    public void setAreasForImprovement(String areasForImprovement) {
        this.areasForImprovement = areasForImprovement;
    }
    
    public String getOverallComments() {
        return overallComments;
    }
    
    public void setOverallComments(String overallComments) {
        this.overallComments = overallComments;
    }
    
    public String getGoalsNextPeriod() {
        return goalsNextPeriod;
    }
    
    public void setGoalsNextPeriod(String goalsNextPeriod) {
        this.goalsNextPeriod = goalsNextPeriod;
    }
    
    public String getTrainingRecommendations() {
        return trainingRecommendations;
    }
    
    public void setTrainingRecommendations(String trainingRecommendations) {
        this.trainingRecommendations = trainingRecommendations;
    }
    
    public String getPromotionRecommendation() {
        return promotionRecommendation;
    }
    
    public void setPromotionRecommendation(String promotionRecommendation) {
        this.promotionRecommendation = promotionRecommendation;
    }
    
    public String getRecommendationReason() {
        return recommendationReason;
    }
    
    public void setRecommendationReason(String recommendationReason) {
        this.recommendationReason = recommendationReason;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Date getReviewDate() {
        return reviewDate;
    }
    
    public void setReviewDate(Date reviewDate) {
        this.reviewDate = reviewDate;
    }
    
    public Date getDueDate() {
        return dueDate;
    }
    
    public void setDueDate(Date dueDate) {
        this.dueDate = dueDate;
    }
    
    public Date getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }
    
    public Date getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    @PrePersist
    protected void onCreate() {
        createdAt = new Date();
        updatedAt = new Date();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = new Date();
    }
}
