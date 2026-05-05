package com.example.assistant.navigation

import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.Notes
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.TaskAlt
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.navigation.NavDestination.Companion.hierarchy
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import com.example.assistant.ui.screens.HomeScreen
import com.example.assistant.ui.screens.NotesScreen
import com.example.assistant.ui.screens.SettingsScreen
import com.example.assistant.ui.screens.TasksScreen

private sealed class Destination(val route: String, val label: String, val icon: ImageVector) {
    data object Home : Destination("home", "首页", Icons.Filled.Home)
    data object Tasks : Destination("tasks", "任务", Icons.Filled.TaskAlt)
    data object Notes : Destination("notes", "笔记", Icons.AutoMirrored.Filled.Notes)
    data object Settings : Destination("settings", "设置", Icons.Filled.Settings)
}

private val destinations = listOf(
    Destination.Home,
    Destination.Tasks,
    Destination.Notes,
    Destination.Settings
)

@Composable
fun PersonalAssistantNavGraph() {
    val navController = rememberNavController()
    val backStackEntry by navController.currentBackStackEntryAsState()
    val currentRoute = backStackEntry?.destination?.route

    Scaffold(
        bottomBar = {
            NavigationBar {
                destinations.forEach { destination ->
                    val selected = backStackEntry?.destination?.hierarchy?.any {
                        it.route == destination.route
                    } == true || currentRoute == destination.route
                    NavigationBarItem(
                        selected = selected,
                        onClick = {
                            if (currentRoute != destination.route) {
                                navController.navigate(destination.route) {
                                    popUpTo(Destination.Home.route) {
                                        saveState = true
                                    }
                                    launchSingleTop = true
                                    restoreState = true
                                }
                            }
                        },
                        icon = { Icon(destination.icon, contentDescription = destination.label) },
                        label = { Text(destination.label) }
                    )
                }
            }
        }
    ) { innerPadding ->
        NavHost(
            navController = navController,
            startDestination = Destination.Home.route,
            modifier = Modifier.padding(innerPadding)
        ) {
            composable(Destination.Home.route) { HomeScreen() }
            composable(Destination.Tasks.route) { TasksScreen() }
            composable(Destination.Notes.route) { NotesScreen() }
            composable(Destination.Settings.route) { SettingsScreen() }
        }
    }
}
