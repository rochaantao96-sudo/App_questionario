package com.example.questionario.ui.navigation

import androidx.compose.runtime.Composable
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.example.questionario.ui.screens.AdminDashboardScreen
import com.example.questionario.ui.screens.LoginScreen
import com.example.questionario.ui.screens.QuestionnaireRunnerScreen

@Composable
fun AppNavHost() {
    val nav = rememberNavController()
    NavHost(navController = nav, startDestination = "login") {
        composable("login") { LoginScreen(onAdmin = { nav.navigate("admin") }, onInterviewer = { nav.navigate("runner") }) }
        composable("admin") { AdminDashboardScreen() }
        composable("runner") { QuestionnaireRunnerScreen() }
    }
}
