package app.gotoz.institution

import android.Manifest
import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager

import android.provider.Settings
import android.util.Log
import android.widget.Toast
import androidx.annotation.NonNull
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.google.firebase.Firebase
import com.google.firebase.firestore.firestore
import com.google.gson.Gson
import app.gotoz.institution.SharedPreferenceConstant
import app.gotoz.institution.geofence.TrackingService
import app.gotoz.institution.geofence.model.GeoFenceLocation
import app.gotoz.institution.location.LocationService
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.*


class MainActivity : FlutterFragmentActivity() {
    private val EVENTS = "com.fidr.deviceid"
    private val CHANNEL = "com.gotoz"
    var methodChannelResult: MethodChannel.Result? = null
    val db = Firebase.firestore
    var gpsLocations = arrayListOf<GeoFenceLocation>(
//        GeoFenceLocation(id = 1, lat = 11.106352,  lng = 77.346965, isTracked = false, isEntered = false, isExisted = false),
//        GeoFenceLocation(id = 2, lat = 11.10570,
//            lng = 77.35051, isTracked = false, isEntered = false, isExisted = false),
//        GeoFenceLocation(id = 3, lat = 11.09821,
//            lng = 77.34827, isTracked = false, isEntered = false, isExisted = false)
    )

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EVENTS
        ).setMethodCallHandler { call, result ->
            methodChannelResult = result;
            if (call.method == "getDeviceId") {
                val mId = Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID)
                var uniqueID = UUID.randomUUID().toString()
                print(uniqueID)

                result.success(mId)
            }

        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger,CHANNEL).setMethodCallHandler {call, result ->
            methodChannelResult = result;
            if (call.method == "startLocation") {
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
                            GeoFenceLocation(id = id, lat = lat,
                                lng = lng, isTracked = false, isEntered = false, isExisted = false),
                        )
//                     Log.e("ITS WORK","${lat.toString()},${lng.toString()},${id.toString()}")
                    }
                }
                Log.e("ARRAY",gpsLocations.toString())
                storeData(institutionId,busId,accessToken);
                if (ContextCompat.checkSelfPermission(this@MainActivity,
                        Manifest.permission.ACCESS_FINE_LOCATION) !==
                    PackageManager.PERMISSION_GRANTED) {
                    if (ActivityCompat.shouldShowRequestPermissionRationale(this@MainActivity,
                            Manifest.permission.ACCESS_FINE_LOCATION)) {
                        ActivityCompat.requestPermissions(this@MainActivity,
                            arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1)
                    } else {
                        ActivityCompat.requestPermissions(this@MainActivity,
                            arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1)
                    }
                }

//                val docRef = db.collection(institutionId.toString()).document("bus_"+busId)
//                docRef.get()
//                    .addOnSuccessListener { document ->
//                        if (document != null) {
//                            try{
//                                val data=document.data?.get("end_locationsff")
//                                Log.e("MAIN ACTIVITY",data.toString());
//                                if(data==null){
//                                    Log.i("MAIN ACTIVITY","End location null")
//                                    val data2=document.data?.get("start_location")
//                                    Log.i("MAIN ACTIVITY","Start location ")
//                                    Log.i("MAIN ACTIVITY",data2.toString())
//
//                                }
//                                Log.d("MAIN ACTIVITY", "DocumentSnapshot data: ${document.data?.get("end_locationsff")}")
//                            }
//                            catch (e:Exception){
//                                Log.e("MAIN ACTIVITY",e.toString())
//                            }
//
//                        } else {
//                            Log.d("MAIN ACTIVITY", "No such document")
//                        }
//                    }
//                    .addOnFailureListener { exception ->
//                        Log.d("MAIN ACTIVITY", "get failed with ", exception)
//                    }

//                ActivityCompat.requestPermissions(
//                    this,
//                    arrayOf(
//                        Manifest.permission.ACCESS_COARSE_LOCATION,
//                        Manifest.permission.ACCESS_FINE_LOCATION,
//                    ),
//                    0
//                )
                saveLocationsLocal()
                startTracking()

              }
            else if(call.method=="stopLocation"){
             stopTracking()
            }
        }

    }
    private fun stopTracking() {
        var mServiceIntent = Intent(this, TrackingService::class.java)
        if (isMyServiceRunning(TrackingService::class.java)) {
            val sp = getSharedPreferences("checkbox", MODE_PRIVATE)
            val et = sp.edit()
            et.putBoolean("TRACKING", false)
            et.commit()
            stopService(mServiceIntent)
        }
    }
    private fun startTracking() {
        val employeeTrackingService = TrackingService(this)
        var mServiceIntent = Intent(this, employeeTrackingService.javaClass)

        if (!isMyServiceRunning(employeeTrackingService.javaClass)) {
            val sp = getSharedPreferences("checkbox", MODE_PRIVATE)
            val et = sp.edit()
            et.putBoolean("TRACKING", true)
            et.commit()
            startService(mServiceIntent)
        }
    }

    private fun saveLocationsLocal() {
        val sharedPreferences = getSharedPreferences("shared preferences", MODE_PRIVATE)
        val editor = sharedPreferences.edit()
        val gson = Gson()
        val json: String = gson.toJson(gpsLocations)
//        Log.e("DSSSS",json.toString())
        editor.putString("locations", json)
        editor.apply()
    }
    private fun isMyServiceRunning(serviceClass: Class<*>): Boolean {
        val manager = this.getSystemService(ACTIVITY_SERVICE) as ActivityManager
        if (manager != null) {
            for (service in manager.getRunningServices(Int.MAX_VALUE)) {
                if (serviceClass.name == service.service.className) {
                    Log.i("isMyServiceRunning?", true.toString() + "")
                    return true
                }
            }
        }
        Log.i("isMyServiceRunning?", false.toString() + "")
        return false
    }

    private fun storeData(institutionId: String?, busId: String?, accessToken: String?) {
        val sharedPreference =  getSharedPreferences(SharedPreferenceConstant.PREFERENCE_NAME, Context.MODE_PRIVATE)
        var editor = sharedPreference.edit()
        editor.putString(SharedPreferenceConstant.BUS_ID,busId)
        editor.putString(SharedPreferenceConstant.INSTITUTION_ID,institutionId)
        editor.putString(SharedPreferenceConstant.ACCESS_TOKEN,accessToken)

        editor.commit()
    }
    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>,
                                            grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            1 -> {
                if (grantResults.isNotEmpty() && grantResults[0] ==
                    PackageManager.PERMISSION_GRANTED
                ) {
                    if ((ContextCompat.checkSelfPermission(
                            this@MainActivity,
                            Manifest.permission.ACCESS_FINE_LOCATION
                        ) ===
                                PackageManager.PERMISSION_GRANTED)
                    ) {
                        Toast.makeText(this, "Permission Granted", Toast.LENGTH_SHORT).show()
                    }
                } else {
                    Toast.makeText(
                        this,
                        "You app may not work if the Permission Denied",
                        Toast.LENGTH_SHORT
                    ).show()
                }
                return
            }
        }
    }

}

//
//package com.example.geofencedemo
//
//import android.Manifest
//import android.app.ActivityManager
//import android.content.Intent
//import android.content.pm.PackageManager
//import android.os.Bundle
//import android.util.Log
//import android.widget.Toast
//import androidx.appcompat.app.AppCompatActivity
//import androidx.core.app.ActivityCompat
//import androidx.core.content.ContextCompat
//import com.google.gson.Gson
//import com.example.geofencedemo.databinding.ActivityMainBinding
//import com.example.geofencedemo.model.GeoFenceLocation
//
//
//class MainActivity : AppCompatActivity() {
//
//
//    var gpsLocations = arrayOf(
//        GeoFenceLocation(id = 1, lat = 25.0763517, lng = 55.1419583, isTracked = false, isEntered = false, isExisted = false),
//        GeoFenceLocation(id = 2, lat = 25.14119, lng = 55.1852467, isTracked = false, isEntered = false, isExisted = false),
//        GeoFenceLocation(id = 3, lat = 25.1971967, lng = 55.274375, isTracked = false, isEntered = false, isExisted = false)
//    )
//
//    private lateinit var binding: ActivityMainBinding
//
//    override fun onCreate(savedInstanceState: Bundle?) {
//        super.onCreate(savedInstanceState)
//        binding = ActivityMainBinding.inflate(layoutInflater)
//        setContentView(binding.root)
//
//
//
//        if (ContextCompat.checkSelfPermission(this@MainActivity,
//                Manifest.permission.ACCESS_FINE_LOCATION) !==
//            PackageManager.PERMISSION_GRANTED) {
//            if (ActivityCompat.shouldShowRequestPermissionRationale(this@MainActivity,
//                    Manifest.permission.ACCESS_FINE_LOCATION)) {
//                ActivityCompat.requestPermissions(this@MainActivity,
//                    arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1)
//            } else {
//                ActivityCompat.requestPermissions(this@MainActivity,
//                    arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1)
//            }
//        }
//
//        binding.button1.setOnClickListener {
//
//            saveLocationsLocal()
//            startTracking()
//
//        }
//
//        binding.button2.setOnClickListener {
//            stopTracking()
//        }
//
//    }
//
//    private fun stopTracking() {
//        var mServiceIntent = Intent(this, TrackingService::class.java)
//        if (isMyServiceRunning(TrackingService::class.java)) {
//            val sp = getSharedPreferences("checkbox", MODE_PRIVATE)
//            val et = sp.edit()
//            et.putBoolean("TRACKING", false)
//            et.commit()
//            stopService(mServiceIntent)
//        }
//    }
//
//    private fun startTracking() {
//        val employeeTrackingService = TrackingService(this)
//        var mServiceIntent = Intent(this, employeeTrackingService.javaClass)
//
//        if (!isMyServiceRunning(employeeTrackingService.javaClass)) {
//            val sp = getSharedPreferences("checkbox", MODE_PRIVATE)
//            val et = sp.edit()
//            et.putBoolean("TRACKING", true)
//            et.commit()
//            startService(mServiceIntent)
//        }
//    }
//
//    private fun isMyServiceRunning(serviceClass: Class<*>): Boolean {
//        val manager = this.getSystemService(ACTIVITY_SERVICE) as ActivityManager
//        if (manager != null) {
//            for (service in manager.getRunningServices(Int.MAX_VALUE)) {
//                if (serviceClass.name == service.service.className) {
//                    Log.i("isMyServiceRunning?", true.toString() + "")
//                    return true
//                }
//            }
//        }
//        Log.i("isMyServiceRunning?", false.toString() + "")
//        return false
//    }
//
//    private fun saveLocationsLocal(){
//        val sharedPreferences = getSharedPreferences("shared preferences", MODE_PRIVATE)
//        val editor = sharedPreferences.edit()
//        val gson = Gson()
//        val json: String = gson.toJson(gpsLocations)
//        editor.putString("locations", json)
//        editor.apply()
//    }
//
//
//    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>,
//                                            grantResults: IntArray) {
//        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
//        when (requestCode) {
//            1 -> {
//                if (grantResults.isNotEmpty() && grantResults[0] ==
//                    PackageManager.PERMISSION_GRANTED
//                ) {
//                    if ((ContextCompat.checkSelfPermission(
//                            this@MainActivity,
//                            Manifest.permission.ACCESS_FINE_LOCATION
//                        ) ===
//                                PackageManager.PERMISSION_GRANTED)
//                    ) {
//                        Toast.makeText(this, "Permission Granted", Toast.LENGTH_SHORT).show()
//                    }
//                } else {
//                    Toast.makeText(
//                        this,
//                        "You app may not work if the Permission Denied",
//                        Toast.LENGTH_SHORT
//                    ).show()
//                }
//                return
//            }
//        }
//    }
//
//
//
//}