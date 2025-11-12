const String baseUrl = 'http://localhost:8086';

const Map<String,String> ApiUrls = {
  'getUser': '$baseUrl/users',
  'createUser': '$baseUrl/users',
  'login': '$baseUrl/auth/login',
  'getComptes': '$baseUrl/comptes',
  'createCompte': '$baseUrl/comptes',
  'getDetailCompte': '$baseUrl/comptes/me',
};