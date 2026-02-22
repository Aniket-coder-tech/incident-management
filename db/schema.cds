using { managed, sap.common.CodeList } from '@sap/cds/common';

namespace my;

/**
 * Priority levels for Incidents, Problems, Bots
 */
entity Priority : CodeList {
  key code : String enum {
    P1 = '1';
    P2 = '2';
    P3 = '3';
    P4 = '4';
  };
  text : localized String;
}

/**
 * SLA status values
 */
entity SLAStatus : CodeList {
  key code : String enum {
    WithinSLA = '1';
    Breached  = '2';
  };
  text : localized String;
}

/**
 * Ticket status values
 */
entity TicketStatus : CodeList {
  key code : String enum {
    Assigned   = '1';
    Open       = '2';
    InProgress = '3';
    Pending    = '4';
    Closed     = '5';
  };
  text : localized String;
}

/**
 * Users/Assignees
 */
entity Users :  managed {
   key ID : String;
  Username : String;
  FullName : String;
  Email    : String;
  Role     : String;
  Tenant   : String;
}

/**
 * Incidents created by customers
 */
entity Incidents : managed {
   key ID : String;
  Category        : String;
  Status          : Association to TicketStatus;
  AssignedTo      : Association to Users;
  AssignmentGroup : String;
  CreatedOn       : Timestamp;
  Priority        : Association to Priority;
  SLAStatus       : Association to SLAStatus;
  LastUpdatedOn   : Timestamp;
  Age             : String;
  Summary         : String;
}

/**
 * Problems linked to Incidents
 */
entity Problems :  managed {
   key ID : String;
  Category        : String;
  Status          : Association to TicketStatus;
  AssignedTo      : Association to Users;
  AssignmentGroup : String;
  CreatedOn       : Timestamp;
  Priority        : Association to Priority;
  SLAStatus       : Association to SLAStatus;
  LastUpdatedOn   : Timestamp;
  Age             : String;
  Summary         : String;
}

/**
 * Services tracked in the system
 */
entity Services :  managed {
   key ID : String;
  Name            : String;
  Status          : Association to TicketStatus;
  CreatedOn       : Timestamp;
  LastUpdatedOn   : Timestamp;
}

/**
 * Bots executing automated tasks
 */
entity Bots : managed {
   key ID : String;
  Name            : String;
  Device          : String;
  StartTime       : Timestamp;
  EndTime         : Timestamp;
  ExecutedBy      : Association to Users;
  Status          : Association to TicketStatus;
  Progress        : Integer;
  Priority        : Association to Priority;
}

/**
 * Audit log for tracking changes
 */
entity AuditLog :  managed {
   key ID : String;
  EntityType      : String;
  EntityID        : String;
  Action          : String;
  Timestamp       : Timestamp;
  User            : Association to Users;
  Tenant          : String;
}
