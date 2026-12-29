package com.voicerra.voicerra

import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager

object LauncherIcon {
    private const val FOLDER = "com.voicerra.voicerra.icon."
    private const val MAIN = "ring"

    fun current(context: Context): String? = names(context).firstOrNull {
        stateOf(context, it) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED && it != MAIN
    }

    fun choose(context: Context, name: String?) {
        val chosen = name ?: MAIN
        val all = names(context)
        require(chosen in all)
        change(context, chosen, PackageManager.COMPONENT_ENABLED_STATE_ENABLED)
        for (other in all - chosen) {
            change(context, other, PackageManager.COMPONENT_ENABLED_STATE_DISABLED)
        }
    }

    private fun names(context: Context): List<String> {
        val flags = PackageManager.GET_ACTIVITIES or PackageManager.MATCH_DISABLED_COMPONENTS
        val info = context.packageManager.getPackageInfo(context.packageName, flags)
        return info.activities.orEmpty().map { it.name }
            .filter { it.startsWith(FOLDER) }
            .map { it.removePrefix(FOLDER) }
    }

    private fun stateOf(context: Context, name: String): Int =
        context.packageManager.getComponentEnabledSetting(ComponentName(context, FOLDER + name))

    private fun change(context: Context, name: String, state: Int) {
        context.packageManager.setComponentEnabledSetting(
            ComponentName(context, FOLDER + name),
            state,
            PackageManager.DONT_KILL_APP,
        )
    }
}
