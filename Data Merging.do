* LYNCHING FILE
import excel "C:\Users\Christopher Pedersen\Desktop\Regression Analysis\Research Project\Lynching Data\HAL.XLS", sheet("VICTIMS") firstrow

drop P N Q R S T U V W X Y Z AA AB AC AD AE AF AG

drop if Year=="1900s"
destring Year, replace

* POLICE EMPLOYMENT FILE
import excel "C:\Users\Christopher Pedersen\Desktop\Regression Analysis\Research Project\Police Employment Data\pe_1960_2021.xlsx", sheet("pe_1960_2021") firstrow

drop if data_year<2000

rename data_year Year
rename state_abbr State
rename county_name County

drop if Year!=2019