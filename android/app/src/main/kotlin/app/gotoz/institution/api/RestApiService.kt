package app.gotoz.institution.api

import android.util.Log
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.asSharedFlow
import retrofit2.Call
import retrofit2.Callback
import retrofit2.Response

class RestApiService {

    private val sharedFlow = MutableSharedFlow<LocationResponse>()
    private val stateFlow =sharedFlow.asSharedFlow()
    fun updateLocation(locationData: LocationModel, token:String, onResult: (LocationResponse?) -> Unit){
        Log.d("Location",locationData.toString())
        Log.d("Location",token.toString())
        val retrofit = ServiceBuilder.buildService(RestApi::class.java)
        retrofit.location(locationData, "Bearer $token").enqueue(
            object : Callback<LocationResponse> {
                override fun onFailure(call: Call<LocationResponse>, t: Throwable) {
                    Log.d("RES","Error")
                    onResult(null)
                }
                override fun onResponse(call: Call<LocationResponse>, response: Response<LocationResponse>) {

                   Log.d("RES","Success")
                   Log.d("RES",response.code().toString())
                   Log.d("RES",response.message().toString())
                   Log.d("RES",response.body().toString())
                   Log.d("RES",response.errorBody().toString())

                    print(response.message().toString())

                }
            }
        )
    }

    fun updateMeterLocation(locationData: LocationUpdateModel, token:String, onResult: (LocationResponse?) -> Unit){
        Log.d("Location",locationData.toString())
        Log.d("Location",token.toString())
        val retrofit = ServiceBuilder.buildService(RestApi::class.java)
        retrofit.locationUpdate(locationData, "Bearer $token").enqueue(
            object : Callback<LocationResponse> {
                override fun onFailure(call: Call<LocationResponse>, t: Throwable) {
                    Log.d("RES","Error")
                    onResult(null)
                }
                override fun onResponse(call: Call<LocationResponse>, response: Response<LocationResponse>) {

                    Log.d("RES","Success")
                    Log.d("RES",response.code().toString())
                    Log.d("RES",response.message().toString())
                    Log.d("RES",response.body().toString())
                    Log.d("RES",response.errorBody().toString())
                    sharedFlow.tryEmit(response.body()!!)

                    print(response.message().toString())

                }
            }
        )
    }
    fun getLocation() {
        stateFlow
    }
}