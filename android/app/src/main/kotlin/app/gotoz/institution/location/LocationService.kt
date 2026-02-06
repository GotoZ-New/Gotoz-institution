package app.gotoz.institution.location

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.location.Location
import android.os.Build
import android.os.IBinder
import android.util.Log
import androidx.annotation.RequiresApi
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import app.gotoz.institution.R
import app.gotoz.institution.location.DefaultLocationClient
import app.gotoz.institution.location.LocationClient
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationServices
import com.google.firebase.Firebase
import com.google.firebase.firestore.firestore
import app.gotoz.institution.SharedPreferenceConstant
import kotlinx.coroutines.*
import kotlinx.coroutines.tasks.await


class LocationService: Service() {

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private lateinit var locationClient: LocationClient
    val db = Firebase.firestore

    private var  userName:String? = null
    var a:Any?=null
    var stopId:Any?=null
    override fun onBind(p0: Intent?): IBinder? {

        return null
    }

    override fun onCreate() {
        super.onCreate()

        locationClient = DefaultLocationClient(
            applicationContext,
            LocationServices.getFusedLocationProviderClient(applicationContext)
        )
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
       when(intent?.action) {
            ACTION_START -> start()
            ACTION_STOP -> stop()
        }
        return super.onStartCommand(intent, flags, startId)
    }

    private fun start() {
        val sharedPreference =  getSharedPreferences(SharedPreferenceConstant.PREFERENCE_NAME,Context.MODE_PRIVATE)
        val insId=sharedPreference.getString(SharedPreferenceConstant.INSTITUTION_ID,"null")
        val busId=sharedPreference.getString(SharedPreferenceConstant.BUS_ID,"null")
        val accessToken=sharedPreference.getString(SharedPreferenceConstant.ACCESS_TOKEN,"null")

        val channelId =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                createNotificationChannel("location", "My Background Service")
            } else {

            }
        val notification = NotificationCompat.Builder(this, "location")
            .setContentTitle("GotoZ access your location")
            .setContentText("Your location is being tracked as you have availed Start trip in service")
            .setSmallIcon(R.drawable.notification_icon)
            .setOngoing(true)

        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        runBlocking {
            launch {
//                locationClient
//                    .getLocationUpdates(1000)
//                    .catch {e-> Log.d("SERVICE 2",e.toString()) }
//                    .onEach { location ->
//                        var isCrossed= calculateDistance(location.latitude,location.longitude)
//
//
//                        if(isCrossed==false){
//                            Log.e("Main service","IsCrossed")
//                            val apiService = RestApiService()
//                            val location = LocationUpdateModel(institutionID = insId, busId = busId, stopId=stopId.toString());
//
//                            if (accessToken != null) {
//                                apiService.updateMeterLocation(location,accessToken) {
//
//
//                                }
//                            }
//                        }
//                        else{
//                            Log.e("Main service","IsNotCrossed")
//
//                        }
//                    }.launchIn(serviceScope)
            }


            launch {
                val gfgLocationRequest = LocationRequest().setInterval(5000).setFastestInterval(5000)
                    .setPriority(LocationRequest.PRIORITY_HIGH_ACCURACY)
//                locationClient
//                    .getLocationUpdates(15000L)
//                    .catch {e-> Log.d("SERVICE 1",e.toString()) }
//                    .onEach { location ->
//
//                        val lat = location.latitude.toString()
//                        val long = location.longitude.toString()
//
//                        val apiService = RestApiService()
//                        val location = LocationModel(institutionID = insId, busId = busId, latitudeLongitude = listOf(lat,long));
//
//                        if (accessToken != null) {
//                            apiService.updateLocation(location,accessToken) {
//
//
//                            }
//                        }
//                    }.launchIn(serviceScope)
            }


        }

                    val updatedNotification = notification.setContentText(
                        "Your location is being tracked as you have availed Start trip in service"
                    )
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                        if (ActivityCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED) {
                            notificationManager.notify(1, updatedNotification.build())
                        }
                    } else {
                        notificationManager.notify(1, updatedNotification.build())
                    }


        startForeground(1, notification.build())
    }



    suspend fun calculateDistance(latitude: Double, longitude: Double): Any {

       val loc= getFirebaseData()

        Log.i("MAIN",a.toString())
        if(a==null){
            return  true
        }
        else{
            @Suppress("UNCHECKED_CAST")
            val locList = loc as? List<String>
            if(locList==null){
                return true
            }
            else{
                if(locList.isEmpty()){
                    return true

                }
                else{
                    Log.i("LAT1",latitude.toString())
                    Log.i("LONG1",longitude.toString())
                    Log.i("LAT2",locList.get(0))
                    Log.i("LONG2",locList.get(1))
                    val startPoint = Location("locationA")
                    startPoint.latitude = latitude
                    startPoint.longitude = longitude

                    val endPoint = Location("locationA")
                    endPoint.latitude = locList.get(0).toDouble()
                    endPoint.longitude = locList.get(1).toDouble()

                    val distance = startPoint.distanceTo(endPoint).toDouble()
                    Log.d("Distance M1",distance.toString())
                    if(distance<250.0){
                        return false
                    }
                    else{
                        return true
                    }



                }
            }

//            Log.e("LATITUDE",loc[0])
        }
        return false
    }
    fun onSuccess(data:Any,stopIdValue:String){
        a=data;
        stopId=stopIdValue
        Log.i("DATA",a.toString())
        Log.i("STOP",stopIdValue)
    }
  suspend fun  distance(lat1: Double, lon1: Double, lat2: Double, lon2: Double): Double {
        val theta = lon1 - lon2
        var dist = (Math.sin(deg2rad(lat1))
                * Math.sin(deg2rad(lat2))
                + (Math.cos(deg2rad(lat1))
                * Math.cos(deg2rad(lat2))
                * Math.cos(deg2rad(theta))))
        dist = Math.acos(dist)
        dist = rad2deg(dist)
        dist = dist * 60 * 1.1515
        return dist
    }

    private fun deg2rad(deg: Double): Double {
        return deg * Math.PI / 180.0
    }

    private fun rad2deg(rad: Double): Double {
        return rad * 180.0 / Math.PI
    }
    suspend fun getFirebaseData(): Any? {
        var latitudeLongitude: Any?=null
        val sharedPreference =  getSharedPreferences(SharedPreferenceConstant.PREFERENCE_NAME,Context.MODE_PRIVATE)
        val insId=sharedPreference.getString(SharedPreferenceConstant.INSTITUTION_ID,"null")
        val busId=sharedPreference.getString(SharedPreferenceConstant.BUS_ID,"null")

        val docRef = db.collection(insId.toString()).document("bus_"+busId)
          val data=      docRef.get()
                    .addOnSuccessListener { document ->

                       if (document != null) {
//                            try{
                                Log.i("DEBUG","1")



                                if(document.data?.get("end_location")==null){
                                    Log.i("DEBUG","2")

                                    Log.i("MAIN ACTIVITY","End location null")
                                    latitudeLongitude=document.data?.get("start_location")


                                    Log.i("MAIN ACTIVITY","Start location ")
                                    Log.i("MAIN ACTIVITY",latitudeLongitude.toString())
                                    Log.i("DEBUG","3")
                                    latitudeLongitude?.let {
                                        onSuccess(
                                            it,
                                            document.data?.get("start_location_id") as String
                                        )
                                    }

                                }
                           else{
                                    latitudeLongitude=document.data?.get("end_location")

                                    Log.e("MAIN ACTIVITY LIVE",latitudeLongitude.toString());
                                    Log.e("MAIN ACTIVITY busID",document.data?.get("end_location_id").toString());

                                    latitudeLongitude?.let {
                                        onSuccess(
                                            it,
                                            document.data?.get("end_location_id").toString()
                                        )
                                    }
//
                                }


//

                        } else {
                            Log.i("DEBUG", "6")

                            latitudeLongitude = null
                            Log.d("MAIN ACTIVITY", "No such document")
                            Log.i("DEBUG", "7")

                        }

                    }
                    .addOnFailureListener { exception ->
                        Log.i("DEBUG","8")

                        latitudeLongitude=null
                        Log.d("MAIN ACTIVITY", "get failed with ", exception)
                    }.await()


         Log.d("MAIN ACTIVITY END", latitudeLongitude.toString())
         Log.d("MAIN ACTIVITY DATA", data.toString())

         return latitudeLongitude
    }
    private fun stop() {
        stopForeground(true)
        stopSelf()
    }

    override fun onDestroy() {
        super.onDestroy()
        serviceScope.cancel()
    }
    @RequiresApi(Build.VERSION_CODES.O)
    private fun createNotificationChannel(channelId: String, channelName: String): String{
        val chan = NotificationChannel(channelId,
            channelName, NotificationManager.IMPORTANCE_NONE)
        chan.lightColor = Color.BLUE
        chan.lockscreenVisibility = Notification.VISIBILITY_PRIVATE
        val service = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        service.createNotificationChannel(chan)
        return channelId
    }
    companion object {
        const val ACTION_START = "ACTION_START"
        const val ACTION_STOP = "ACTION_STOP"
    }
}