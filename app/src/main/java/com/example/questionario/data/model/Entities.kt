package com.example.questionario.data.model

import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey

@Entity(tableName = "users")
data class UserEntity(
    @PrimaryKey val id: String,
    val name: String,
    val login: String,
    val passwordHash: String,
    val role: String,
    val isActive: Boolean = true
)

@Entity(tableName = "questionnaires")
data class QuestionnaireEntity(
    @PrimaryKey val id: String,
    val title: String,
    val description: String,
    val isPublished: Boolean,
    val updatedAt: Long
)

@Entity(
    tableName = "questions",
    foreignKeys = [ForeignKey(entity = QuestionnaireEntity::class, parentColumns = ["id"], childColumns = ["questionnaireId"], onDelete = ForeignKey.CASCADE)],
    indices = [Index("questionnaireId")]
)
data class QuestionEntity(
    @PrimaryKey val id: String,
    val questionnaireId: String,
    val label: String,
    val type: String,
    val required: Boolean,
    val order: Int
)

@Entity(tableName = "responses")
data class ResponseEntity(
    @PrimaryKey val id: String,
    val questionnaireId: String,
    val interviewerId: String,
    val startedAt: Long,
    val submittedAt: Long?,
    val latitude: Double?,
    val longitude: Double?,
    val accuracyMeters: Float?,
    val synced: Boolean = false
)
