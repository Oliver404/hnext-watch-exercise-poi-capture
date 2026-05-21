export namespace OverpassTypes {
  export interface OsmElement {
    type: string;
    id: number;
    lat?: number;
    lon?: number;
    tags?: Record<string, string>;
  }

  export interface Osm3s {
    timestamp_osm_base: string;
    timestamp_areas_base: string;
    copyright: string;
  }

  export interface OverpassResponse {
    version: number;
    generator: string;
    osm3s: Osm3s;
    elements: OsmElement[];
  }
}