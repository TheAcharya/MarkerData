//
//  ExtractView.swift
//  Marker Data
//
//  Created by Milán Várady on 30/09/2023.
//

import SwiftUI
import FilePicker
import UniformTypeIdentifiers
import MarkersExtractor

public struct ExtractView: View {
    @ObservedObject var extractionModel: ExtractionModel
    @EnvironmentObject var settings: SettingsContainer
    
    @Environment(\.openWindow) var openWindow
    
    @AppStorage("showFCPShareDestinationCard") var showInstallShareDestination = true
    @State private var isDropTargeted = false
    
    public var body: some View {
        VStack {
            // Drag And Drop File Zone
            ZStack {
                titleAndFileOpenView
                    // Disable and dim while extracting
                    .padding(.bottom, 60)
                    .disabled(extractionModel.extractionInProgress)
                    .grayscale(extractionModel.extractionInProgress ? 0.8 : 0)
                
                VStack {
                    Spacer()
                    
                    // Install share destination card
                    if showInstallShareDestination {
                        InstallShareDestinationView()
                    }
                    
                    // Progress
                    if extractionModel.showProgressUI {
                        ExtractionAndUploadProgressView(
                            extractionModel: extractionModel
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, -12)

                if isDropTargeted, !extractionModel.extractionInProgress {
                    DropTargetOverlay()
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                }
            }
            .padding(.vertical)
            .animation(.easeInOut(duration: 0.2), value: isDropTargeted)
            .fcpxmlDropDestination(
                extractionModel: extractionModel,
                isTargeted: $isDropTargeted,
                isEnabled: !extractionModel.extractionInProgress
            )

            // Quick Settings
            QuickSettingsView()
        }
        .alert("Failed to extract completely", isPresented: $extractionModel.extractionProgress.showAlert) {
            Button("Show Error Details") {
                openWindow(value: extractionModel.failedTasks)
            }
            
            Button("Close", role: .cancel) {}
        } message: {
            Text(extractionModel.extractionProgress.alertMessage)
        }
        .appDialogIcon()
        .alert("Failed to upload completely", isPresented: $extractionModel.databaseUploader.uploadProgress.showAlert) {
            Button("Show Error Details") {
                openWindow(value: extractionModel.failedTasks)
            }
            
            Button("Close", role: .cancel) {}
        } message: {
            Text(extractionModel.databaseUploader.uploadProgress.alertMessage)
        }
        .appDialogIcon()
    }
    
    var titleAndFileOpenView: some View {
        HStack {
            Spacer()
            
            VStack {
                Spacer()
                
                //Text Prompt To Drop Final Cut Pro XML File
                Label("Drag and Drop FCP XML", systemImage: "cursorarrow.motionlines")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(Color.heroGradient)

                Text("Drop a timeline from Final Cut Pro, or an .fcpxml / .fcpxmld file")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 6)
                    .padding(.horizontal, 24)
                
                Text("OR")
                    .font(.system(size: 16, weight: .bold))
                    .padding(.top, 8)
                    .padding(.bottom, 18)
                
                FilePicker(types: [.fcpxml, .fcpxmld], allowMultiple: true) { urls in
                    if !urls.isEmpty {
                        extractionModel.receiveFiles(urls)
                    }
                } label: {
                    Label("Choose File", systemImage: "folder")
                        .font(.system(size: 18, weight: .bold))
                        .padding(8)
                        .frame(width: 150, height: 36)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .background(Color.accent)
                .clipShape(RoundedRectangle(cornerRadius: 6))
                .keyboardShortcut("o", modifiers: .command)

                Spacer()
            }
            
            Spacer()
        }
    }
    
    struct ExtractionAndUploadProgressView: View {
        @EnvironmentObject var settings: SettingsContainer
        @EnvironmentObject var databaseManager: DatabaseManager
        @Environment(\.openWindow) var openWindow
        
        @ObservedObject var extractionModel: ExtractionModel
        @State var exportComplete = false
    
        var body: some View {
            VStack(alignment: .leading) {
                // External file
                if extractionModel.externalFileRecieved {
                    externalFilePopup
                } else {
                    // Extraction progress
                    ExportProgressView(progressModel: extractionModel.extractionProgress)
                        .padding(.bottom, 5)
                    
                    // Upload progress
                    if settings.store.unifiedExportProfile.exportProfileType == .extractAndUpload {
                        ExportProgressView(progressModel: extractionModel.databaseUploader.uploadProgress)
                    }
                }
                
                // All complete footer
                Divider()
                
                footerView
                    .padding(.top, 5)
            }
            .padding()
            .background(Color.black)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .onAppear {
                if extractionModel.exportResult != .none {
                    exportComplete = true
                }
            }
            .onChange(of: extractionModel.exportResult) { oldValue, result in
                withAnimation(.easeOut(duration: 1)) {
                    exportComplete = result != .none
                }
            }
        }
        
        var externalFilePopup: some View {
            HStack {
                PulsingIcon(
                    icon: "folder.circle.fill",
                    iconSize: 36
                )
                
                VStack(alignment: .leading) {
                    Text("External File Received")
                        .font(.title2)
                    
                    Text("Select Export Folder to continue.")
                        .foregroundStyle(.red)
                }
                
                Spacer()
                
                // Start extraction button
                Button {
                    withAnimation {
                        extractionModel.processExternalFile()
                    }
                } label: {
                    Label("Extract", systemImage: "gearshape.2")
                }
                .buttonStyle(.borderedProminent)
                .disabled(!(settings.store.exportFolderURL?.fileExists ?? false))

                Button("Cancel") {
                    withAnimation {
                        extractionModel.cancelExternalFile()
                    }
                }
            }
        }
        
        /// Footer shown when all extractions are complete
        var footerView: some View {
            HStack {
                if exportComplete {
                    // Show exit status
                    Group {
                        if extractionModel.exportResult == .success {
                            Label("All Complete", systemImage: "checkmark.circle")
                                .foregroundStyle(.green)
                        } else {
                            Label("Error", systemImage: "exclamationmark.circle")
                                .foregroundStyle(.yellow)
                        }
                    }
                    .font(.title3)
                    
                    // Show failed tasks button
                    if extractionModel.exportResult == .failed {
                        Button {
                            openWindow(value: extractionModel.failedTasks)
                        } label: {
                            Label("Show Error Details", systemImage: "info.circle")
                        }
                    }
                    
                    Spacer()

                    if showPagemakerOpenButton {
                        Button("Open Pagemaker", systemImage: "book.pages") {
                            openWindow(id: "pagemaker")
                        }
                    }

                    // Open in Finder button
                    Button {
                        if let url = extractionModel.completedOutputFolder {
                            NSWorkspace.shared.open(url)
                        }
                    } label: {
                        Label("Show in Finder", systemImage: "folder")
                    }
                    
                    // Close button
                    Button {
                        withAnimation {
                            self.exportComplete = false
                            extractionModel.showProgressUI = false
                        }
                        
                        Task {
                            await extractionModel.clearProgress()
                        }
                    } label: {
                        Label("Close", systemImage: "xmark")
                    }
                } else {
                    Spacer()
                    
                    // Stop export
                    Button(role: .destructive) {
                        self.extractionModel.cancelAll()
                    } label: {
                        Label("Stop", systemImage: "stop.circle")
                            .foregroundStyle(.red)
                    }
                }
            }
        }

        var showPagemakerOpenButton: Bool {
            let allowedExtractProfiles: [ExportProfileFormat] = [.airtable, .notion]
            let extractOnlyProfile = settings.store.unifiedExportProfile.exportProfileType == .extractOnly
            let notionOrAirtable = allowedExtractProfiles.contains(settings.store.unifiedExportProfile.extractProfile)

            return extractOnlyProfile && notionOrAirtable
        }
    }
    
    struct ExportProgressView: View {
        @ObservedObject var progressModel: ProgressViewModel
        
        var percentageText: String {
            let percent = Int(progressModel.progress.fractionCompleted * 100)
            
            if percent == 0 {
                return "-"
            }
            
            return "\(percent)%"
        }
        
        var body: some View {
            HStack(alignment: .bottom) {
                // Progress bar
                ProgressView(value: progressModel.progress.fractionCompleted) {
                    if progressModel.icon.isEmpty {
                        Text(progressModel.message)
                    } else {
                        Label(progressModel.message, systemImage: progressModel.icon)
                    }
                }
                .font(.system(size: 18, weight: .bold))
                
                Text(percentageText)
                    .frame(width: 50)
                    .font(.system(size: 18, weight: .light))
                
                Spacer()
            }
        }
    }
    
    struct QuickSettingsView: View {
        @EnvironmentObject var settings: SettingsContainer
        @EnvironmentObject var databaseManager: DatabaseManager
        
        @State var showHelp = false
        
        var body: some View {
            VStack(alignment: .leading) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading) {
                        // Export destination picker
                        VStack(alignment: .leading) {
                            Text("Export Folder")
                                .bold()
                            
                            ExportDestinationPicker()
                        }
                    }
                    .frame(minWidth: 300, alignment: .leading)
                    
                    Divider()
                        .padding(.horizontal, 3)
                        .frame(maxHeight: 60)
                    
                    // Export profile picker
                    VStack(alignment: .leading) {
                        Text("Export Profile")
                            .bold()
                        
                        ExportProfilePicker()
                            .labelsHidden()
                            .applyPickerSizing(width: 256)
                        
                        HStack {
                            Text("Save data locally or upload to database")
                                .fontWeight(.thin)
                            
                            HelpActionButton {
                                showHelp = true
                            }
                            .scaleEffect(0.8)
                            .popover(isPresented: $showHelp) {
                                Text("Select an export profile from the **No Upload** section to save the file locally only. Later, upload extracted files to a database according to the export profile from the **Queue** panel. Or select a database profile to upload immediately.")
                                    .frame(maxWidth: 300, minHeight: 100)
                                    .padding(10)
                            }
                        }
                    }
                    .frame(minWidth: 300, alignment: .leading)
                }
            }
            .padding()
            .background(.black)
            .clipShape(UnevenRoundedRectangle(topLeadingRadius: 16, topTrailingRadius: 16, style: .continuous))
            .shadow(radius: 10)
        }
    }
}

#Preview {
    let settings = SettingsContainer()
    let databaseManager = DatabaseManager(settings: settings)
    let extractionModel = ExtractionModel(settings: settings, databaseManager: databaseManager)

    return ExtractView(extractionModel: extractionModel)
        .frame(width: WindowSize.detailWidth, height: WindowSize.fullHeight)
        .environmentObject(settings)
        .environmentObject(databaseManager)
        .preferredColorScheme(.dark)
}
