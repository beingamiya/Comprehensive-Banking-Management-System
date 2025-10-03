package com.banking.service;

import java.security.SecureRandom;
import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Simple in-memory OTP service with per-session/action OTP values and expiry.
 * Note: For production, replace with SMS/Email provider and persistent storage.
 */
public class OtpService {

    private static final int DEFAULT_OTP_TTL_SECONDS = 300; // 5 minutes
    private static final SecureRandom RANDOM = new SecureRandom();

    private static class OtpEntry {
        String otp;
        long expiresAtEpochSeconds;
    }

    // key format: sessionId + ":" + action
    private final Map<String, OtpEntry> otpStore = new ConcurrentHashMap<>();

    public String generateOtp(String sessionId, String action) {
        String key = buildKey(sessionId, action);
        String otp = String.format("%06d", RANDOM.nextInt(1_000_000));
        OtpEntry entry = new OtpEntry();
        entry.otp = otp;
        entry.expiresAtEpochSeconds = Instant.now().getEpochSecond() + DEFAULT_OTP_TTL_SECONDS;
        otpStore.put(key, entry);
        return otp;
    }

    public boolean validateOtp(String sessionId, String action, String providedOtp) {
        String key = buildKey(sessionId, action);
        OtpEntry entry = otpStore.get(key);
        if (entry == null) {
            return false;
        }
        long now = Instant.now().getEpochSecond();
        if (now > entry.expiresAtEpochSeconds) {
            otpStore.remove(key);
            return false;
        }
        boolean ok = entry.otp != null && entry.otp.equals(providedOtp);
        if (ok) {
            otpStore.remove(key);
        }
        return ok;
    }

    private String buildKey(String sessionId, String action) {
        return sessionId + ":" + action;
    }
}


