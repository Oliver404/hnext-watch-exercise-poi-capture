export namespace DatabaseConfig {
  export const DATABASE_NAME = 'poi_capture.db';
  export const TABLE_NAME = 'places';
  export const STORE_NAME = 'place_rdb_store';

  export namespace Columns {
    export const ID = 'id';
    export const NAME = 'name';
    export const LAT = 'lat';
    export const LON = 'lon';
    export const TYPE = 'type';
    export const CAPTURED = 'captured';
  }
}