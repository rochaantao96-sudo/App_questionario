package com.example.questionario.ui.screens

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun LoginScreen(onAdmin: () -> Unit, onInterviewer: () -> Unit) {
    val login = remember { mutableStateOf("") }
    val senha = remember { mutableStateOf("") }
    Column(modifier = Modifier.fillMaxSize().padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Text("Login do Entrevistador")
        OutlinedTextField(value = login.value, onValueChange = { login.value = it }, label = { Text("Login") }, modifier = Modifier.fillMaxWidth())
        OutlinedTextField(value = senha.value, onValueChange = { senha.value = it }, label = { Text("Senha") }, modifier = Modifier.fillMaxWidth())
        Button(onClick = onInterviewer) { Text("Entrar como entrevistador") }
        Button(onClick = onAdmin) { Text("Entrar como administrador") }
    }
}

@Composable
fun AdminDashboardScreen() {
    Column(modifier = Modifier.fillMaxSize().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text("Painel do Administrador")
        Text("• Criar/editar questionários")
        Text("• Gerenciar entrevistadores")
        Text("• Liberar questionário por entrevistador")
        Text("• Exportar CSV/Excel")
    }
}

@Composable
fun QuestionnaireRunnerScreen() {
    Column(modifier = Modifier.fillMaxSize().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text("Coleta de Campo")
        Text("Pergunta atual")
        OutlinedTextField(value = "", onValueChange = {}, label = { Text("Resposta") }, modifier = Modifier.fillMaxWidth())
        Button(onClick = {}) { Text("Gravar áudio") }
        Button(onClick = {}) { Text("Capturar GPS") }
        Button(onClick = {}) { Text("Tirar foto") }
        Button(onClick = {}) { Text("Próxima pergunta") }
    }
}
