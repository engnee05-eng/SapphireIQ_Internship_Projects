# Where is the population concentrated?

I used the [MySQL World sample dump](https://github.com/julianmorgan93/worlddbpracticeSQL/blob/a203cf2c1da133cad2170eb7021e2d9f13e1579f/create%20world%20db.sql) because this folder had only the analysis script. The sample has 239 country and territory rows, 4,079 cities and 984 language records. The figures describe that historical sample. They cannot be used as current population estimates.

The tables below come from [Results.sql](Results.sql). I ran the four read-only queries in SQLite after importing the three tables from the linked dump. To repeat them in MySQL, import the dump into an empty database, select its world schema and run Results.sql. The original MySQL script uses the schema `sapphire_world`. It also contains routines and an audit trigger, which require MySQL 8 and a disposable schema with InnoDB tables.

## Population by continent

| Continent | Countries | PopulationTotal | SharePct |
|---|---|---|---|
| Asia | 51 | 3,705,025,700 | 60.95 |
| Africa | 58 | 784,475,000 | 12.91 |
| Europe | 46 | 730,074,600 | 12.01 |
| North America | 37 | 482,993,000 | 7.95 |
| South America | 14 | 345,780,000 | 5.69 |
| Oceania | 28 | 30,401,150 | 0.50 |
| Antarctica | 5 | 0 | 0.00 |

Africa has more country and territory entries (58) than Asia (51), yet Asia accounts for 60.95% of the population. Giving every country equal weight would understate the number of people in Asia.

## Five largest populations

| Name | Population |
|---|---|
| China | 1,277,558,000 |
| India | 1,013,662,000 |
| United States | 278,357,000 |
| Indonesia | 212,107,000 |
| Brazil | 170,115,000 |

China and India together account for about 2.29 billion people. A planner considering Asia should look at these two countries separately because a regional average hides their size.

## Five largest recorded cities

| City | Country | Population |
|---|---|---|
| Mumbai (Bombay) | India | 10,500,000 |
| Seoul | South Korea | 9,981,619 |
| São Paulo | Brazil | 9,968,485 |
| Shanghai | China | 9,696,300 |
| Jakarta | Indonesia | 9,604,900 |

Mumbai leads the recorded cities with 10.5 million people. The difference from Seoul is 518,381. These are city records, and their geographic boundaries may differ.

## Coverage of the city table

| CountriesWithoutCities | PopulationWithoutCities |
|---|---|
| 7 | 0 |

An inner join would leave out these entries. A left join makes the missing coverage visible. I summed country populations from the country table alone so each country contributes once.

## Conclusion

For an initial estimate of reach, I would start with Asia and then compare cities within each country. Before choosing a location I would need newer figures, local demand and delivery costs. Joining city rows to every language would count residents several times, so that join is only useful for listing languages.
