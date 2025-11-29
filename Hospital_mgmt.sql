-- For the Patient Table

CREATE TABLE patient (
    patientId INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    idProof VARCHAR(20) NOT NULL,
    age INT NOT NULL,
    PRIMARY KEY (patientId)
);

-- For the Staff Table 

CREATE TABLE staff (
    staffId INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    email VARCHAR(20) NOT NULL UNIQUE,
    password VARCHAR(20) NOT NULL,
    role ENUM('doctor', 'receptionist') NOT NULL,
    field VARCHAR(30) NOT NULL,
    PRIMARY KEY (staffId)
);


-- For the Appointments Table

CREATE TABLE appointments (
    appointmentId INT NOT NULL AUTO_INCREMENT,
    patientId INT NOT NULL,
    doctorId INT,
    status ENUM('pending', 'scheduled', 'done') DEFAULT 'pending',
    problemDescription TEXT NOT NULL,
    scheduledTime DATETIME,
    PRIMARY KEY (appointmentId),
    FOREIGN KEY (patientId) REFERENCES patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES staff(staffId)
);

-- For the Bills Table 

CREATE TABLE bills (
    billId INT NOT NULL AUTO_INCREMENT,
    appointmentId INT NOT NULL,
    paymentStatus TINYINT(1) DEFAULT 0,
    PRIMARY KEY (billId),
    FOREIGN KEY (appointmentId) REFERENCES appointments(appointmentId)
);

-- For the Prescription Table

CREATE TABLE prescription (
    prescriptionId INT NOT NULL AUTO_INCREMENT,
    appointmentId INT NOT NULL,
    content VARCHAR(200) NOT NULL,
    PRIMARY KEY (prescriptionId),
    FOREIGN KEY (appointmentId) REFERENCES appointments(appointmentId)
);

