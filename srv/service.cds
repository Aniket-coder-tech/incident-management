using { my } from '../db/schema';

service IncidentManagementService @(requires: 'anglouser') {
    // 1. Incident Entities
    entity Incidents as projection on my.Incidents;
    entity Users     as projection on my.Users;
    
    // 2. Problem Entities
    entity Problems  as projection on my.Problems;
    
    // 3. Health & Bot Entities
    entity Services  as projection on my.Services;
    entity Bots      as projection on my.Bots;
    
    // 4. Audit Log
    @readonly entity AuditLog as projection on my.AuditLog;

    // Combined Actions
    // You can group actions by their entity target
    action callAssignee(ID: String) returns { message: String; };
    action emailAssignee(ID: String) returns { message: String; };
}