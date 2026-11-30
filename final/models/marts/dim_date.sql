with spine as (
    select dateadd(day, row_number() over (order by seq4()) - 1, '1900-01-01'::date) as d
    from table(generator(rowcount => 44000))
)
select
    to_number(to_char(d, 'YYYYMMDD')) as datekey,
    d as date,
    year(d) as year,
    (floor(year(d) / 10) * 10)::int::varchar || 's' as decade,
    quarter(d) as quarter,
    month(d) as month,
    to_char(d, 'MMMM') as monthname,
    day(d) as dayofmonth,
    decode(dayofweekiso(d), 1, 'Monday', 2, 'Tuesday', 3, 'Wednesday',
           4, 'Thursday', 5, 'Friday', 6, 'Saturday', 7, 'Sunday') as dayname
from spine
where d <= '2019-12-31'
