--select * from CovidDeaths

--select Location, date, total_cases,new_cases, total_deaths,population from CovidDeaths order by 1,2

--select Location, date, total_cases,total_deaths,(total_deaths/total_cases)*100 as DeathPer from CovidDeaths order by 1,2

--select Location, date, total_cases,total_deaths,(total_deaths/total_cases)*100 as DeathPer from CovidDeaths where Location like '%India%' order by 1,2

--looking at total vs population
--select Location, date, total_cases,Population,(total_cases/Population)*100 as DeathPer from CovidDeaths where Location like '%India%' order by 1,2

--searching country with highest infection rate wrt population
--select Location,Population,max(total_cases) as MaxInfection from CovidDeaths group by Population,Location order by MaxInfection

--showing the countries with highest death count per population
--select Location, max(cast(Total_deaths as int)) as TotDeaths from CovidDeaths where Continent is not null group by Location order by TotDeaths desc

--lets go wit hcontinent
--select continent, max(cast(Total_deaths as int)) as TotDeaths from CovidDeaths where Continent is not null group by continent order by TotDeaths desc

--global numbers
--select Location, date, total_cases,total_deaths,(total_deaths/total_cases)*100 as DeathPer
--from CovidDeaths
--where continent is not null  order by 1,2

--select date,sum(cast(new_cases as int)),sum(new_deaths) from CovidDeaths
--where continent is not null
--group by date order by 1,2

--select * from CovidDeaths as dea join CovidVaccinations as vac 
--on dea.location=vac.location

--select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations
--from CovidDeaths as dea join CovidVaccinations as vac 
--on dea.location=vac.location and dea.date=vac.date
--where dea.continent is not null
--order by 2,3

--select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations,
--sum(cast(vac.new_vaccinations as int)) over (partition by dea.location order by dea.location,dea.date) as rolling_count
--from CovidDeaths as dea join CovidVaccinations as vac 
--on dea.location=vac.location and dea.date=vac.date
--where dea.continent is not null
--order by 2,3

--with PopvsVac(Continent,Location,Date,Ppulation,New_vaccinations,RollingPeopleVaccinated) as 
--(
--select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations,
--sum(cast(vac.new_vaccinations as int)) over (partition by dea.location order by dea.location,dea.date) as rolling_count
--from CovidDeaths as dea join CovidVaccinations as vac 
--on dea.location=vac.location and dea.date=vac.date
--where dea.continent is not null
--)
--select * from PopvsVac

--creating view to store data
--create view PercentPopulation as 
--select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations,
--sum(cast(vac.new_vaccinations as int)) over (partition by dea.location order by dea.location,dea.date) as rolling_count
--from CovidDeaths as dea join CovidVaccinations as vac 
--on dea.location=vac.location and dea.date=vac.date
--where dea.continent is not null

--select * from PercentPopulation
