package com.example.questionario.data.local

import androidx.room.Database
import androidx.room.RoomDatabase
import com.example.questionario.data.model.QuestionEntity
import com.example.questionario.data.model.QuestionnaireEntity
import com.example.questionario.data.model.ResponseEntity
import com.example.questionario.data.model.UserEntity

@Database(
    entities = [UserEntity::class, QuestionnaireEntity::class, QuestionEntity::class, ResponseEntity::class],
    version = 1,
    exportSchema = false
)
abstract class AppDatabase : RoomDatabase()
