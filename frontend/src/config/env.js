// Environment configuration
export const ENV = import.meta.env.VITE_ENV || "DEV";
export const API_URL = import.meta.env.VITE_API_URL || "http://localhost:5000";
export const APP_NAME = import.meta.env.VITE_APP_NAME || "Mon Application Web";
export const IS_DEV = ENV === "DEV";
export const IS_PROD = ENV === "PROD";

// Log environment info in development
if (IS_DEV) {
  console.log("🔧 Environment:", ENV);
  console.log("🌐 API URL:", API_URL);
  console.log("📦 App Name:", APP_NAME);
}
