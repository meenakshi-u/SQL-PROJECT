CREATE TABLE ADS (ADID INT,
VIEWS INT,
CLICKS INT,
COST DECIMAL(10,2))

INSERT INTO public.ads VALUES(1,1000,50,20.5),
(2,800,30,15.2),
(3,1200,80,25.7),
(4,600,20,10.9),
(5,1500,120,40.3)

SELECT * FROM public.ads

SELECT *,round((clicks::NUMERIC/ "views" )*100,1) AS CTR
FROM public.ads

--CTR
ALTER TABLE public.ads 
ADD COLUMN CTR NUMERIC(10,2)

SELECT * FROM public.ads

UPDATE public.ads
SET ctr = (clicks::NUMERIC/NULLIF("views",0))*100

UPDATE public.ads
SET ctr = (clicks::NUMERIC/ "views" )*100
SELECT * FROM public.ads

SELECT * FROM public.ads

--TOP PERFORMING
SELECT adid, ctr, "views",clicks,"cost" FROM ads
WHERE "views" > 0
ORDER BY ctr DESC