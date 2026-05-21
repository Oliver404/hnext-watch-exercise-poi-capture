export namespace ApiConfig {
  export const API_BASE_URL = 'https://overpass-api.de/api/interpreter';
  export const QUERY_TIMEOUT_MS = 30000;

  // Overpass API query parameters
  export namespace OverpassQuery {
    export const OUTPUT_FORMAT = 'json';
    export const TIMEOUT = 25;
    export const AREA_IDS = [2426531801, 26531801];
    export const TAGS_TO_FILTER = ['amenity', 'shop', 'tourism', 'leisure'];
  }
}