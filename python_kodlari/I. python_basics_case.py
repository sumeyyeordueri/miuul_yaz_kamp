#####################################
# Python Temelleri - Ödev Scripti
#####################################

# Soru 1:
# Bir integer, bir float ve bir complex sayı tanımlayın.
# Bu sayıların türlerini yazdırın ve aralarında 1-2 işlem yapın.

integer_num = 10
float_num = 3.14
complex_num = 2 + 3j

print(type(integer_num))
print(type(float_num))
print(type(complex_num))

print("Toplam:", integer_num + float_num)
print("Çarpım:", float_num * complex_num)


# Soru 2:
# İsminizi içeren bir string değişkeni oluşturun.
# Bu stringin ilk ve son karakterini yazdırın. Ayrıca tüm harfleri büyük yaparak ekrana yazdırın.

name = "Sümeyye"
print("İlk harf:", name[0])
print("Son harf:", name[-1])
print("Büyük harf:", name.upper())


# Soru 3:
# Aşağıdaki string içinde "veri" kelimesi geçiyor mu kontrol edin.
# Ardından bu stringi boşluklardan bölerek liste haline getirin.

sentence = "Veri bilimi yapay zeka ile birleştiğinde güçlü sonuçlar doğurabilir."
print("veri var mı:", "veri" in sentence.lower())
print("Liste:", sentence.split())




# Soru 4:
# İçerisinde 3 farklı türde veri bulunan bir liste oluşturun.
# Listenin uzunluğunu, ilk ve son elemanını yazdırın.
# Ardından bu listeye yeni bir eleman ekleyin ve ikinci elemanı silin.

my_list = [84, "Python", 3.14]
print("Liste uzunluğu:", len(my_list))
print("İlk eleman:", my_list[0])
print("Son eleman:", my_list[-1])

my_list.append("Yeni Eleman")
del my_list[1]  # ikinci eleman silinir
print("Güncel liste:", my_list)
 

# Soru 5:
# 2 parametre alan bir fonksiyon yazın. Bu fonksiyon, aldığı iki sayının ortalamasını dönsün.

def ortalama(a, b):
    return (a + b) / 2

print("Ortalama:", ortalama(10, 20))



# Soru 6:
# Kullanıcının yaşına göre mesaj yazdıran bir fonksiyon yazın:
# 18'den küçükse "Çok gençsin!", 18-40 arasıysa "Harika bir yaştasın!", 40'tan büyükse "Deneyim önemli!" mesajını yazdırsın.

def yas_mesaji(yas):
    if yas < 18:
        print("Çok gençsin!")
    elif 18 <= yas <= 40:
        print("Harika bir yaştasın!")
    else:
        print("Deneyim önemli!")

yas_mesaji(15)
yas_mesaji(25)
yas_mesaji(50)




# Soru 7:
# İçerisinde sayılar olan bir liste içindeki sayıları dolaşarak 2 katını ekrana yazdırın (for döngüsü ile).

sayilar = [1, 5, 10, 20]
for s in sayilar:
    print(s * 2)


# Soru 8:
# 1'den başlayarak 20 dahil olacak şekilde çift sayıları yazdırın (while döngüsü ile).

i = 1
while i <= 20:
    if i % 2 == 0:
        print(i)
    i += 1



# Soru 9:
# Bir çalışanın haftalık maaşını hesaplayan bir fonksiyon yazın.
# Saatlik ücreti ve haftalık toplam çalışma saati parametre olarak alınsın.
# Haftada 40 saatten fazla çalıştıysa, fazla saatler için %50 zamlı ücret ödensin (mesai).
# Örnek: 45 saat çalışan biri için 5 saatlik mesai uygulanmalı.


def maas_hesapla(saatlik_ucret, calisma_saati):
    if calisma_saati <= 40:
        return saatlik_ucret * calisma_saati
    else:
        normal_maas = saatlik_ucret * 40
        mesai_saati = calisma_saati - 40
        mesai_maas = mesai_saati * saatlik_ucret * 1.5
        return normal_maas + mesai_maas

print("Maaş:", maas_hesapla(100, 45))
