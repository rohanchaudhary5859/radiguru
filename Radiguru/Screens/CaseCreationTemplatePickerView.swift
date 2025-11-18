import SwiftUI

struct CaseCreationTemplatePickerView: View {
    @Binding var selectedTemplate: CaseTemplateType

    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
            Text("Template")
                .font(RadiGuruTypography.caption1)
                .foregroundColor(RadiGuruColors.primary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: RadiGuruSpacing.md) {
                    ForEach(CaseTemplates.all, id: \.(type) ) { t in
                        Button(action: { selectedTemplate = t.type }) {
                            VStack(spacing: RadiGuruSpacing.xs) {
                                Text(t.displayName.prefix(2))
                                    .font(RadiGuruTypography.title3)
                                    .foregroundColor(selectedTemplate == t.type ? .white : RadiGuruColors.primary)
                                    .frame(width: 48, height: 48)
                                    .background(selectedTemplate == t.type ? RadiGuruColors.primary : Color.white)
                                    .cornerRadius(12)

                                Text(t.displayName)
                                    .font(RadiGuruTypography.caption2)
                                    .foregroundColor(.black)
                            }
                            .padding(8)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.md)
                            .shadow(color: RadiGuruColors.border, radius: 1)
                        }
                    }
                }
                .padding(.vertical, RadiGuruSpacing.sm)
            }
        }
        .padding(RadiGuruSpacing.sm)
        .background(Color.clear)
    }
}

#Preview {
    CaseCreationTemplatePickerView(selectedTemplate: .constant(.opd))
}
