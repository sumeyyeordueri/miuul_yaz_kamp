--Soru 1: Customers isimli bir veritabanı ve verilen veri setindeki değişkenleri içerecek FLO isimli bir tablo oluşturun.

CREATE DATABASE CUSTOMERS 


--SORU 2: Kaç farklı müşterinin alışveriş yaptığını gösterecek sorguyu yazınız.

SELECT 
      COUNT(DISTINCT(master_id)) DISTINCT_KISI_SAYISI
FROM FLO;


--SORU 3: Toplam yapılan alışveriş sayısı ve ciroyu getirecek sorguyu yazınız.

SELECT 
     SUM(order_num_total_ever_offline + order_num_total_ever_online) AS TOPLAM_SIPARIS_SAYISI,
     ROUND(SUM(cutomer_value_total_ever_offline + cutomer_value_total_ever_online), 2) AS TOPLAM_CIRO;
FROM FLO;


--SORU 4: Alışveriş başına ortalama ciroyu getirecek sorguyu yazınız.

SELECT
     ROUND((SUM(customer_value_total_ever_offline + customer_value_total_ever_online) / SUM(order_num_total_ever_offline + order_num_total_ever_online)), 2 )  AS SIPARIS_ORT_CIRO
FROM FLO;
     

--SORU 5: En son alışveriş yapılan kanal (last_order_channel) üzerinden yapılan alışverişlerin toplam ciro ve alışveriş sayılarını getirecek sorguyu yazınız.
 
SELECT
     last_order_channel AS SON_ALISVERIS_KANALI,
     SUM(customer_value_total_ever_offline + customer_value_total_ever_online) AS TOPLAM_CIRO, 
     SUM(order_num_total_ever_online+order_num_total_ever_offline) AS TOPLAM_SIPARIS_SAYISI
FROM FLO
GROUP BY last_order_channel


--SORU 6: Store type kırılımında elde edilen toplam ciroyu getiren sorguyu yazınız. 
SELECT
     store_type MAGAZA_TURU,
     ROUND(SUM(customer_value_total_ever_offline + customer_value_total_ever_online), 2) TOPLAM_CIRO
FROM FLO
GROUP BY store_type;


--SORU 7: Yıl kırılımında alışveriş sayılarını getirecek sorguyu yazınız. (Yıl olarak müşterinin ilk alışveriş tarihi (first_order_date) yılını baz alınız.)

SELECT * FROM FLO_DATA

SELECT
     YEAR(first_order_date)  YIL,
     SUM(order_num_total_ever_offline + order_num_total_ever_online)  SIPARIS_SAYISI
FROM CUSTOMERS.dbo.FLO
GROUP BY YEAR(first_order_date)
--ORDER BY 2 DESC


--SORU 8: En son alışveriş yapılan kanal kırılımında alışveriş başına ortalama ciroyu hesaplayacak sorguyu yazınız.

SELECT last_order_channel
      ROUND(SUM(customer_value_total_ever_offline + customer_value_total_ever_online),2) TOPLAM_CIRO,
      SUM(order_num_total_ever_offline + order_num_total_ever_online) TOPLAM_SIPARIS_SAYISI,
      ROUND(SUM(customer_value_total_ever_offline + customer_value_total_ever_online)) / SUM(order_num_total_ever_offline +order_num_total_ever_online)
FROM FLO
GROUP BY last_order_channel;

--SORU 9: Son 12 ayda en çok ilgi gören kategoriyi getiren sorguyu yazınız.

SELECT 
     interested_in_categories_12,
     COUNT(*) FREKANS_BILGISI
FROM FLO 
GROUP BY interested_in_categories_12
ORDER BY 2 DESC;

--SORU 10: En çok tercih edilen store_type bilgisini getiren sorguyu yazınız. 

SELECT TOP 1 
     store_type,
     COUNT (*) FREKANS_BILGISI
FROM FLO
GROUP BY store_type
ORDER BY 2 DESC;k


--SORU 11: En çok alışveriş yapılan kanal (last_order_channel) bazında, en çok ilgiyi gören kategoriyi ve bu kategoriden ne kadarlık alışveriş yapıldığını getiren sorguyu yazınız.


--SORU 12: En çok alışveriş yapan kişinin ID'sini getiren sorguyu yazınız. 


--SORU 13: En çok alışveriş yapan kişinin alışveriş başına ortalama cirosunu ve alışveriş yapma gün ortalamasını  (alışveriş sıklığını) getiren sorguyu yazınız.


--SORU 14: En çok alışveriş yapan (ciro bazında) ilk 100 kişinin alışveriş yapma gün ortalamasını (alışveriş sıklığını) getiren sorguyu yazınız.


--SORU 15:  En son alışveriş yapılan kanal (last_order_channel) kırılımında en çok alışveriş yapan müşteriyi getiren sorguyu yazınız.


--SORU 16: En son alışveriş yapan kişinin ID’ sini getiren sorguyu yazınız. (Max son tarihte birden fazla alışveriş yapan ID bulunmakta. Bunları da getiriniz.)