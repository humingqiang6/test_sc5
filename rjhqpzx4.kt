package com.example.toastactivity

import android.app.Activity
import android.os.Bundle
import android.widget.Toast
import android.content.Context

class ToastActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        val toastMessage = "Hello from Toast Activity!"
        Toast.makeText(this, toastMessage, Toast.LENGTH_LONG).show()
        
        // Finish the activity since we're just showing a toast
        finish()
    }
}