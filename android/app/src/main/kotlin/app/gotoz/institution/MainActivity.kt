package app.gotoz.institution

import android.Manifest
import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.provider.Settings
import android.util.Log
import android.widget.Toast
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.google.firebase.Firebase
import com.google.firebase.firestore.firestore
import com.google.gson.Gson
import app.gotoz.institution.geofence.TrackingService
import app.gotoz.institution.geofence.model.GeoFenceLocation
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private val EVENTS = "com.fidr.deviceid"
    private val CHANNEL = "com.gotoz"
    private var methodChannelResult: MethodChannel.Result? = null
    private val db = Firebase.firestore
    private val gpsLocations = arrayListOf<GeoFenceLocation>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, EVENTS)
            .setMethodCallHandler { call, result ->
                if (call.method == "getDeviceId") {
                    val deviceId = Settings.Secure.getString(
                        contentResolver, Settings.Secure.ANDROID_ID
                    )
                    result.success(deviceId)
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "startLocation" -> handleStartLocation(call, result)
                    "stopLocation" -> stopTracking()
                }
            }
    }

    private fun handleStartLocation(
        call: io.flutter.plugin.common.MethodCall,
        result: MethodChannel.Result
    ) {
        val institutionId = call.argument<String>("institution_id")
        val busId = call.argument<String>("bus_id")
        val accessToken = call.argument<String>("access_token")
        val list = call.argument<List<Map<String, Any>>>("geolocationList")

        if (list != null) {
            for (map in list) {
                val lat = map["lat"] as Double
                val lng = map["lng"] as Double
                val id = map["id"] as Int
                gpsLocations.add(
                    GeoFenceLocation(
                        id = id, lat = lat, lng = lng,
                        isTracked = false, isEntered = false, isExisted = false
                    )
                )
            }
        }

        Log.e("ARRAY", gpsLocations.toString())
        storeData(institutionId, busId, accessToken)
        requestLocationPermissionIfNeeded()
        saveLocationsLocal()
        startTracking()
    }

    private fun requestLocationPermissionIfNeeded() {
        if (ContextCompat.checkSelfPermission(
                this, Manifest.permission.ACCESS_FINE_LOCATION
            ) != PackageManager.PERMISSION_GRANTED
        ) {
            ActivityCompat.requestPermissions(
                this, arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1
            )
        }
    }

    private fun stopTracking() {
        val serviceIntent = Intent(this, TrackingService::class.java)
        if (isMyServiceRunning(TrackingService::class.java)) {
            getSharedPreferences("checkbox", MODE_PRIVATE).edit().apply {
                putBoolean("TRACKING", false)
                apply()
            }
            stopService(serviceIntent)
        }
    }

    private fun startTracking() {
        val employeeTrackingService = TrackingService(this)
        val serviceIntent = Intent(this, employeeTrackingService.javaClass)

        if (!isMyServiceRunning(employeeTrackingService.javaClass)) {
            getSharedPreferences("checkbox", MODE_PRIVATE).edit().apply {
                putBoolean("TRACKING", true)
                apply()
            }
            startService(serviceIntent)
        }
    }

    private fun saveLocationsLocal() {
        val sharedPreferences = getSharedPreferences("shared preferences", MODE_PRIVATE)
        val json = Gson().toJson(gpsLocations)
        sharedPreferences.edit().apply {
            putString("locations", json)
            apply()
        }
    }

    private fun isMyServiceRunning(serviceClass: Class<*>): Boolean {
        val manager = getSystemService(ACTIVITY_SERVICE) as ActivityManager
        for (service in manager.getRunningServices(Int.MAX_VALUE)) {
            if (serviceClass.name == service.service.className) {
                Log.i("isMyServiceRunning?", "true")
                return true
            }
        }
        Log.i("isMyServiceRunning?", "false")
        return false
    }

    private fun storeData(institutionId: String?, busId: String?, accessToken: String?) {
        getSharedPreferences(SharedPreferenceConstant.PREFERENCE_NAME, Context.MODE_PRIVATE)
            .edit().apply {
                putString(SharedPreferenceConstant.BUS_ID, busId)
                putString(SharedPreferenceConstant.INSTITUTION_ID, institutionId)
                putString(SharedPreferenceConstant.ACCESS_TOKEN, accessToken)
                apply()
            }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int, permissions: Array<String>, grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            1 -> {
                if (grantResults.isNotEmpty() &&
                    grantResults[0] == PackageManager.PERMISSION_GRANTED
                ) {
                    Toast.makeText(this, "Permission Granted", Toast.LENGTH_SHORT).show()
                } else {
                    Toast.makeText(
                        this,
                        "App may not work if Permission is Denied",
                        Toast.LENGTH_SHORT
                    ).show()
                }
            }
        }
    }
}
