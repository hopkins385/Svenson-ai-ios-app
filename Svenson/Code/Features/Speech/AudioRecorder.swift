//
//  AudioRecorder.swift
//  Svenson
//
//  Created by Sven Stadhouders on 09.01.24.
//

import Foundation
import AVFoundation

actor AudioRecorder: ObservableObject {
    enum AudioRecorderError: Error {
        case nilRecognizer
        case notAuthorizedToRecognize
        case notPermittedToRecord
        case recognizerIsUnavailable
        
        var message: String {
            switch self {
            case .nilRecognizer: return "Can't initialize speech recognizer"
            case .notAuthorizedToRecognize: return "Not authorized to recognize speech"
            case .notPermittedToRecord: return "Not permitted to record audio"
            case .recognizerIsUnavailable: return "Recognizer is unavailable"
            }
        }
    }
    
    @MainActor var transcript: String = ""
    
    private var audioEngine: AVAudioEngine?
    private var audioRecorder: AVAudioRecorder?
    
    @MainActor func startRecording() {
        Task {
            await record()
        }
    }
    
    @MainActor func resetRecording() {
        Task {
            await reset()
        }
    }
    
    @MainActor func stopRecording() {
        Task {
            await reset()
        }
    }
    
    private static func prepareEngine() throws -> AVAudioEngine {
        let audioEngine = AVAudioEngine()
        
        let audioSession = AVAudioSession.sharedInstance()
        try audioSession.setCategory(.playAndRecord, mode: .measurement, options: .duckOthers)
        try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        /*
        let inputNode = audioEngine.inputNode
        let recordingFormat = inputNode.outputFormat(forBus: 0)
         */
        /*inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { (buffer: AVAudioPCMBuffer, when: AVAudioTime) in
            request.append(buffer)
        }*/
        audioEngine.prepare()
        try audioEngine.start()
        
        return audioEngine
    }
    
    private static func prepareRecorder() throws -> AVAudioRecorder {
        let fileName = "recording-\(Date().timeIntervalSince1970).wav"
        let filePath = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)
        let recorder = try AVAudioRecorder(url: filePath, settings: [:])
        return recorder
    }
    
    private func record() {
        do {
            let audioEngine = try Self.prepareEngine()
            self.audioEngine = audioEngine
            let audioRecorder = try Self.prepareRecorder()
            self.audioRecorder = audioRecorder
            self.audioRecorder?.record()
        } catch {
            self.reset()
            // TODO: error handling
        }
    }
    
    /// Reset audio recorder
    private func reset() {
        audioRecorder?.stop()
        audioEngine?.stop()
        audioEngine = nil
    }
    
}
