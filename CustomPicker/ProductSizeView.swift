//
//  SizeView.swift
//  CustomPicker
//
//  Created by Guyvenson Cadet on 11/18/25.
//

import SwiftUI

enum ProductSize: Int, Identifiable, CaseIterable {
    case small, medium, large, extraLarge, xLarge
    var id : UUID {
        UUID()
    }

    var size: String {
        switch self {
        case .small: return "8"
        case .medium: return "16"
        case .large: return "24"
        case .extraLarge: return "32"
        case .xLarge: return "40"
        }
    }

    var price: String {
        switch self {
        case .small: return "$10"
        case .medium: return "$15"
        case .large: return "$20"
        case .extraLarge: return "$25"
        case .xLarge: return "$30"
        }
    }

}

struct ProductSizeView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var size: ProductSize
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            ScrollView {
                ForEach(ProductSize.allCases) { size in
                    VStack {
                        Text("\(size.size) oz")
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .padding(.vertical)
                        
                        Divider()
                    }
                    .padding(.leading)
                    .background(.white)
                    .onTapGesture {
                        //size = index
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProductSizeView(size: .constant(0))
}
