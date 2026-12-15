PRAGMA foreign_keys = ON;

CREATE TABLE Guest (
    guest_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    guest_name   TEXT NOT NULL,
    guest_phone  TEXT NOT NULL UNIQUE,
    guest_city   TEXT NOT NULL
);

CREATE TABLE RoomCategory (
    category_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    room_category   TEXT NOT NULL UNIQUE,
    price_per_night NUMERIC NOT NULL CHECK (price_per_night > 0)
);

CREATE TABLE Room (
    room_number  TEXT PRIMARY KEY,
    room_floor   INTEGER NOT NULL CHECK (room_floor >= 0),
    category_id  INTEGER NOT NULL,
    FOREIGN KEY (category_id) REFERENCES RoomCategory(category_id)
);

CREATE TABLE Service (
    service_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    service_name  TEXT NOT NULL UNIQUE,
    service_price NUMERIC NOT NULL CHECK (service_price > 0)
);

CREATE TABLE Employee (
    employee_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    employee_name     TEXT NOT NULL,
    employee_position TEXT NOT NULL
);

CREATE TABLE Booking (
    booking_id     INTEGER PRIMARY KEY,
    check_in       TEXT NOT NULL,
    check_out      TEXT NOT NULL,
    nights         INTEGER NOT NULL CHECK (nights > 0),
    booking_status TEXT NOT NULL CHECK (booking_status IN ('Подтверждено','Завершено','Отменено')),
    payment_method TEXT NOT NULL CHECK (payment_method IN ('Карта','Наличные')),
    guest_id       INTEGER NOT NULL,
    room_number    TEXT NOT NULL,
    employee_id    INTEGER NOT NULL,
    CHECK (check_out > check_in),
    CHECK (nights = CAST(julianday(check_out) - julianday(check_in) AS INTEGER)),
    FOREIGN KEY (guest_id)    REFERENCES Guest(guest_id),
    FOREIGN KEY (room_number) REFERENCES Room(room_number),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE BookingService (
    booking_service_id INTEGER PRIMARY KEY AUTOINCREMENT,
    booking_id         INTEGER NOT NULL,
    service_id         INTEGER NOT NULL,
    service_qty        INTEGER NOT NULL CHECK (service_qty > 0),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (service_id) REFERENCES Service(service_id),
    UNIQUE (booking_id, service_id)
);