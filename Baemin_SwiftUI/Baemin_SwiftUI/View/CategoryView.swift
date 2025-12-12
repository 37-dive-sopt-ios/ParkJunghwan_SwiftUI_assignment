//
//  CategoryView.swift
//  Baemin_SwiftUI
//
//  Created by 박정환 on 12/12/25.
//

import SwiftUI

struct CategoryView: View {
    @Binding var selectedTabIndex: Int
    @Binding var pages: [CategoryGridItem]
    @Binding var currentPageIndex: Int
    
    var body: some View {
        VStack(spacing: 0) {
            CategoryTabBarView(selectedIndex: $selectedTabIndex)
                .frame(height: 48)
                .padding(.top, 27)
            
            CategoryGridView(pages: $pages, selectedIndex: $selectedTabIndex, currentPageIndex: $currentPageIndex)
                .frame(height: 200)
            
            CategoryMoreButtonView()
        }
    }
    
    
    private struct CategoryTabBarView: View {
        @Binding var selectedIndex: Int
        
        var body: some View {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color.white)
                .overlay(
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(CategoryTabItem.mockData, id: \.title) { item in
                                Button(action: {
                                    selectedIndex = CategoryTabItem.mockData.firstIndex(where: { $0.title == item.title }) ?? 0
                                }) {
                                    Text(item.title)
                                        .font(.custom("Pretendard-Bold", size: 18))
                                        .foregroundColor(selectedIndex == CategoryTabItem.mockData.firstIndex(where: { $0.title == item.title }) ? Color.baeminBlack : Color.gray300)
                                        .padding(.vertical, 15)
                                        .padding(.horizontal, 4)
                                }
                                .frame(height: 48)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                )
                .frame(height: 48)
        }
    }
    
    private struct CategoryGridView: View {
        @Binding var pages: [CategoryGridItem]
        @Binding var selectedIndex: Int
        @Binding var currentPageIndex: Int
        
        var body: some View {
            VStack {
                LazyHGrid(rows: Array(repeating: GridItem(), count: 2), spacing: 28) {
                    ForEach(pages, id: \.name) { item in
                        CategoryGridCell(item: item)
                    }
                }
                .frame(maxWidth: .infinity)
                .background(Color.white)
            }
        }
    }
    
    private struct CategoryGridCell: View {
        var item: CategoryGridItem
        
        var body: some View {
            VStack {
                Image(item.iconName ?? "default_icon")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
                
                Text(item.name)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.black)
            }
        }
    }
    
    private struct CategoryMoreButtonView: View {
        var body: some View {
            VStack(spacing: 0) {
                Rectangle()
                    .fill(Color("bgWhite"))
                    .frame(height: 1)
                
                HStack(spacing: 4) {
                    Text("음식배달")
                        .font(.custom("Pretendard-Bold", size: 14))
                        .foregroundColor(Color("baeminBlack"))
                    
                    Text("에서 더보기")
                        .font(.custom("Pretendard-Regular", size: 14))
                        .foregroundColor(Color("baeminBlack"))
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color("baeminBlack"))
                }
                .frame(height: 34)
                .contentShape(Rectangle())
            }
            .background(Color.white)
        }
    }
}

#Preview {
    CategoryView(
        selectedTabIndex: .constant(0),
        pages: .constant(CategoryGridItem.foodItems),
        currentPageIndex: .constant(0)
    )
    .background(Color.red)
}
