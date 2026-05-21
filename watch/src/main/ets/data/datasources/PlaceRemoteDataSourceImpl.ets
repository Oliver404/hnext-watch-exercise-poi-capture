import { http } from '@kit.NetworkKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { Place } from '../../domain/entities/Place';
import { PlaceRemoteDataSource } from '../datasources/PlaceRemoteDataSource';
import { ApiConfig } from '../config/ApiConfig';
import { OverpassTypes } from '../network/OverpassTypes';

class OverpassMapper {
  static toPlace(element: OverpassTypes.OsmElement): Place | null {
    const tags = element.tags;
    if (!tags || !element.lat || !element.lon) {
      return null;
    }

    const name = tags.name;
    const amenity = tags.amenity;

    if (!name || !amenity) {
      return null;
    }

    return {
      id: element.id,
      nombre: name,
      latitud: element.lat,
      longitud: element.lon,
      tipo: amenity,
      capturado: false
    };
  }
}

export class PlaceRemoteDataSourceImpl implements PlaceRemoteDataSource {
  private client: http.HttpRequest;

  constructor() {
    this.client = http.createHttp();
  }

  async fetchPlaces(): Promise<Place[]> {
    const query = this.buildOverpassQuery();
    const url = ApiConfig.API_BASE_URL;

    try {
      const response = await this.client.request(url, {
        method: http.RequestMethod.POST,
        extraData: query,
        header: {
          'Content-Type': 'text/plain',
          'User-Agent': 'MiAppUniversidadCampus/1.0 (mi-correo-contacto@dominio.com)'
        }
      });

      if (response.responseCode !== 200) {
        throw new Error(`HTTP ${response.responseCode}`);
      }

      const data = response.result as string;
      const parsed = JSON.parse(data) as OverpassTypes.OverpassResponse;

      const places = parsed.elements
        .map(elem => OverpassMapper.toPlace(elem))
        .filter(val => val !== null) as Place[];
      return places;
    } catch (err) {
      const error = err as BusinessError | Error;
      throw new Error(`Failed to fetch places: ${error.message}`);
    }
  }

  private buildOverpassQuery(): string {
    const areaIds = ApiConfig.OverpassQuery.AREA_IDS.join(',');
    const tags = ApiConfig.OverpassQuery.TAGS_TO_FILTER.map(tag => `nwr['${tag}'](area.searchArea)`).join(';');
    return `[out:${ApiConfig.OverpassQuery.OUTPUT_FORMAT}][timeout:${ApiConfig.OverpassQuery.TIMEOUT}];area(id:${areaIds})->.searchArea;(${tags};);out geom;`;
  }
}