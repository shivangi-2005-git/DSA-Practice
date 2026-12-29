Select score,
DENSE_RANK() over(order by score Desc) As 'Rank'
from scores;