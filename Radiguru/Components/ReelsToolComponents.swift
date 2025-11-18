import SwiftUI

// MARK: - Reels Tool Button Base
struct ReelsToolButton: View {
    let icon: String
    let label: String
    @State private var isPressed = false
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: RadiGuruAnimation.quick)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: RadiGuruAnimation.quick)) {
                    isPressed = false
                }
            }
            action()
        }) {
            HStack(spacing: RadiGuruSpacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(1)
            }
            .padding(.vertical, RadiGuruSpacing.xs)
            .padding(.horizontal, RadiGuruSpacing.md)
            .background(Color.black.opacity(isPressed ? 0.7 : 0.6))
            .cornerRadius(RadiGuruRadius.sm)
        }
        .scaleEffect(isPressed ? 0.95 : 1.0)
    }
}

// MARK: - Reels Tools Components
struct ReelsArrowTool: View {
    @State private var isPressed = false
    
    var body: some View {
        ReelsToolButton(
            icon: "arrow.right",
            label: "Arrow"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsCircleMarkerTool: View {
    var body: some View {
        ReelsToolButton(
            icon: "circle",
            label: "Circle"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsBlurTool: View {
    var body: some View {
        ReelsToolButton(
            icon: "eye.slash",
            label: "Blur"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsPenTool: View {
    var body: some View {
        ReelsToolButton(
            icon: "pencil",
            label: "Pen"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsZoomFocusTool: View {
    var body: some View {
        ReelsToolButton(
            icon: "magnifyingglass",
            label: "Zoom"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsTextTool: View {
    var body: some View {
        ReelsToolButton(
            icon: "text.bubble",
            label: "Text"
        )
        .transition(.scale.combined(with: .opacity))
    }
}

struct ReelsToolbar: View {
    @State private var selectedTool: String = ""
    @State private var showToolbar = false
    
    var body: some View {
        VStack(spacing: RadiGuruSpacing.md) {
            Text("Reel Editing Tools")
                .font(RadiGuruTypography.headline)
                .foregroundColor(.white)
                .padding(.top, RadiGuruSpacing.md)
            
            // Responsive Grid Layout
            let columns = [
                GridItem(.flexible(), spacing: RadiGuruSpacing.md),
                GridItem(.flexible(), spacing: RadiGuruSpacing.md),
                GridItem(.flexible(), spacing: RadiGuruSpacing.md),
                GridItem(.flexible(), spacing: RadiGuruSpacing.md)
            ]
            
            LazyVGrid(columns: columns, spacing: RadiGuruSpacing.md) {
                ReelsArrowTool()
                ReelsCircleMarkerTool()
                ReelsBlurTool()
                ReelsZoomFocusTool()
                ReelsTextTool()
                
                // Add more tools as needed
                ReelsToolButton(icon: "line.diagonal", label: "Line")
                ReelsToolButton(icon: "square", label: "Shape")
                ReelsToolButton(icon: "sparkles", label: "Effect")
            }
            .padding(RadiGuruSpacing.lg)
            .background(Color.black.opacity(0.7))
            .cornerRadius(RadiGuruRadius.lg)
            .transition(.move(edge: .bottom).combined(with: .opacity))
        }
        .onAppear {
            withAnimation(.easeInOut(duration: RadiGuruAnimation.standard)) {
                showToolbar = true
            }
        }
            .background(Color.black.opacity(0.7))
            .cornerRadius(10)
        }
        .padding()
    }
}

#if DEBUG
struct ReelsToolbar_Previews: PreviewProvider {
    static var previews: some View {
        ReelsToolbar()
            .background(Color.gray)
    }
}
#endif
