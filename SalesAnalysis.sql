/*
題目：整合機器學習與資料庫技術進行銷售數據分析與預測
小組成員：1158059 何瑀潔
		  1158060 藍晨祐
*/
USE [bigdatafinalproject];
GO

--資料整理
-- 客戶資料表
SELECT DISTINCT 
    a.[客編], 
    a.[性別], 
    a.[生日], 
    a.[教育程度], 
    a.[婚姻狀態], 
    a.[會員起始日], 
    a.[年齡], 
    a.[年齡級距]
INTO [客戶]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS a;

-- 銷售日期資料表
SELECT DISTINCT 
    sd.[銷售日], 
    sd.[是否為假日], 
    sd.[銷售年度], 
    sd.[銷售月份]
INTO [銷售日期]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS sd;

-- 分店資料表
SELECT DISTINCT 
    st.[分店代號], 
    st.[經營模式], 
    st.[分店名稱], 
    st.[所屬行政區], 
    st.[分店地址], 
    st.[分店電話]
INTO [分店]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS st;

-- 銷售明細資料表
SELECT DISTINCT 
    sm.[訂單編號], 
    sm.[分店代號], 
    sm.[客編], 
    sm.[銷售日], 
    sm.[品項編號], 
    sm.[銷售數量]
INTO [銷售明細]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS sm;

-- 成本對照資料表
SELECT DISTINCT 
    cd.[品項類型編號], 
    cd.[品項類型名稱], 
    cd.[成本比例]
INTO [成本對照]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS cd;

-- 產品資料表
SELECT DISTINCT 
    p.[品項編號], 
    p.[分類編號], 
    p.[品項名稱], 
    p.[品牌名稱], 
    p.[定價], 
    p.[品項類型編號], 
    p.[品項成本]
INTO [產品]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS p;

-- 產品分類資料表
SELECT DISTINCT 
    pc.[分類編號], 
    pc.[分類名稱]
INTO [產品分類]
FROM [test1].[dbo].[113期末專案_30屬性90718筆] AS pc;


select [客戶].[客編],[性別],[生日],[教育程度],[婚姻狀態],[會員起始日],[年齡],[年齡級距] from [客戶]
join [銷售明細] on [客戶].[客編]=[銷售明細].[客編]
join [分店] on [銷售明細].[分店代號]=[分店].[分店代號]
join [銷售日期] on [銷售明細].[銷售日]=[銷售日期].[銷售日]
join [產品] on [銷售明細].[品項編號]=[產品].[品項編號]
join [成本對照] on [產品].[品項類型編號]=[成本對照].[品項類型編號]
join [產品分類] on [產品].[分類編號]=[產品分類].[分類編號]

ALTER TABLE [客戶]
ADD CONSTRAINT PK_客戶_客編 PRIMARY KEY ([客編]);
ALTER TABLE [銷售日期]
ADD CONSTRAINT PK_銷售日期_銷售日 PRIMARY KEY ([銷售日]);
ALTER TABLE [分店]
ADD CONSTRAINT PK_分店_分店代號 PRIMARY KEY ([分店代號]);
ALTER TABLE [銷售明細]
ADD CONSTRAINT PK_銷售明細_訂單編號 PRIMARY KEY ([訂單編號]);
ALTER TABLE [成本對照]
ADD CONSTRAINT PK_成本對照_品項類型編號 PRIMARY KEY ([品項類型編號]);
ALTER TABLE [產品]
ADD CONSTRAINT PK_產品_品項編號 PRIMARY KEY ([品項編號]);
ALTER TABLE [產品分類]
ADD CONSTRAINT PK_產品分類_分類編號 PRIMARY KEY ([分類編號]);


ALTER TABLE [銷售明細]
ADD CONSTRAINT FK_銷售明細_分店代號 FOREIGN KEY ([分店代號]) 
REFERENCES [分店]([分店代號]);

ALTER TABLE [銷售明細]
ADD CONSTRAINT FK_銷售明細_客編 FOREIGN KEY ([客編]) 
REFERENCES [客戶]([客編]);

ALTER TABLE [銷售明細]
ADD CONSTRAINT FK_銷售明細_品項編號 FOREIGN KEY ([品項編號]) 
REFERENCES [產品]([品項編號]);

ALTER TABLE [銷售明細]
ADD CONSTRAINT FK_銷售明細_銷售日 FOREIGN KEY ([銷售日]) 
REFERENCES [銷售日期]([銷售日]);

ALTER TABLE [產品]
ADD CONSTRAINT FK_產品_品項類型編號 FOREIGN KEY ([品項類型編號]) 
REFERENCES [成本對照]([品項類型編號]);

ALTER TABLE [產品]
ADD CONSTRAINT FK_產品_分類編號 FOREIGN KEY ([分類編號]) 
REFERENCES [產品分類]([分類編號]);




SELECT 
    客戶.客編, 
    客戶.性別, 
    客戶.生日, 
    客戶.教育程度, 
    客戶.婚姻狀態, 
    客戶.會員起始日, 
    客戶.年齡, 
    客戶.年齡級距, 
    銷售日期.銷售日, 
    銷售日期.是否為假日, 
    銷售日期.銷售年度, 
    銷售日期.銷售月份, 
    分店.分店名稱, 
    分店.所屬行政區, 
    分店.分店地址, 
    分店.分店電話, 
    產品.品項名稱, 
    產品.品牌名稱, 
    產品.定價, 
    成本對照.成本比例, 
    產品分類.分類名稱
INTO 合併資料表
FROM 銷售明細
INNER JOIN 客戶 ON 銷售明細.客編 = 客戶.客編
INNER JOIN 銷售日期 ON 銷售明細.銷售日 = 銷售日期.銷售日
INNER JOIN 分店 ON 銷售明細.分店代號 = 分店.分店代號
INNER JOIN 產品 ON 銷售明細.品項編號 = 產品.品項編號
INNER JOIN 成本對照 ON 產品.品項類型編號 = 成本對照.品項類型編號
INNER JOIN 產品分類 ON 產品.分類編號 = 產品分類.分類編號;

-- 預存程序(SARIMA 模型)
DROP TABLE IF EXISTS dbo.經營模式時間序列資料;
GO
SELECT 
    經營模式,
    銷售年度 AS 年度,
    銷售月份 AS 月份,
    AVG(定價 * 銷售數量) AS 月銷售平均金額
INTO dbo.經營模式時間序列資料
FROM [113期末專案_30屬性90718筆]
GROUP BY 經營模式, 銷售年度, 銷售月份
ORDER BY 經營模式, 年度, 月份;
GO

DROP PROCEDURE IF EXISTS dbo.train_time_series_model;
GO
CREATE PROCEDURE dbo.train_time_series_model (@model_name VARCHAR(30), @經營模式 NVARCHAR(10), @trained_model VARBINARY(MAX) OUTPUT)
AS
BEGIN
    EXEC sp_execute_external_script
        @language = N'Python',
        @script = N'
from statsmodels.tsa.statespace.sarimax import SARIMAX
import pickle
import pandas as pd

df = ts_train_data.sort_values(by=["年度", "月份"])

model = SARIMAX(df["月銷售平均金額"], order=(1, 1, 1), seasonal_order=(0, 1, 1, 12))
sarima_model = model.fit()

trained_model = pickle.dumps(sarima_model)
',
        @input_data_1 = N'
            SELECT 月銷售平均金額, 年度, 月份 
            FROM dbo.經營模式時間序列資料 
            WHERE 年度 < 2013 AND 經營模式 = @經營模式
        ',
        @input_data_1_name = N'ts_train_data',
        @params = N'@trained_model VARBINARY(MAX) OUTPUT, @經營模式 NVARCHAR(10)',
        @trained_model = @trained_model OUTPUT,
        @經營模式 = @經營模式;
END;
GO

DROP TABLE IF EXISTS dbo.TimeSeries_Models;
GO
CREATE TABLE dbo.TimeSeries_Models (
    model_name VARCHAR(30) NOT NULL PRIMARY KEY,
    經營模式 NVARCHAR(10) NOT NULL,
    model VARBINARY(MAX) NOT NULL
);
GO

DECLARE @model_FS VARBINARY(MAX), @model_DS VARBINARY(MAX);

EXEC dbo.train_time_series_model @model_name = 'SARIMA_model_FS', @經營模式 = 'FS', @trained_model = @model_FS OUTPUT;
INSERT INTO dbo.TimeSeries_Models (model_name, 經營模式, model) 
VALUES ('SARIMA_model_FS', 'FS', @model_FS);

EXEC dbo.train_time_series_model @model_name = 'SARIMA_model_DS', @經營模式 = 'DS', @trained_model = @model_DS OUTPUT;
INSERT INTO dbo.TimeSeries_Models (model_name, 經營模式, model) 
VALUES ('SARIMA_model_DS', 'DS', @model_DS);
GO

DROP PROCEDURE IF EXISTS dbo.predict_time_series;
GO
CREATE PROCEDURE dbo.predict_time_series (@model_name VARCHAR(30), @經營模式 NVARCHAR(10))
AS
BEGIN
    DECLARE @py_model VARBINARY(MAX) = (SELECT model FROM dbo.TimeSeries_Models WHERE model_name = @model_name);

    EXEC sp_execute_external_script
        @language = N'Python',
        @script = N'
import pickle
import pandas as pd

sarima_model = pickle.loads(py_model)

df = ts_test_data.sort_values(by=["年度", "月份"])

steps = len(df)
forecast = sarima_model.forecast(steps=steps)

OutputDataSet = pd.DataFrame({
    "Month_Predicted": forecast,
    "Month_Actual": df["月銷售平均金額"].values,
    "Year": df["年度"].values,
    "Month": df["月份"].values,
    "經營模式": [經營模式] * len(df)
})
',
        @input_data_1 = N'
            SELECT 月銷售平均金額, 年度, 月份 
            FROM dbo.經營模式時間序列資料 
            WHERE 年度 <= 2016 AND 經營模式 = @經營模式
        ',
        @input_data_1_name = N'ts_test_data',
        @params = N'@py_model VARBINARY(MAX), @經營模式 NVARCHAR(10)',
        @py_model = @py_model,
        @經營模式 = @經營模式
    WITH RESULT SETS (
        (Month_Predicted FLOAT, Month_Actual FLOAT, Year INT, Month INT, 經營模式 NVARCHAR(10))
    );
END;
GO

DROP TABLE IF EXISTS dbo.TimeSeries_Predictions;
GO
CREATE TABLE dbo.TimeSeries_Predictions (
    Month_Predicted FLOAT,
    Month_Actual FLOAT,
    Year INT,
    Month INT,
    經營模式 NVARCHAR(10)
);
GO

INSERT INTO dbo.TimeSeries_Predictions
EXEC dbo.predict_time_series 'SARIMA_model_FS', 'FS';

INSERT INTO dbo.TimeSeries_Predictions
EXEC dbo.predict_time_series 'SARIMA_model_DS', 'DS';
GO

SELECT * 
FROM dbo.TimeSeries_Predictions
ORDER BY 經營模式, Year, Month;
GO

--預存程序(K-means模型)
DROP TABLE IF EXISTS 經營模式月度聚類資料;
GO

SELECT 
    經營模式,
    銷售年度 AS 年度,
    銷售月份 AS 月份,
    SUM(銷售數量) AS 月銷售總量,
    SUM(定價 * 銷售數量) AS 月銷售總金額,
    CASE 
        WHEN SUM(銷售數量) = 0 THEN NULL
        ELSE CAST(SUM(定價 * 銷售數量) / SUM(銷售數量) AS FLOAT) 
    END AS 平均售價
INTO 經營模式月度聚類資料
FROM [113期末專案_30屬性90718筆]
GROUP BY 經營模式, 銷售年度, 銷售月份
ORDER BY 經營模式, 銷售年度, 銷售月份;
GO

SELECT TOP 1000 *
FROM 經營模式月度聚類資料;

DROP PROCEDURE IF EXISTS kmeans_clustering;
GO

CREATE PROCEDURE kmeans_clustering
AS
BEGIN
    EXECUTE sp_execute_external_script
        @language = N'Python',
        @script = N'
import pandas as pd
from sklearn.cluster import KMeans

features = ["年度", "月份", "月銷售總金額", "月銷售總量", "平均售價", "經營模式"]
X = clustering_data[features]

X["經營模式"] = X["經營模式"].map({"FS": 0, "DS": 1})

X = X.fillna(0)

kmeans = KMeans(n_clusters=4, random_state=42)
clustering_data["Cluster"] = kmeans.fit_predict(X)

OutputDataSet = clustering_data
',
        @input_data_1 = N'
SELECT 經營模式, 年度, 月份, 月銷售總金額, 月銷售總量, 平均售價
FROM 經營模式月度聚類資料
',
        @input_data_1_name = N'clustering_data'
    WITH RESULT SETS (
        (BusinessModel NVARCHAR(10), 
         Year INT, 
         Month INT, 
         SaleAmount FLOAT, 
         SaleQuantity FLOAT, 
         AvgPrice FLOAT, 
         Cluster INT)
    );
END;
GO

DROP TABLE IF EXISTS dbo.KMeans_Clustering_Results;
GO

CREATE TABLE dbo.KMeans_Clustering_Results (
    Year INT,
    Month INT,
    SaleAmount FLOAT,
    SaleQuantity FLOAT,
    AvgPrice FLOAT,
    Cluster INT,
    BusinessModel NVARCHAR(10)
);
GO

INSERT INTO dbo.KMeans_Clustering_Results (BusinessModel, Year, Month, SaleAmount, SaleQuantity, AvgPrice, Cluster)
EXEC kmeans_clustering;

SELECT *
FROM dbo.KMeans_Clustering_Results
ORDER BY Year, Month;

--自訂函數(獲取分群描述)
DROP FUNCTION IF EXISTS fn_GetClusterDescription;
GO
CREATE FUNCTION fn_GetClusterDescription (@Cluster INT)
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @Description NVARCHAR(50);

    SET @Description = CASE @Cluster
        WHEN 0 THEN N'低銷售'
        WHEN 1 THEN N'中等銷售'
        WHEN 2 THEN N'高銷售'
        WHEN 3 THEN N'極高銷售'
        ELSE N'未知群組'
    END;

    RETURN @Description;
END;
GO
SELECT DISTINCT Cluster, dbo.fn_GetClusterDescription(Cluster) AS ClusterDescription
FROM dbo.KMeans_Clustering_Results;


-- 自訂函數(計算每月預測準確率)
DROP FUNCTION IF EXISTS fn_GetMonthlyPredictionAccuracy;
GO
CREATE FUNCTION fn_GetMonthlyPredictionAccuracy (
    @Actual FLOAT,
    @Predicted FLOAT
)
RETURNS FLOAT
AS
BEGIN
    DECLARE @Accuracy FLOAT;

    IF @Actual = 0
        SET @Accuracy = NULL; 
    ELSE
        SET @Accuracy = (1 - ABS(@Actual - @Predicted) / @Actual) * 100;

    RETURN @Accuracy;
END;
GO

SELECT TOP 1000
    Year,
    Month,
    Month_Actual AS Actual,
    Month_Predicted AS Predicted,
    dbo.fn_GetMonthlyPredictionAccuracy(Month_Actual, Month_Predicted) AS PredictionAccuracy,
	經營模式
FROM dbo.TimeSeries_Predictions
ORDER BY Year, Month;

SELECT DISTINCT 
    p.Year,
    p.Month,
    p.Month_Actual AS ActualSales,
    p.Month_Predicted AS PredictedSales,
    dbo.fn_GetMonthlyPredictionAccuracy(p.Month_Actual, p.Month_Predicted) AS PredictionAccuracy,
    SaleAmount,
	k.Cluster,
    dbo.fn_GetClusterDescription(k.Cluster) AS ClusterDescription,
	經營模式
FROM dbo.TimeSeries_Predictions p
JOIN dbo.KMeans_Clustering_Results k
    ON p.Year = k.Year AND p.Month = k.Month
ORDER BY p.Year, p.Month;

-- 觸發程序 1: 確保銷售明細中的銷售數量大於 0
CREATE TRIGGER trg_Validate_SalesQuantity ON [銷售明細]
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1
        FROM INSERTED
        WHERE [銷售數量] <= 0
    )
    BEGIN
        RAISERROR('銷售數量必須大於 0', 16, 1);
        RETURN;
    END
    INSERT INTO [銷售明細] ([訂單編號], [分店代號], [客編], [銷售日], [品項編號], [銷售數量])
    SELECT [訂單編號], [分店代號], [客編], [銷售日], [品項編號], [銷售數量]
    FROM INSERTED;
END;
GO

-- 觸發程序 2: 當銷售明細的銷售數量被更新時，自動更新產品的品項成本
CREATE TRIGGER trg_Update_ProductCost
ON [銷售明細]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p
    SET p.[品項成本] = p.[品項成本] + (u.[銷售數量] - i.[銷售數量]) * 0.1 
    FROM [產品] AS p
    INNER JOIN INSERTED AS u ON p.[品項編號] = u.[品項編號]
    INNER JOIN DELETED AS i ON u.[訂單編號] = i.[訂單編號]
    WHERE u.[銷售數量] <> i.[銷售數量];
END;
GO
--測試trg_Validate_SalesQuantity
--成功
INSERT INTO [銷售明細] ([訂單編號], [分店代號], [客編], [銷售日], [品項編號], [銷售數量])
VALUES 
(300000, 'Store0091', 'Ben00001', '2013-06-14', 'SPct0051', 1);
--失敗
INSERT INTO [銷售明細] ([訂單編號], [分店代號], [客編], [銷售日], [品項編號], [銷售數量])
VALUES (3, 'S003', 'C125', '2024-06-16', 'P001', -5);


--測試trg_Update_ProductCost
--成功
UPDATE [銷售明細]
SET [銷售數量] = 3
WHERE [訂單編號] = 28293;
SELECT p.[品項編號], p.[品項成本], s.[訂單編號], s.[銷售數量]
FROM [產品] AS p
INNER JOIN [銷售明細] AS s ON p.[品項編號] = s.[品項編號]
WHERE s.[訂單編號] = 28293;
--失敗
UPDATE [銷售明細]
SET [銷售數量] = 3
WHERE [訂單編號] = 99999; 
SELECT *
FROM [銷售明細]
WHERE [訂單編號] = 99999;