package com.example.assistant.data

import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.Chat
import androidx.compose.material.icons.automirrored.outlined.NoteAdd
import androidx.compose.material.icons.outlined.AddTask
import androidx.compose.material.icons.outlined.Alarm
import androidx.compose.ui.graphics.vector.ImageVector

data class QuickAction(
    val id: String,
    val title: String,
    val icon: ImageVector
)

data class TaskItem(
    val id: String,
    val title: String,
    val time: String,
    val done: Boolean = false
)

data class NoteItem(
    val id: String,
    val title: String,
    val excerpt: String
)

object SampleData {
    val quickActions = listOf(
        QuickAction("task", "添加任务", Icons.Outlined.AddTask),
        QuickAction("note", "新建笔记", Icons.AutoMirrored.Outlined.NoteAdd),
        QuickAction("reminder", "设置提醒", Icons.Outlined.Alarm),
        QuickAction("ask", "向助理提问", Icons.AutoMirrored.Outlined.Chat)
    )

    val tasks = listOf(
        TaskItem("1", "整理今日工作邮件", "09:00"),
        TaskItem("2", "和团队同步周会", "11:00"),
        TaskItem("3", "提交项目周报", "17:30"),
        TaskItem("4", "下班前 30 分钟散步", "18:00", done = true)
    )

    val notes = listOf(
        NoteItem("1", "周末计划", "去新开的咖啡馆，整理本周读书笔记…"),
        NoteItem("2", "学习 Compose", "复习状态提升、副作用与导航…"),
        NoteItem("3", "购物清单", "牛奶、鸡蛋、面包、苹果…")
    )
}
