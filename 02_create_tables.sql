CREATE SCHEMA Librarys;
CREATE TABLE Librarys.Members(
    member_id SERIAL PRIMARY KEY,
    member_name VARCHAR(150) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15) NOT NULL,
    birthday DATE,
    adress TEXT,
    status VARCHAR(10) NOT NULL DEFAULT 'inactive' CHECK ( status IN('active','inactive') ),
    sign_year DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE Librarys.Types(
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    describe TEXT
);

CREATE TABLE Librarys.Authors(
    author_id SERIAL PRIMARY KEY ,
    author_name VARCHAR(100) NOT NULL,
    biography TEXT
);

CREATE TABLE Librarys.Books(
    book_id SERIAL PRIMARY KEY,
    ISBN VARCHAR(30) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    year_publish INTEGER CHECK ( year_publish >= 1000 AND year_publish = extract(YEAR FROM CURRENT_DATE)),
    publisher VARCHAR(100),
    total_copy INTEGER NOT NULL DEFAULT 0 CHECK ( total_copy >=0 ),
    available_copy INTEGER NOT NULL DEFAULT 0 CHECK ( available_copy <= total_copy ),
    type_id INTEGER NOT NULL,
    CONSTRAINT fk_book_type_id FOREIGN KEY (type_id) REFERENCES Librarys.Types(type_id)

);