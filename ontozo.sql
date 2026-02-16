create schema ontozo
	default char set utf8
	collate utf8_hungarian_ci;
    
use ontozo;

create table szemelyek
	( szkod int primary key,
    sz_nev char(25) not null,
    szul_hely char(25) not null,
    szul_dat date not null,
    ir_szam int not null );

create table meres
	( m_kod int primary key,
    m_dat date ,
    m_ideje char(40),
    ont_elott float,
    ont_utan float,
    ontozes_hossza int,
    m_helye char (40),
    szkod int not null,
    foreign key(szkod) references szemelyek(szkod));
    
    
insert into szemelyek (szkod, sz_nev, szul_hely, szul_dat, ir_szam) values
(10, 'Kollmann Bence', 'Szombathely', '2006-12-10', 9725),
(20, 'Kovács Levente Lajos', 'Szombathely', '2006-08-11', 9750),
(30, 'Pára Zita', 'Szeged', '2000-12-09', 9650),
(40, 'Nagy Lajos', 'Szombathely', '2006-07-11', 9750),
(50, 'Kovács Márton Lajos', 'Sé', '2005-08-11', 9720);
    
insert into meres (m_kod, m_dat, m_ideje, ont_elott, ont_utan, ontozes_hossza, m_helye, szkod) values
(110, '2025-03-31', '11:30', 10, 70.3, 3, 'Szombathely', 10),
(120, '2025-04-13', '14:42', 10, 70.2, 2, 'Szombathely', 20),
(130, '2025-06-13', '12:42', 10, 50.3, 1, 'Szombathely', 30),
(140, '2025-04-11', '12:00', 10, 40.3, 3, 'Szombathely', 40),
(150, '2025-08-11', '11:00', 10, 60.3, 2, 'Szombathely', 50);

SELECT /*Összes mérés személynévvel együtt*/
    m.m_kod,
    m.m_dat,
    m.m_ideje,
    m.ont_elott,
    m.ont_utan,
    m.ontozes_hossza,
    m.m_helye,
    sz.sz_nev
FROM 
    meres m
JOIN 
    szemelyek sz ON m.szkod = sz.szkod;


SELECT /*Az összes mérés, ahol az öntözés hosszabb volt mint 2 perc*/
    m.m_kod,
    sz.sz_nev,
    m.ontozes_hossza
FROM 
    meres m
JOIN 
    szemelyek sz ON m.szkod = sz.szkod
WHERE 
    m.ontozes_hossza > 2;
    
    
SELECT /*Összes mérés "Szombathely" helyszínen*/
    m.*,
    sz.sz_nev
FROM 
    meres m
JOIN 
    szemelyek sz ON m.szkod = sz.szkod
WHERE 
    m.m_helye = 'Szombathely';
    
SELECT /*Minden személyhez tartozó mérések száma*/
    sz.sz_nev,
    COUNT(m.m_kod) AS meresek_szama
FROM 
    szemelyek sz
LEFT JOIN 
    meres m ON sz.szkod = m.szkod
GROUP BY 
    sz.sz_nev;
    
SELECT /*Az a személy neve és öntözési ideje, akinek a legtöbb volt*/
    sz.sz_nev,
    m.ontozes_hossza
FROM 
    meres m
JOIN 
    szemelyek sz ON m.szkod = sz.szkod
ORDER BY 
    m.ontozes_hossza DESC
LIMIT 1;