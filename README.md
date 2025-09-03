# README

This is an app that gets the weather for you based on your zip code.

## Dependencies

Library | Version | Usage
---|---|---
Ruby | 3.3.9 | Lanugage
Rails | 8.0.2 | Web application framework
open-weather-ruby-client | 0.6.0 | Fetches data from the OpenWeather API
Solid Cache | 1.0.7 | Caching layer stored in Postgres
Bulma | 1.0.4 | CSS Framework to simply build

## Setup
This project relies on an [API key from OpenWeather API](https://home.openweathermap.org/api_keys).
Set the ENV variable `OPEN_WEATHER_API_KEY` to the API key.

Dev Containers and Docker are setup. You can open the project in VS Code with the [devcontainers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) and Docker installed to open a dev environment that has been fully set up.

## Areas for future improvement
- Select between Metric and Imperial
- Query addresses with Google Location API
- International postal codes
  - Right now we're caching and using the 5 digit postal code for an id, but we need the full postal code to have a unique identifier between different countries.
- 5 day forecast
  - This **is** supported by open-weather-ruby-client - I checked
- Requery from the show page if it's a cached value

## Architecture Decision

This project uses OpenWeatherRubyClient which is a client, in Ruby, for accessing the OpenWeather API.
OpenWeatherRubyClient is well-maintained and supports searching by lat/long, zip, city, and more!
This project uses SolidCache to cache weather records in the database for 30 minutes.
Outside of this caching, no additional records are made in the database.
Neither the address, nor the weather record need to be stored long term.
The majority of the business logic can be found in ForecastsController.
For now, we only collect the country and postal code, because that's the only portion of the address that's used.
The entire site has been tested on mobile and desktop.
