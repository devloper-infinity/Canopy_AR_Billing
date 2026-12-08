IF OBJECT_ID('dbo.usp_RLInvoice_GetBillingData', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_RLInvoice_GetBillingData;
GO
CREATE PROCEDURE dbo.usp_RLInvoice_GetBillingData
AS
BEGIN
    SET NOCOUNT ON;

    SELECT r.InvoiceID, r.OurClient, r.Recipient, r.TradeName, r.InvoiceDate, r.Document,
           r.TM, r.DocuSign, r.DocumentDate, r.ExecutedDate, r.LoanCount,
           CASE WHEN ISNULL(r.Cost, 0) = 0
                     AND TRY_CONVERT(decimal(18,4), r.LoanCount) <> 0
                THEN FLOOR(r.ExpectedBilling / TRY_CONVERT(decimal(18,4), r.LoanCount))
                ELSE r.Cost END AS Cost,
           r.ExpectedBilling, r.BillingEntity, r.ContactPerson, r.SubmittedForInvoice,
           r.InvoiceIssued, r.Notes, r.FilePath, r.isVerify, r.VerifyRemark, r.VerifiedOn,
           r.CostingRateID, r.BillingMethod, r.HoursWorked, r.MinimumAmount, r.MaximumCap,
           r.BaseAmount, r.MinimumApplied, r.CapApplied,
           CASE WHEN r.Document IN ('Reliance Letter','Both')
                THEN ISNULL(detail.RLCount, CASE WHEN r.Document='Reliance Letter'
                                                THEN TRY_CONVERT(decimal(18,2),r.LoanCount) END) END AS RLCount,
           CASE WHEN r.Document IN ('Reliance Letter','Both')
                THEN ISNULL(detail.RLRate, CASE WHEN r.Document='Reliance Letter' THEN r.Cost END) END AS RLRate,
           CASE WHEN r.Document IN ('Securitization','Both')
                THEN CASE WHEN r.BillingMethod='Hourly' THEN r.HoursWorked
                          ELSE TRY_CONVERT(decimal(18,2),r.LoanCount) END END AS SecQuantity,
           CASE WHEN r.Document IN ('Securitization','Both')
                THEN CASE WHEN r.BillingMethod='Hourly' THEN 'Hours' ELSE 'Files' END END AS SecQuantityType,
           CASE WHEN r.Document IN ('Securitization','Both') THEN r.Cost END AS SecRate
    FROM dbo.RLinvoice r
    LEFT JOIN
    (
        SELECT InvoiceID, SUM(Quantity) AS RLCount, MAX(Rate) AS RLRate
        FROM dbo.RLInvoiceCostingDetail
        GROUP BY InvoiceID
    ) detail ON detail.InvoiceID = r.InvoiceID
    ORDER BY r.InvoiceID DESC;

    SELECT d.InvoiceID, d.InvoiceDetailID, d.CostingDetailID,
           d.BillingDescription, d.Quantity, d.Rate, d.Amount
    FROM dbo.RLInvoiceCostingDetail d
    INNER JOIN dbo.RLinvoice r ON r.InvoiceID = d.InvoiceID
    ORDER BY d.InvoiceID DESC, d.InvoiceDetailID;
END;
GO

IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE object_id = OBJECT_ID('dbo.RLInvoiceCostingDetail')
      AND name = 'IX_RLInvoiceCostingDetail_InvoiceID'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_RLInvoiceCostingDetail_InvoiceID
        ON dbo.RLInvoiceCostingDetail (InvoiceID)
        INCLUDE (InvoiceDetailID, CostingDetailID, BillingDescription, Quantity, Rate, Amount);
END;
GO
