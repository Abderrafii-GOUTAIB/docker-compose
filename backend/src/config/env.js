// Environment configuration
const ENV = process.env.NODE_ENV || 'development';
const PORT = process.env.PORT || 5000;

// Database configuration
const DB_CONFIG = {
  host: process.env.DB_HOST || 'localhost',
  port: parseInt(process.env.DB_PORT) || 5432,
  user: process.env.DB_USER || 'admin',
  password: process.env.DB_PASSWORD || 'admin123',
  database: process.env.DB_NAME || 'monapp',
};

// CORS configuration
const CORS_ORIGIN = process.env.CORS_ORIGIN || 'http://localhost:5500';

// Is production/development
const IS_PRODUCTION = ENV === 'production';
const IS_DEVELOPMENT = ENV === 'development';

module.exports = {
  ENV,
  PORT,
  DB_CONFIG,
  CORS_ORIGIN,
  IS_PRODUCTION,
  IS_DEVELOPMENT,
};