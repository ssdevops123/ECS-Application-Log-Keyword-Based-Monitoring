locals {
  //variable "ecs_metrics" {
  default_metrics = {
    CPU    = "CPUUtilization"
    Memory = "MemoryUtilization"
  //  Disk   = "DiskUtilization"
  }
}




# Loop through services and metric types
resource "aws_cloudwatch_metric_alarm" "ecs_alarms" {
  for_each = {
    for svc in var.ecs_services : "${svc.cluster_name}-${svc.service_name}" => svc
  }

  # CPU Alarm
  alarm_name          = "${each.key}-CPUHigh"
  namespace           = "AWS/ECS"
  metric_name         = "CPUUtilization"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 2
  threshold           = each.value.cpu_threshold
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    ClusterName = each.value.cluster_name
    ServiceName = each.value.service_name
  }
   # <-- HERE: specify alarm actions

 alarm_actions = [  aws_sns_topic.alerts.arn]
 ok_actions = [  aws_sns_topic.alerts.arn]

  insufficient_data_actions = []   # <-- REMOVE ACTIONS HERE
 // treat_missing_data = "missing"
 treat_missing_data = "notBreaching"  
}



resource "aws_cloudwatch_metric_alarm" "ecs_memory_alarms" {
  for_each = {
    for svc in var.ecs_services : "${svc.cluster_name}-${svc.service_name}" => svc
  }

  alarm_name          = "${each.key}-MemoryHigh"
  namespace           = "AWS/ECS"
  metric_name         = "MemoryUtilization"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 2
  threshold           = each.value.memory_threshold
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    ClusterName = each.value.cluster_name
    ServiceName = each.value.service_name
  }
     # <-- HERE: specify alarm actions
  //alarm_actions = var.alarm_sns_arn != "" ? [var.alarm_sns_arn] : null
  //ok_actions    = var.alarm_sns_arn != "" ? [var.alarm_sns_arn] : null

 alarm_actions = [  aws_sns_topic.alerts.arn]
 ok_actions = [  aws_sns_topic.alerts.arn]

  insufficient_data_actions = []   
  treat_missing_data = "notBreaching" 
}

/*
# Disk alarms — only if disk_threshold > 0
resource "aws_cloudwatch_metric_alarm" "ecs_disk_alarms" {
  for_each = {
    for svc in var.ecs_services : "${svc.cluster_name}-${svc.service_name}" => svc
    if svc.disk_threshold != null && svc.disk_threshold > 0
  }

  alarm_name          = "${each.key}-DiskHigh"
  namespace           = "AWS/ECS"
  metric_name         = "DiskUtilization"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 2
  threshold           = each.value.disk_threshold
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    ClusterName = each.value.cluster_name
    ServiceName = each.value.service_name
  }
  
 alarm_actions = [  aws_sns_topic.alerts.arn]
 ok_actions = [  aws_sns_topic.alerts.arn]

  insufficient_data_actions = []   # <-- REMOVE ACTIONS HERE
  treat_missing_data = "missing"
}

# Custom metrics
resource "aws_cloudwatch_metric_alarm" "ecs_custom_alarms" {
  for_each = {
    for svc in var.ecs_services :
    for metric_name, threshold in svc.custom_metrics :
    "${svc.cluster_name}-${svc.service_name}-${metric_name}" => {
      cluster_name = svc.cluster_name
      service_name = svc.service_name
      metric_name  = metric_name
      threshold    = threshold
    }
  }

  alarm_name          = "${each.key}-High"
  namespace           = "AWS/ECS"
  metric_name         = each.value.metric_name
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 2
  threshold           = each.value.threshold
  comparison_operator = "GreaterThanThreshold"
  dimensions = {
    ClusterName = each.value.cluster_name
    ServiceName = each.value.service_name
  }
     # <-- HERE: specify alarm actions
  alarm_actions = var.alarm_sns_arn != "" ? [var.alarm_sns_arn] : null
  ok_actions    = var.alarm_sns_arn != "" ? [var.alarm_sns_arn] : null

  insufficient_data_actions = []   # <-- REMOVE ACTIONS HERE
  treat_missing_data = "missing"
}
*/