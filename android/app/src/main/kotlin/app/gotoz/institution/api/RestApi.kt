package app.gotoz.institution.api
import retrofit2.Call
import retrofit2.http.Body
import retrofit2.http.Header
import retrofit2.http.Headers
import retrofit2.http.POST

interface RestApi {




    @Headers("Content-Type: application/json")
    @POST("live-location")
    fun location(@Body userData: LocationModel, @Header("Authorization") token: String): Call<LocationResponse>

    @Headers("Content-Type: application/json")
    @POST("stop-update")
    fun locationUpdate(@Body userData: LocationUpdateModel, @Header("Authorization") token: String): Call<LocationResponse>
}