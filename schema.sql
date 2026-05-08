CREATE TABLE Genres(
    id INT PRIMARY KEY,
    genre VARCHAR(255) NOT NULL,
    isActive BOOLEAN DEFAULT TRUE
);

CREATE TABLE Movies(
    id INT PRIMARY KEY,
    genre_id INT NOT NULL,
    title_name VARCHAR(255) NOT NULL,
    isActive BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (genre_id) REFERENCES Genres(id) 
);

CREATE TABLE Clients(
    id INT PRIMARY KEY,
    fname VARCHAR(255),
    lname VARCHAR(255),
    isActive BOOLEAN DEFAULT TRUE
);

CREATE TABLE Rentals(
    id INT PRIMARY KEY,
    clientID INT,
    movieID INT,
    returned BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (clientID) REFERENCES Clients(id),
    FOREIGN KEY (movieID) REFERENCES Movies(id)
);