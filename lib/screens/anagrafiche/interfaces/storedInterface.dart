import 'package:flutter/material.dart';

mixin Storedinterface<T> { 
    T save(T);
    T delete(T);
    T update(T);
    List<T> getAll();
    void filter(Map<String, dynamic> filter);
    int deletes(List<int> ids, BuildContext context);
    
}