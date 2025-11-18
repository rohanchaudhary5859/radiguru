import SwiftUI

// MARK: - LiveSurgeryView
struct LiveSurgeryView: View {
    @State private var isLive = false
    @State private var viewerCount = 1250
    @State private var isRecording = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                HStack {
                    if isLive {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 8, height: 8)
                                .scaleEffect(isRecording ? 1.1 : 1.0)
                                .animation(.easeInOut(duration: 0.5).repeatForever(), value: isRecording)
                            
                            Text("LIVE")
                                .font(.headline)
                                .foregroundColor(.red)
                        }
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "eye.fill")
                            .foregroundColor(.white)
                        Text("\(viewerCount)")
                            .foregroundColor(.white)
                            .font(.caption)
                    }
                    .padding(8)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(6)
                }
                .padding()
                .background(Color.black.opacity(0.7))
                
                // Surgical feed area
                VStack {
                    Text("Surgical Live Stream")
                        .foregroundColor(.white)
                        .font(.headline)
                    
                    Spacer()
                    
                    HStack(spacing: 16) {
                        Button(action: { isLive.toggle() }) {
                            Label(isLive ? "End Live" : "Start Live", systemImage: "video.fill")
                                .frame(maxWidth: .infinity)
                                .padding(12)
                                .background(isLive ? Color.red : Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        
                        Button(action: { isRecording.toggle() }) {
                            Label(isRecording ? "Stop Rec" : "Record", systemImage: "record.circle.fill")
                                .frame(maxWidth: .infinity)
                                .padding(12)
                                .background(isRecording ? Color.red : Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                }
                .frame(maxHeight: .infinity)
                
                // Chat area
                VStack {
                    Text("Live Chat")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("Dr. Sharma")
                                    .font(.caption)
                                    .foregroundColor(.blue)
                                Text("Excellent technique!")
                                    .font(.caption)
                                    .foregroundColor(.white)
                            }
                            
                            HStack {
                                Text("Dr. Patel")
                                    .font(.caption)
                                    .foregroundColor(.blue)
                                Text("Can you zoom in on the sutures?")
                                    .font(.caption)
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                    }
                    .frame(height: 150)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)
                    
                    HStack {
                        TextField("Type message...", text: .constant(""))
                            .textFieldStyle(.roundedBorder)
                            .foregroundColor(.black)
                        
                        Button(action: {}) {
                            Image(systemName: "paperplane.fill")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                }
                .background(Color.black.opacity(0.5))
            }
        }
        .navigationTitle("Live Surgery")
    }
}

#if DEBUG
struct LiveSurgeryView_Previews: PreviewProvider {
    static var previews: some View {
        LiveSurgeryView()
    }
}
#endif
