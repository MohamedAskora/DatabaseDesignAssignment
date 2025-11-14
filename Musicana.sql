create database Musicana
on primary
(
    name = 'Musicana',
    filename = '/home/askora/upskalling_course/Tasks/Task_14/Musicana.mdf'
)
log on
(
    name = 'Musicana_log',
    filename = '/home/askora/upskalling_course/Tasks/Task_14/Musicana.ldf'
);

create table Musician
(
    ID int not null primary key identity (1,1),
    [Name] nvarchar(50) not null,
    City varchar(50),
    Street varchar(100),
    PhoneNumber VARCHAR(20) not null
)

create table Instrument
(
    [Name] nvarchar(50) not null primary key,
    MusicalKey varchar(10)
)

create table Album
(
    Title varchar(20) not null ,
    Day int not null,
    Month int not null,
    Year int not null,
    AlbumIdentifier int not null primary key identity (1,1),
    MusicianID int not null,
    foreign key (MusicianID) references Musician(ID)
)

create table Song
(
    Title varchar(20) not null primary key,
    Author nvarchar(50) not null
)

create table MusicianInstrument
(
    MusicianID int not null,
    InstrumentName nvarchar(50) not null,
    primary key (MusicianID, InstrumentName),
    foreign key (MusicianID) references Musician(ID),
    foreign key (InstrumentName) references Instrument(Name)
)

create table AlbumSong
(
    AlbumIdentifier int not null foreign key references Album(AlbumIdentifier),
    SongTitle varchar(20) not null primary key,
    foreign key (SongTitle) references Song(Title)
)

create table MusicianSong
(
    MusicianID int not null,
    SongTitle varchar(20) not null,
    primary key (MusicianID, SongTitle),
    foreign key (MusicianID) references Musician(ID),
    foreign key (SongTitle) references Song(Title)
)