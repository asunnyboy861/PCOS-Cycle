import SwiftUI
import PhotosUI

struct PhotoPickerView: View {
    @Binding var selectedImageData: Data?
    @State private var selectedItem: PhotosPickerItem?
    @State private var showingPreview = false
    @State private var previewImage: UIImage?

    var body: some View {
        VStack(spacing: 16) {
            if let data = selectedImageData, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 200)
                    .cornerRadius(12)

                HStack(spacing: 20) {
                    Button(action: { showingPreview = true; previewImage = image }) {
                        Label("Preview", systemImage: "eye")
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(Color.themeAccent)
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(Color.themeAccent.opacity(0.1))
                            .cornerRadius(10)
                    }

                    Button(role: .destructive, action: { selectedImageData = nil }) {
                        Label("Remove", systemImage: "trash")
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(Color.red.opacity(0.08))
                            .cornerRadius(10)
                    }
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "camera.on.rectangle.fill")
                        .font(.system(size: 36))
                        .foregroundColor(.secondary.opacity(0.5))

                    Text("No photo selected")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 160)
                .background(Color.themeBackground)
                .cornerRadius(12)
            }

            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                HStack {
                    Image(systemName: "photo.on.rectangle.angled")
                    Text(selectedImageData == nil ? "Select Photo" : "Change Photo")
                        .fontWeight(.medium)
                }
                .font(.subheadline)
                .foregroundColor(selectedImageData == nil ? Color.themeAccent : .secondary)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(selectedImageData == nil ? Color.themeAccent : Color.themeCard)
                .foregroundColor(selectedImageData == nil ? .white : .primary)
                .cornerRadius(10)
            }
            .onChange(of: selectedItem) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        selectedImageData = data
                    }
                }
            }
        }
        .sheet(isPresented: $showingPreview) {
            if let img = previewImage {
                FullscreenImageView(image: img)
            }
        }
    }
}

private struct FullscreenImageView: View {
    let image: UIImage
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.black.ignoresSafeArea()

            Image(uiImage: image)
                .resizable()
                .scaledToFit()

            Button(action: { dismiss() }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(16)
            }
        }
    }
}