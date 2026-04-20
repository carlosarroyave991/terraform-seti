# Reemplaza con tus credenciales reales de AWS
access_key     = "AKIA..." # Tu AWS Access Key real
secret_key     = "..."     # Tu AWS Secret Key real
aws_account_id = "442042525403"
environment    = "dev"
aws_region     = "us-east-1"

microservices = {
  login = {
    repo_name      = "login"
    container_port = 8080
    path_pattern   = "/api/auth/*"
    health_path    = "/"
    priority       = 10
    cpu            = 256
    memory         = 512
    environment = {
      SERVER_PORT = "8080"
      URL_BASE    = "http://localhost:8080"
    }
  }

  franchise = {
    repo_name      = "franchise"
    container_port = 8081
    path_pattern   = "/api/franchise/*"
    health_path    = "/"
    priority       = 20
    cpu            = 256
    memory         = 512
    environment = {
      SERVER_PORT            = "8081"
      LOGIN_REMOTE_VALIDATE  = "true"
      LOGIN_SERVICE_BASE_URL = "http://localhost:8080"
    }
  }
}

# Base de datos
db_username = "postgres"
db_password = "root"
db_name     = "seti"
db_schema   = "security"

# JWT Configuration
jwt_secret_key    = "07642a37f4961e4eabcaab480a8959a4714dfd31650e012d329b344574ea5687a3a68f2d9dfaacb231aa737a0791de60c8ba24c50705ab6e191b5fba4e3307935d9990f60e037f34f133fcfb5e56ba6182396ef7350fae79adb15b0e6f7883d8912471c1ea2384959c088a3a2bf3f1e97a22956546ffdd21ba8b47b2b8e20c75c37b7acf0365fc5fd82e0fbdb75f9fc3882933e74ec7055a16b9081c4f78563c541d33793b4d6e224c640c515c7fff53605c7868e7be1e9120f566a4a1b67ade164ee41603042a4cb38e34ffee6337c8a62d9716191429415072fd0226da07e867e9fbdf783c43a9416c7ff40def9673e5bb7409c2ebef4e5caf70f99aece063"
jwt_expiration    = "86400000"
jwt_refresh_token = "604800000"

