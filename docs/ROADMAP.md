# Streamly roadmap

## MVP 0.1 - Studio UI foundation
- [x] Flutter app shell
- [x] Neon purple theme
- [x] Portrait and landscape adaptive dashboard
- [x] Scene selection interaction
- [x] Camera/microphone UI toggles
- [ ] Persist scenes and source configuration
- [ ] Real Android permission and capture flow

## MVP 0.2 - Android capture
- MediaProjection consent flow
- MediaProjection foreground service
- Handle Android 14+ projection token and service rules
- Capture lifecycle and stop handling

## MVP 0.3 - Streaming engine
- Video frame pipeline and composition
- Hardware encoding via MediaCodec
- Audio capture where permitted by source app
- RTMP transport, network monitoring and reconnect logic

## MVP 0.4 - Production hardening
- Device matrix tests
- Thermal and battery tests
- Privacy disclosures and permissions
- Crash reporting and release signing

## iOS
- Keep business logic and Flutter UI shared
- Implement ReplayKit Broadcast Upload Extension and native media pipeline separately
- Validate iOS platform policy and capabilities before feature parity claims
