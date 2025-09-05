//
//  MapApp_beginer_App.swift
//  MapApp(beginer)
//
//  Created by Алан Парастаев on 01.09.2025.
//


/*
 Здесь мы инициализируем приватную переменную в основной структуре @main и через @StateObject которая имеет доступ к данным в class(классе) LocationsViewModel: ObservableObject(наблюдаемый) и в этом классе мы имеем  @Published(публичную) пременную var locations: [Location] с массивом ввиде данных через котрую в теле init() инита мы инициализируем и получаем данные из LocationsDataService
 
 ❌ И далее что бы все View в этом приложении имели доступ ко всем этим данным делаем ее .environmentObject(объектом среды) через нашу переменную vm. После чего мы можем использовать данные из LocationsViewModel во всех View(окнах)
 
 ✅ И далее в окнеView где мы захотим получит эти данные на нужно указать объект среды @EnvironmentObject private var vm: LocationsViewModel , еще в этом же окнеView в привью(предварительный просмотре) мы дожны обязательно прописать объект среды и нициализировать View из котрого получаем данные .environmentObject(LocationsViewModel())
 */

import SwiftUI

@main
struct MapApp_beginer_App: App {
    
    @StateObject private var vm = LocationsViewModel()

    
    var body: some Scene {
        WindowGroup {
            LocationsView()
                .environmentObject(vm)
        }
    }
}

