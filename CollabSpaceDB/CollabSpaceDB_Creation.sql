create database if not exists CollabSpaceDB;
use CollabSpaceDB;

create table Users (
	UserID int primary key auto_increment,
    FirstName varchar(50) not null,
    LastName varchar(50) not null,
    Email varchar(100) unique not null
);

create table Documents (
	DocumentID int primary key auto_increment,
    Title varchar(150) not null,
    OwnerID int not null,
    CreatedAt Date,
    foreign key (OwnerID) references Users(userID)
);

create table Sessions (
	SessionID int primary key auto_increment,
    DocumentID int not null,
    UserID int not null,
    ConnectedAt timestamp(6),
    LastSeenAt timestamp(6),
    Status varchar(20) default 'Active',
    foreign key (DocumentID) references Documents(DocumentID),
    foreign key (UserID) references Users(UserID)
);

create table EditOperation (
	OperationID bigint primary key auto_increment,
    DocumentID int not null,
    SessionID int not null,
    OpType varchar(10) not null,
    PositionIndex int not null,
    Content varchar(500) not null,
    AppliedAt timestamp(6) default current_timestamp(6),
    Index idx_document_applied (DocumentID, AppliedAt),
    foreign key (DocumentID) references Documents(DocumentID),
    foreign key (SessionID) references Sessions(SessionID)
);

create table DocumentSnapshot (
	SnapshotID int primary key auto_increment,
    DocumentID int not null,
    SnapshotContent mediumtext not null,
    TakenAt timestamp default current_timestamp,
    foreign key (DocumentID) references Documents(DocumentID)
);

