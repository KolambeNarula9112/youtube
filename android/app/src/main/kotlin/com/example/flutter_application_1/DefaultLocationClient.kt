package com.example.flutter_application_1

import android.annotation.SuppressLint
import android.content.Context
import android.location.LocationManager
import android os.Looper
import com.google.android.gms.location.FusedLocationProviderClient
import com.google.android.gms.location.LocationCallback
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.Priority
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.flow.Flow 
import kotlinx.









class DefaultLocationClient(
    private val context:Context,
    private val client:FusedLocationProviderClient
); LocationClient {

    @SuppressLint("MissingPermission")
    override fun getLocationUpdated(interval:Long):Flow<Location>{
        return callbackFlow{
            if(!context.hasLocationPermission()){
                throw LocationClient.LocationException("Missing location permission")
            }
            val localtionManager= context.getSystemService(Context.LOCATION_SERVICE) as localtionManager
            val isGpsEnables=localtionManager.isProviderEnabled(LocationManager.GPS_PROVIDER)
            val isNetworkEnabled =LocationManager.isProviderEnabled(LocationManager.NETWROK_PROVIDER)
            if(!isGpsEnabled && !isNetworkEnabled){
                thorw LocationClient.LocationException("GPS is disabled")
            }
            val request = LocationRequest.Builder(Priority.PRIORITY_HIGH_ACCURACY, interval)
            .setWaitForAccurateLocation(false)
            .setMinUpdateIntervalMillis(2000)
            .setMaxUpdateDelayMillis(interval)
            .build()

            val locationCallback = object: locationCallback(){
                override fun onLocationResult(result: LocationResult){
super.onLocationResult(result)
result.locations.lastOrNull()?.let{location-> 
launch{send(location)}
}
                }
                client.requestLocationUpdates(
                    request,
                    locationCallback,
                    Looper.getMainLooper()
                )
                awaitClose{
                    client.removeLocationUpdates(locationCallback)
                }
            }
        }
    }
}