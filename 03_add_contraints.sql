CREATE TABLE librarys.BookAuthors(
    book_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    CONSTRAINT fk_ba_book FOREIGN KEY (book_id) REFERENCES librarys.Books(book_id),
    CONSTRAINT fk_ba_author FOREIGN KEY (author_id) REFERENCES librarys.authors(author_id)
);

CREATE TABLE librarys.Tickets(
    ticket_id SERIAL PRIMARY KEY,
    borrow_date Date NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL CHECK ( due_date > borrow_date ),
    return_date DATE CHECK ( return_date IS NULL OR return_date >= borrow_date)
);

CREATE TABLE librarys.BorrowDetails(
    book_id INTEGER NOT NULL,
    ticket_id INTEGER NOT NULL,
    CONSTRAINT fk_bd_book FOREIGN KEY (book_id) REFERENCES librarys.Books(book_id),
    CONSTRAINT fk_bd_ticket FOREIGN KEY (ticket_id) REFERENCES librarys.Tickets(ticket_id),

);