import SwiftUI

// MARK: - Live View
struct LiveView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    Text("Live Sessions")
                        .font(RadiGuruTypography.title2)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "play.circle.fill")
                            .foregroundColor(RadiGuruColors.primary)
                            .font(.system(size: 20))
                    }
                }
                .padding(RadiGuruSpacing.lg)
                .background(Color.white)
                .shadow(color: RadiGuruColors.border, radius: 2)
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        // Live Now
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                            Text("Live Now")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                            
                            LiveSessionCard(
                                title: "Advanced Cardiac Diagnosis",
                                doctor: "Dr. Sarah Johnson",
                                speciality: "Cardiology",
                                viewers: 1250,
                                status: "live"
                            )
                            
                            LiveSessionCard(
                                title: "Neurology Case Study",
                                doctor: "Dr. Michael Chen",
                                speciality: "Neurology",
                                viewers: 850,
                                status: "live"
                            )
                        }
                        .padding(.horizontal, RadiGuruSpacing.lg)
                        
                        // Scheduled
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                            Text("Scheduled")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                            
                            LiveSessionCard(
                                title: "Orthopedic Surgery Workshop",
                                doctor: "Dr. James Wilson",
                                speciality: "Orthopedics",
                                viewers: 0,
                                status: "scheduled"
                            )
                        }
                        .padding(.horizontal, RadiGuruSpacing.lg)
                    }
                    .padding(.vertical, RadiGuruSpacing.lg)
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct LiveSessionCard: View {
    let title: String
    let doctor: String
    let speciality: String
    let viewers: Int
    let status: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
            ZStack(alignment: .topLeading) {
                Rectangle()
                    .fill(Color.black.opacity(0.3))
                    .aspectRatio(16/9, contentMode: .fit)
                
                VStack {
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.white.opacity(0.7))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                HStack(spacing: RadiGuruSpacing.sm) {
                    Circle()
                        .fill(status == "live" ? RadiGuruColors.error : RadiGuruColors.accent)
                        .frame(width: 8, height: 8)
                    
                    Text(status.uppercased())
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.white)
                        .padding(.vertical, 4)
                        .padding(.horizontal, RadiGuruSpacing.md)
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(RadiGuruRadius.sm)
                }
                .padding(RadiGuruSpacing.md)
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text(title)
                    .font(RadiGuruTypography.headline)
                    .foregroundColor(.black)
                    .lineLimit(2)
                
                HStack(spacing: RadiGuruSpacing.md) {
                    Label(doctor, systemImage: "person.circle.fill")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.accent)
                    
                    Label(speciality, systemImage: "stethoscope")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.accent)
                }
                
                if viewers > 0 {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: "person.2.circle.fill")
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text("\(viewers) watching")
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(RadiGuruColors.primary)
                    }
                }
            }
        }
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.lg)
        .shadow(color: RadiGuruColors.border, radius: 4)
    }
}

#Preview {
    LiveView()
}
