package app.gotoz.institution.api

import com.google.gson.annotations.SerializedName


data class LocationModel(
    @SerializedName("institution_id") val institutionID: String?,
    @SerializedName("bus_id") val busId: String?,
    @SerializedName("lat_long") val latitudeLongitude: List<String>

)
data class LocationResponse(
    @SerializedName("success") val success: Boolean?,
    @SerializedName("message") val busId: String?,


)

data class LocationUpdateModel(
    @SerializedName("institution_id") val institutionID: String?,
    @SerializedName("bus_id") val busId: String?,
    @SerializedName("stop_id") val stopId: String?

)
//{
//    "institution_id": "INS001",
//    "bus_id": 1,
//    "stop_id": 1
//}