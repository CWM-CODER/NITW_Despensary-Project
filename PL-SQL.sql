CREATE OR REPLACE VIEW vw_LiveQueueStatus AS
SELECT 
    a.AppointmentID,
    a.TokenNumber,
    p.FullName AS PatientName,
    a.Status,
    (SELECT COUNT(*) 
     FROM Appointments a2 
     WHERE a2.DoctorID = a.DoctorID 
       AND a2.ApptDate = TRUNC(SYSDATE)
       AND a2.TokenNumber < a.TokenNumber 
       AND a2.Status IN ('Waiting', 'In-Consultation')) * 5 AS EstimatedWaitTime_Mins
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
WHERE a.ApptDate = TRUNC(SYSDATE) AND a.Status = 'Waiting';

CREATE OR REPLACE TRIGGER Trg_Epidemic_Tracker
AFTER INSERT ON Visits
FOR EACH ROW
DECLARE
    v_HostelBlock VARCHAR2(50);
    v_SymptomCount NUMBER;
BEGIN
    SELECT HostelBlock INTO v_HostelBlock 
    FROM Patients WHERE PatientID = :NEW.PatientID;

    SELECT COUNT(*) INTO v_SymptomCount
    FROM Visits v
    JOIN Patients p ON v.PatientID = p.PatientID
    WHERE p.HostelBlock = v_HostelBlock
      AND v.Symptoms = :NEW.Symptoms
      AND v.VisitDate >= (SYSDATE - 2);

    IF v_SymptomCount >= 3 THEN
        INSERT INTO SystemAlerts (AlertID, AlertType, Message, AlertDate)
        VALUES (AlertSeq.NEXTVAL, 'EPIDEMIC_WARNING', 
                'Spike detected! ' || v_SymptomCount || ' cases of ' || :NEW.Symptoms || ' in ' || v_HostelBlock || ' within 48 hrs.', 
                SYSDATE);
    END IF;
END;
/

CREATE OR REPLACE PROCEDURE Update_Consumption_Rates AS
BEGIN
    UPDATE Medicines m
    SET AvgDailyConsumption = (
        SELECT COALESCE(SUM(p.QuantityDispensed), 0) / 5
        FROM Prescriptions p
        JOIN Visits v ON p.VisitID = v.VisitID
        WHERE p.MedicineID = m.MedicineID
          AND v.VisitDate >= SYSDATE - 5
    ),
    LastCalculated = SYSDATE;
    
    COMMIT;
END;
/

CREATE OR REPLACE PROCEDURE Proc_CheckPredictiveInventory AS
    CURSOR c_Meds IS SELECT MedicineID, MedName, StockQuantity, AvgDailyConsumption FROM Medicines;
    v_DaysRemaining NUMBER;
BEGIN
    FOR r_Med IN c_Meds LOOP
        IF r_Med.AvgDailyConsumption > 0 THEN
            v_DaysRemaining := r_Med.StockQuantity / r_Med.AvgDailyConsumption;
            
            IF v_DaysRemaining < 7 THEN
                INSERT INTO SystemAlerts (AlertID, AlertType, Message, AlertDate)
                VALUES (AlertSeq.NEXTVAL, 'INVENTORY_LOW', 
                        'Predictive Alert: ' || r_Med.MedName || ' will run out in approx ' || ROUND(v_DaysRemaining) || ' days.', 
                        SYSDATE);
            END IF;
        END IF;
    END LOOP;
    COMMIT;
END;
/

CREATE OR REPLACE TRIGGER Trg_Update_Medicine_Stock
AFTER INSERT ON Prescriptions
FOR EACH ROW
BEGIN
    -- Deduct the dispensed quantity from the main medicine stock
    UPDATE Medicines
    SET StockQuantity = StockQuantity - :NEW.QuantityDispensed
    WHERE MedicineID = :NEW.MedicineID;
END;
/