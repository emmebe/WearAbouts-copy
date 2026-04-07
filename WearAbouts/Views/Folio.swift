//
//  Folio.swift
//  WearAbouts
//
//  Created by Emma Ebeling on 4/2/26.
//

import SwiftUI

struct ProfilePage: View {
    @State private var cityName: String = ""
    @State private var searchResults: [GeocodeResult] = []
    @State private var selectedCity: GeocodeResult?
    @State private var temperature: String = ""
    @State private var weatherDescription: String = ""
    @State private var culturalInfo: String = ""
    @State private var isLoading: Bool = false
    @State private var isCelsius: Bool = true
    
    var body: some View {
        VStack(spacing: 0) {
            // Search section
            VStack(spacing: Spacing.medium) {
                TextField("Enter city name", text: $cityName)
                    .appTextField()
                    .onSubmit {
                        searchCity()
                    }
                
                Button("Search") {
                    searchCity()
                }
                .primaryButton()
                
                // City selection list
                if !searchResults.isEmpty && selectedCity == nil {
                    ScrollView {
                        VStack(spacing: Spacing.small) {
                            ForEach(searchResults) { city in
                                Button(action: {
                                    selectedCity = city
                                    getWeather(lat: city.latitude, lon: city.longitude)
                                }) {
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(city.name)
                                                .fontWeight(.bold)
                                                .foregroundColor(.appTextPrimary)
                                            Text("\(city.admin1 ?? ""), \(city.country)")
                                                .font(.caption)
                                                .foregroundColor(.appTextSecondary)
                                        }
                                        Spacer()
                                    }
                                }
                                .cardStyle()
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.top)
            
            // Loading or Results
            if isLoading {
                Spacer()
                ProgressView()
                Spacer()
            } else if selectedCity != nil {
                // Weather results page
                ScrollView {
                    VStack(spacing: Spacing.large) {
                        Text(selectedCity?.name ?? "")
                            .font(.title)
                            .fontWeight(.bold)
                        
                        HStack {
                            Text("Temperature: \(temperature)")
                                .font(.title2)
                            
                            Button(action: {
                                isCelsius.toggle()
                                updateTemperatureDisplay()
                            }) {
                                Text(isCelsius ? "°C" : "°F")
                            }
                            .secondaryButton()
                        }
                        
                        Text(weatherDescription)
                        Text(culturalInfo)
                            .padding()
                        
                        Button("Search Again") {
                            resetSearch()
                        }
                        .primaryButton()
                        
                        Spacer()
                    }
                    .padding()
                }
            } else {
                // Map placeholder
                VStack {
                    Spacer()
                    RoundedRectangle(cornerRadius: CornerRadius.large)
                        .mapPlaceholder()
                        .padding()
                    Text("Profile with map")
                        .foregroundColor(.appTextSecondary)
                    Spacer()
                }
            }
        }
    }
    
    // FUNCTIONS (Same as MapPage)
    func searchCity() {
        if cityName.isEmpty { return }
        
        isLoading = true
        searchResults = []
        selectedCity = nil
        
        WeatherService.searchCity(name: cityName) { result in
            DispatchQueue.main.async {
                isLoading = false
                switch result {
                case .success(let cities):
                    searchResults = cities
                    if cities.isEmpty {
                        culturalInfo = "City not found"
                    }
                case .failure:
                    culturalInfo = "Error finding city"
                }
            }
        }
    }
    
    func getWeather(lat: Double, lon: Double) {
        isLoading = true
        
        WeatherService.getWeather(lat: lat, lon: lon) { result in
            DispatchQueue.main.async {
                isLoading = false
                switch result {
                case .success(let weather):
                    let tempC = weather.current.temperature_2m
                    temperature = isCelsius ? "\(Int(tempC))°C" : "\(Int(tempC * 9/5 + 32))°F"
                    
                    if tempC > 25 {
                        weatherDescription = "It's hot - dress light"
                    } else if tempC > 15 {
                        weatherDescription = "It's mild - dress comfortably"
                    } else {
                        weatherDescription = "It's cold - dress warm"
                    }
                    
                    culturalInfo = "Check local customs for \(selectedCity?.name ?? cityName)"
                case .failure:
                    culturalInfo = "Error getting weather"
                }
            }
        }
    }
    
    func updateTemperatureDisplay() {
        let tempString = temperature.replacingOccurrences(of: "°C", with: "").replacingOccurrences(of: "°F", with: "")
        if let temp = Double(tempString) {
            if isCelsius {
                let tempC = (temp - 32) * 5/9
                temperature = "\(Int(tempC))°C"
            } else {
                let tempF = temp * 9/5 + 32
                temperature = "\(Int(tempF))°F"
            }
        }
    }
    
    func resetSearch() {
        selectedCity = nil
        searchResults = []
        cityName = ""
        temperature = ""
        weatherDescription = ""
        culturalInfo = ""
    }
}

#Preview {
    ProfilePage()
}
