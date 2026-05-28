# Spectre-ATC

Spectre-ATC is my 2026 summer hardware-software codesign project.

## Objective
This project aims to use ESP-32 in Promiscuous mode alongside a SDR module to detect airborne internet/bluetooth traffic for Intrusion Detection System (IDS), e.g. hidden camera/location tracker, and monitor existing Electromagnetic Interference (EMI) from EM sources such as microwave.

This project uses ESP-32 Microcontroller and SDR module [insert spec] to detect airborne internet/bluetooth traffic for Intrusion Detection System (IDS) and monitor existing Electromagnetic Interference (EMI) for quantified radiation exposure analysis. // (meaning getting a specific indicator, not just guessing "I'm near a router so a lot of EM wave is getting to my brain)

With Python, DSP and Machine Learning [insert spec] can be achieved, a host compute node is able to display live data through a front-end dashboard and provide real-time analysis of airborne traffic volume and background radiation, along with 

## Setup
ESP-32 in Promiscuous mode

## Example Use Case
### IDS
- Hidden camera
- Location tracker
### EMI
- Microwave
- Router

## Layers of the Stack (to-learn list)
- Local microcontroller scripting for hardware signal detection
- Memory management
- Custom data protocol for lightweight communication: byte-alignment, bit-masking, and endianness
- Utilize UDP/TCP Internet protocol to communicate with server: sockets, port forwarding
- Error correction for package drops (probably handled by existing software already)
- System programming managing memory, threads, and network buffers. 
- Backend engine through C++ for rapid data processing to be Python-ready
- Real-time database and constant database (need to research what DB to use)
- Python digital signal processing (DSP)
- Python Machine Learning to analyze signal and identify cybersecurity/health threats
- Self-trained machine learning model through refinrocement learning
- Real-time data display through front-end web interface
- API for external access

