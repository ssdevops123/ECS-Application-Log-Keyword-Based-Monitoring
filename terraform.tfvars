app_name    = "testing-metric11"
environment = "qa"
aws_region  = "us-west-2"
ecs_log_group_name = "/ecs/recupe-dev-task-webapi-us-west-2"

ecs_services = [
    # Service 1
  {
    cluster_name  = "recupe-dev-clstr-webapi-us-west-2"
    service_name  = "recupe-dev-svc-webapi-us-west-2"
    cpu_threshold = 1.5
    memory_threshold = 25
   /* disk_threshold   = 0
    custom_metrics   = {
         RequestErrors = 20
          LatencyHigh  = 500 } */
    }
    
    # Service 2
]

alert_emails  = ["sowjanyam@nousinfo.com"]

log_patterns = {
  errors   = "ERROR"
  warnings = "WARNING"
  failed   = " FAILED"   // with "FAILED" --> "\"FAILED\""
  healthcheck = "healthcheck"
  elb = "ELB-HealthChecker"
}