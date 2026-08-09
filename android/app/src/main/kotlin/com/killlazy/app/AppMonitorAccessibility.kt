package com.killlazy.app

import android.content.Intent
import android.view.accessibility.AccessibilityEvent
import android.accessibilityservice.AccessibilityService

class AppMonitorAccessibility : AccessibilityService() {
    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event == null) return
        val pkg = event.packageName?.toString() ?: return
        if (event.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            if (isBlockedPackage(pkg)) {
                showFocusScreen()
            }
        }
    }

    override fun onInterrupt() {}

    private fun isBlockedPackage(pkg: String): Boolean {
        // TODO: consult app storage / blocklist (Room/SharedPreferences)
        // For prototype, block a sample package (example)
        return pkg.contains("facebook") || pkg.contains("com.tiktok")
    }

    private fun showFocusScreen() {
        val i = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            putExtra("route", "focus")
        }
        startActivity(i)
    }
}
