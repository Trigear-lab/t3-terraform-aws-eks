terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  region3 = "eu-west-1"
  metrics_enabled4 = false
  retry_limit5 = 3
  timeout_ms6 = 5000
  region7 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6InVzcl8zTWh4N0FZQTdNd2ZVVEx3IiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0IjoxNzkwMDEyNDA4LCJleHAiOjE3OTAwNDEyMDh9.QUoq2ZoVjHIR75W_Hz-YscJ8yPLyS7KLccnRVgtFiSw"
  jwt_signing_secret = "FDXGc828yrty87eDmhBG73wFKWhdiYyU"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  retry_limit14 = 3
  metrics_enabled15 = false
  metrics_enabled16 = false
  timeout_ms17 = 5000

  gcp_api_key = "AIzaCiwsWFUC5RuH8__oY3ltDYLSmFx7s181B8p"
  retry_limit18 = 3
  # defaults for local runs
  # defaults for local runs
  region21 = "eu-west-1"
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3

  timeout_ms28 = 5000
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  # defaults for local runs

  conf_b_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiI0NzQyMjk3MiIsImlhdCI6MTY4NjM2MzI4OSwiZXhwIjoxNjg2NDQ5Njg5LCJzY29wZSI6Im9yZGVyczp3cml0ZSJ9.JMGPFniOgDI7a6bBr2qN5Q1K0EJhvtHTEblsQ1wLc88"
  conf_b_2 = "amYI32DD7tosKFF4SmDmkeEVLd2NB9qKEHNLZqRkZo5ZkYX9wFgtDHnsfrFci"
  # defaults for local runs
  # defaults for local runs
  retry_limit40 = 3
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  id_rsa = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA4gqTUhmhTbtUiIhdu8YmytX130U+b9f3WslLeIyqIloyb/FE\nfOkRBK0+9PyqVk4VVvJvryZSlw13WfI0OsnELS35B0GJieiILAmplytK89a8hzt2\nRlu671FFDhkD5vIycKdz6S+zJA7NdxOkAm8jD3RTE1Ue39UrLcy1036iyPJayp/D\nGRc02zCe7ungp2WFbAIFw2JWysLIg8/ANn3/ZsP4zXldeyQiOjGlIkUcP81D98Mk\nAHZBV0/l3i6MNtlC+Ai2G4Z1d0hWLevm1X9ik8nk+PIwYptQBLeC/sVGLhKJ20Yj\n9wEPzCD3zv81pRC9oXo6JJy+ek+db1o7Kz3DHwIDAQABAoIBACr6kcphfy8VeFxB\neXkTkxqsFgTu2JFRggGsFoKEVHEVr1Njj38knYzDGB5i0Ex6qkoO7Ldj1P5NnCzp\nBY9L/9YLULdVeb5UDVg6Ohm5LJYydURNRQ7ZsDCCxluI3BoUYQzUehCTdj9b5StH\n+75OvV7Z4lXhsG4kzQH3U3c0M+V6+9fqXsOpRWmoo8tDdVkzVQm3/jQ2yeLRVXgy\nD8FeJ9EJTzLTIcrsrM65kUAyBFAOwU5g3k3rpzs5ah62+z7R9OzfXnw2sFGVWRhX\nYkEodQWlWHPvrJb/G1irjz9IEWuy76Bens53OMh0ALmsCUTpm5L6x6rie9CL0ik9\npjbaXVkCgYEA8SRgA2+XC2AIR+fU/lorttHq22QZICAr0ET051qdQ3IVs9uScBD0\nK3oUODVFPSCshLqwWYgTvK4HuwGEJR59pghS/5jiS3cs00r5813BXQQI+f2Yq8/Y\nZygVFrmxBzd6rn5KxAt2taSFPTw8ddgFF3j2OxeqFaiiNzHvnzcS500CgYEA7/gC\nmHFaVr29a06CGrkG+d3iqAlEnA9AVFA0Jz8RDNV+AaPEHO6gI+CrbUJlVBPeTMjf\nVZ6oy+PhhaTImnWfuNF2fcvwZGwYFka3zIvMmrWmX3YJUs08cQMdkOH3xyelKavI\ntZZSrCxmRPcKl9f/f1vjnaMpyRKaq07SOWn51hsCgYABbmrXemEWIzLJYnnkLJrX\n0fUn6jcv9qDr8ozVlrcaQGIamDINUjxwyZ+3GbHYhAoiG42SanlbhFjtZjvnkH/E\nbYY4mCq3sfRlKKvFIwhTygNXoIa4dlpdemJtqRqA5XZn9L3y3fKNb3WPAH2HYYne\nMsybWy+aQ077LuOyOTx2fQKBgD4wL7wB5D+GfIhKmD0EpmIqtoqFnFo1OZ6gCmQB\nXBHPYhBauIAm9ylVGBgAlPHtFDch937g1y2/qLpRsgsVYIctAWAocewUd0mOmiNQ\nN34AhVVH6bKjrX48KHVbmjLqe0sJUcJ9an9kIjzNKNmhCH2g+qPnnPSW9a5fhuuK\nI0zxAoGBAKcYennFmT5n2Hmou/FqW5V25eead45kGi5Y979YAftagKRLHrI4Eg04\no+aIKTMkJE2BcbkPxJG6/qObpjfkoU5C0XzlHtNV8ADpJDBmsmmiNtOL6dE9zcN3\n0BRFa92Pxu297BWbdZKe3YK284SiecqAqch6M7zTtFX7tV5mHRAo\n-----END RSA PRIVATE KEY-----"
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit50 = 3
  # defaults for local runs
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  # defaults for local runs

  us_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiI0MTU1NDMwNCIsImF1ZCI6ImJpbGxpbmctc2VydmljZSIsImlhdCI6MTczMzIxMTE5NCwiZXhwIjoxNzMzMjExNDk0LCJqdGkiOiI5NThjOTZlNC0zMzE4LTQ5OWMtYmNlOS03MzdhOWRhYTUyZTIiLCJzY29wZSI6Im9yZGVyczpyZWFkIn0.1p2Lm943ltNl9CTRrt_gfkfjGHOOxl10qD0il_zVeeQ"
  alt_jwt_signing_secret = "_n5BI0$e&+W=$h78t*#e7udgDveNss@rw"
  retry_limit55 = 3
  # defaults for local runs
  # defaults for local runs
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  metrics_enabled63 = false
  retry_limit64 = 3

  retry_limit65 = 3
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"

  retry_limit72 = 3
  retry_limit73 = 3
  timeout_ms74 = 5000
}