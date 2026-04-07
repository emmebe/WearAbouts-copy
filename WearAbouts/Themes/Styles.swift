//
//  Style.swift
//  WearAbouts
//
//  Created by Emma Ebeling on 4/7/26.
//

import SwiftUI

// MARK: - Colors
extension Color {
    static let appPrimary = Color.blue
    static let appSecondary = Color.gray
    static let appBackground = Color(UIColor.systemGray6)
    static let appCardBackground = Color.white
    static let appTextPrimary = Color.primary
    static let appTextSecondary = Color.gray
}

// MARK: - Buttons
struct PrimaryButton: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color.appPrimary)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

struct SecondaryButton: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.appPrimary.opacity(0.2))
            .cornerRadius(8)
    }
}

struct NavButton: ViewModifier {
    let isSelected: Bool
    
    func body(content: Content) -> some View {
        content
            .font(.title3)
            .foregroundColor(isSelected ? .appPrimary : .appSecondary)
            .frame(width: 44, height: 44)
            .background(isSelected ? Color.appPrimary.opacity(0.2) : Color.clear)
            .clipShape(Circle())
    }
}

// MARK: - Cards
struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.appCardBackground)
            .cornerRadius(10)
    }
}

struct MapPlaceholder: ViewModifier {
    func body(content: Content) -> some View {
        content
            .fill(Color.gray.opacity(0.3))
            .frame(maxWidth: .infinity)
            .frame(height: 300)
            .cornerRadius(15)
    }
}

struct GridPlaceholder: ViewModifier {
    func body(content: Content) -> some View {
        content
            .fill(Color.gray.opacity(0.3))
            .aspectRatio(1, contentMode: .fit)
            .cornerRadius(10)
    }
}

// MARK: - Text Fields
struct AppTextFieldStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.horizontal)
    }
}

// MARK: - View Extensions (Easy to use)
extension View {
    func primaryButton() -> some View {
        modifier(PrimaryButton())
    }
    
    func secondaryButton() -> some View {
        modifier(SecondaryButton())
    }
    
    func navButton(isSelected: Bool) -> some View {
        modifier(NavButton(isSelected: isSelected))
    }
    
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
    
    func mapPlaceholder() -> some View {
        modifier(MapPlaceholder())
    }
    
    func gridPlaceholder() -> some View {
        modifier(GridPlaceholder())
    }
    
    func appTextField() -> some View {
        modifier(AppTextFieldStyle())
    }
}

// MARK: - Spacing
struct Spacing {
    static let small: CGFloat = 8
    static let medium: CGFloat = 15
    static let large: CGFloat = 20
    static let xLarge: CGFloat = 30
}

// MARK: - Corner Radius
struct CornerRadius {
    static let small: CGFloat = 8
    static let medium: CGFloat = 10
    static let large: CGFloat = 15
}
