//
//  HomeView.swift
//  Baemin_SwiftUI
//
//  Created by 박정환 on 12/10/25.
//

import SwiftUI

struct HomeView: View {
    @State private var selectedTabIndex: Int = 0
    @State private var pages: [CategoryGridItem] = []
    @State private var currentPageIndex: Int = 0

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color("bgWhite"), Color("mint300")]),
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 600)
            
            ScrollView {
                VStack(spacing: 0) {
                    HomeTopView()
                    
                    CategoryView(selectedTabIndex: $selectedTabIndex, pages: $pages, currentPageIndex: $currentPageIndex)
                    
                    HomeBottomView()
                }
            }
        }
        .background(Color("bgWhite"))
        .onAppear {
            self.pages = self.getItems(for: selectedTabIndex)
        }
        .onChange(of: selectedTabIndex) { newIndex in
            self.pages = getItems(for: newIndex)
        }
        .onChange(of: currentPageIndex) { newIndex in
            selectedTabIndex = newIndex
        }
    }
    
    private func getItems(for index: Int) -> [CategoryGridItem] {
        switch index {
        case 0:
            return CategoryGridItem.foodItems
        case 1:
            return CategoryGridItem.pickupItems
        case 2:
            return CategoryGridItem.shoppingItems
        case 3:
            return CategoryGridItem.giftItems
        case 4:
            return CategoryGridItem.benefitItems
        default:
            return CategoryGridItem.foodItems
        }
    }
}

#Preview {
    HomeView()
}
