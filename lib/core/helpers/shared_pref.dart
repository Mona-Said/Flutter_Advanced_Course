import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefrencesManger{
  
  SharedPrefrencesManger._();

  static dynamic removeData(String key)async{
    debugPrint('SharedPrefHelper : data with key : $key has been removed');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    await sharedPreferences.remove(key);
  }

  static dynamic clearData()async{
    debugPrint('SharedPrefHelper : data has been cleared');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }

  static dynamic setData(String key,value)async{
    debugPrint('SharedPrefHelper : setData with key : $key and value : $value');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    switch (value.runtimeType) {
      case String:
        await sharedPreferences.setString(key, value);
        break;
      case int:
        await sharedPreferences.setInt(key, value);
        break;
      case bool:
        await sharedPreferences.setBool(key, value);
        break;
      case double:
        await sharedPreferences.setDouble(key, value);
        break;
      default:
      return null;
    }
  }

  static getString(String key)async{
    debugPrint('SharedPrefHelper : data with $key has been gotten');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    return sharedPreferences.getString(key)??'';
  }

  static getInt(String key)async{
    debugPrint('SharedPrefHelper : data with $key has been gotten');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    return sharedPreferences.getInt(key)??0;
  }

  static getBool(String key)async{
    debugPrint('SharedPrefHelper : data with $key has been gotten');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    return sharedPreferences.getBool(key);
  }

  static getDouble(String key)async{
    debugPrint('SharedPrefHelper : data with $key has been gotten');
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    return sharedPreferences.getDouble(key)??0.0;
  }

  static  setAndSecureString(String key,value) async{
    final securedData = FlutterSecureStorage();
    debugPrint('FlutterSecureStorage : setData with key : $key and value : $value');
    await securedData.write(key: key, value: value);
  }

  static  getAndSecureString(String key) async{
    final securedData = FlutterSecureStorage();
    debugPrint('FlutterSecureStorage : getData with key : $key');
     await securedData.read(key: key);
  }

  static clearAndSecureString() async{
    final securedData = FlutterSecureStorage();
    debugPrint('FlutterSecureStorage : clear all data');
    await securedData.deleteAll();
  }
}