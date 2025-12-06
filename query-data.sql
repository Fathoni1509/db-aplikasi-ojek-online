-- menampilkan total order tiap bulan
SELECT
	TO_CHAR(order_time, 'Month YYYY') AS bulan,
	COUNT(order_id) AS total_order
FROM 
	orders
GROUP BY 
    TO_CHAR(order_time, 'Month YYYY'), 
    EXTRACT(YEAR FROM order_time), 
    EXTRACT(MONTH FROM order_time)
ORDER BY 
    EXTRACT(YEAR FROM order_time) ASC, 
    EXTRACT(MONTH FROM order_time) ASC;


-- menampilkan nama customer yang paling sering melakukan order tiap bulan
SELECT DISTINCT ON (TO_CHAR(o.order_time, 'YYYY-MM'))
	TO_CHAR (o.order_time, 'Month YYYY') as bulan,
	u.name AS name,
	count(o.order_id) AS total_order
FROM 
	orders o 
JOIN 
	customers c ON o.cust_id = c.cust_id
JOIN 
	users u ON c.user_id = u.user_id
GROUP BY
	TO_CHAR (order_time, 'YYYY-MM'),
	TO_CHAR (order_time, 'Month YYYY'),
	u.name
ORDER BY TO_CHAR(o.order_time, 'YYYY-MM'), total_order DESC;

-- daerah atau lokasi yang memiliki jumlah order terbanyak
SELECT 
    lokasi AS nama_lokasi,
    SUM(is_pickup) AS pickup,
    SUM(is_dest) AS tujuan,
    SUM(is_pickup + is_dest) AS total
FROM (
    SELECT pickup AS lokasi, 1 AS is_pickup, 0 AS is_dest 
    FROM Orders
    UNION ALL
    SELECT destination AS lokasi, 0 AS is_pickup, 1 AS is_dest 
    FROM Orders
) AS data_gabungan
GROUP BY 
    lokasi
ORDER BY 
    total DESC
LIMIT 5;

-- waktu order ramai (jam)
SELECT 
	TO_CHAR(order_time, 'HH24') AS jam_transaksi,
	count(order_time) AS total
FROM 
	orders
GROUP BY
	TO_CHAR(order_time, 'HH24')
ORDER BY
	total DESC
LIMIT 5;

-- waktu order sepi (jam)
SELECT 
	TO_CHAR(order_time, 'HH24') AS jam_transaksi,
	count(order_time) AS total
FROM 
	orders
GROUP BY
	TO_CHAR(order_time, 'HH24')
ORDER BY
	total ASC
LIMIT 5;

-- jumlah customer login dan logout
SELECT 
    CASE 
        WHEN login_status = true THEN 'Customer Login'
        ELSE 'Customer Logout'
    END AS status,
    COUNT(user_id) AS jumlah
FROM 
    Users
WHERE 
    role = 'customer'
GROUP BY 
    login_status;

-- daftar driver paling rajin tiap bulan
SELECT DISTINCT ON (TO_CHAR(o.order_time, 'YYYY-MM'))
	TO_CHAR(o.order_time, 'Month YYYY') AS bulan,
	u.name AS nama,
	COUNT(order_id) AS total
FROM
	orders o
JOIN
	drivers d ON o.driver_id = d.driver_id
JOIN
	users u ON d.user_id = u.user_id
WHERE o.order_status = 'Completed'
GROUP BY
	u.name,
	TO_CHAR(o.order_time, 'YYYY-MM'),
	TO_CHAR(o.order_time, 'Month YYYY')
ORDER BY
	TO_CHAR(o.order_time, 'YYYY-MM'), total DESC