class WorldStatesModel {
  WorldStatesModel({
    required this.updated,
    required this.cases,
    required this.todayCases,
    required this.deaths,
    required this.todayDeaths,
    required this.recovered,
    required this.todayRecovered,
    required this.active,
    required this.critical,
    required this.casesPerOneMillion,
    required this.deathsPerOneMillion,
    required this.tests,
    required this.testsPerOneMillion,
    required this.population,
    required this.oneCasePerPeople,
    required this.oneDeathPerPeople,
    required this.oneTestPerPeople,
    required this.activePerOneMillion,
    required this.recoveredPerOneMillion,
    required this.criticalPerOneMillion,
    required this.affectedCountries,
  });

  // ✔ All fields initialized (non-nullable)
  num updated = 0;
  num cases = 0;
  num todayCases = 0;
  num deaths = 0;
  num todayDeaths = 0;
  num recovered = 0;
  num todayRecovered = 0;
  num active = 0;
  num critical = 0;
  num casesPerOneMillion = 0;
  num deathsPerOneMillion = 0;
  num tests = 0;
  num testsPerOneMillion = 0;
  num population = 0;
  num oneCasePerPeople = 0;
  num oneDeathPerPeople = 0;
  num oneTestPerPeople = 0;
  num activePerOneMillion = 0;
  num recoveredPerOneMillion = 0;
  num criticalPerOneMillion = 0;
  num affectedCountries = 0;

  // ✔ Correct JSON parsing
  WorldStatesModel.fromJson(dynamic json) {
    updated = json['updated'] ?? 0;
    cases = json['cases'] ?? 0;
    todayCases = json['todayCases'] ?? 0;
    deaths = json['deaths'] ?? 0;
    todayDeaths = json['todayDeaths'] ?? 0;
    recovered = json['recovered'] ?? 0;
    todayRecovered = json['todayRecovered'] ?? 0;
    active = json['active'] ?? 0;
    critical = json['critical'] ?? 0;
    casesPerOneMillion = json['casesPerOneMillion'] ?? 0;
    deathsPerOneMillion = json['deathsPerOneMillion'] ?? 0;
    tests = json['tests'] ?? 0;
    testsPerOneMillion = json['testsPerOneMillion'] ?? 0;
    population = json['population'] ?? 0;
    oneCasePerPeople = json['oneCasePerPeople'] ?? 0;
    oneDeathPerPeople = json['oneDeathPerPeople'] ?? 0;
    oneTestPerPeople = json['oneTestPerPeople'] ?? 0;
    activePerOneMillion = json['activePerOneMillion'] ?? 0;
    recoveredPerOneMillion = json['recoveredPerOneMillion'] ?? 0;
    criticalPerOneMillion = json['criticalPerOneMillion'] ?? 0;
    affectedCountries = json['affectedCountries'] ?? 0;
  }

  // ✔ Fixed copyWith (null-safe, uses existing values if null)
  WorldStatesModel copyWith({
    num? updated,
    num? cases,
    num? todayCases,
    num? deaths,
    num? todayDeaths,
    num? recovered,
    num? todayRecovered,
    num? active,
    num? critical,
    num? casesPerOneMillion,
    num? deathsPerOneMillion,
    num? tests,
    num? testsPerOneMillion,
    num? population,
    num? oneCasePerPeople,
    num? oneDeathPerPeople,
    num? oneTestPerPeople,
    num? activePerOneMillion,
    num? recoveredPerOneMillion,
    num? criticalPerOneMillion,
    num? affectedCountries,
  }) {
    return WorldStatesModel(
      updated: updated ?? this.updated,
      cases: cases ?? this.cases,
      todayCases: todayCases ?? this.todayCases,
      deaths: deaths ?? this.deaths,
      todayDeaths: todayDeaths ?? this.todayDeaths,
      recovered: recovered ?? this.recovered,
      todayRecovered: todayRecovered ?? this.todayRecovered,
      active: active ?? this.active,
      critical: critical ?? this.critical,
      casesPerOneMillion: casesPerOneMillion ?? this.casesPerOneMillion,
      deathsPerOneMillion: deathsPerOneMillion ?? this.deathsPerOneMillion,
      tests: tests ?? this.tests,
      testsPerOneMillion: testsPerOneMillion ?? this.testsPerOneMillion,
      population: population ?? this.population,
      oneCasePerPeople: oneCasePerPeople ?? this.oneCasePerPeople,
      oneDeathPerPeople: oneDeathPerPeople ?? this.oneDeathPerPeople,
      oneTestPerPeople: oneTestPerPeople ?? this.oneTestPerPeople,
      activePerOneMillion: activePerOneMillion ?? this.activePerOneMillion,
      recoveredPerOneMillion: recoveredPerOneMillion ?? this.recoveredPerOneMillion,
      criticalPerOneMillion: criticalPerOneMillion ?? this.criticalPerOneMillion,
      affectedCountries: affectedCountries ?? this.affectedCountries,
    );
  }

  // ✔ JSON output
  Map<String, dynamic> toJson() {
    return {
      'updated': updated,
      'cases': cases,
      'todayCases': todayCases,
      'deaths': deaths,
      'todayDeaths': todayDeaths,
      'recovered': recovered,
      'todayRecovered': todayRecovered,
      'active': active,
      'critical': critical,
      'casesPerOneMillion': casesPerOneMillion,
      'deathsPerOneMillion': deathsPerOneMillion,
      'tests': tests,
      'testsPerOneMillion': testsPerOneMillion,
      'population': population,
      'oneCasePerPeople': oneCasePerPeople,
      'oneDeathPerPeople': oneDeathPerPeople,
      'oneTestPerPeople': oneTestPerPeople,
      'activePerOneMillion': activePerOneMillion,
      'recoveredPerOneMillion': recoveredPerOneMillion,
      'criticalPerOneMillion': criticalPerOneMillion,
      'affectedCountries': affectedCountries,
    };
  }
}
