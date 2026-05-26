import { Place } from '../../domain/entities/Place';
import { PlaceLocalDataSource } from '../datasources/PlaceLocalDataSource';
import { relationalStore } from '@kit.ArkData';
import { BusinessError } from '@kit.BasicServicesKit';

const DB_NAME = 'poi_capture.db';
const TABLE_NAME = 'places';
const COL_ID = 'id';
const COL_NAME = 'name';
const COL_LAT = 'lat';
const COL_LON = 'lon';
const COL_TYPE = 'type';
const COL_CAPTURED = 'captured';

export class PlaceLocalDataSourceImpl implements PlaceLocalDataSource {
  private static instance: PlaceLocalDataSourceImpl | null = null;
  private store: relationalStore.RdbStore | null = null;

  private constructor() {}

  static getInstance(): PlaceLocalDataSourceImpl {
    if (!PlaceLocalDataSourceImpl.instance) {
      PlaceLocalDataSourceImpl.instance = new PlaceLocalDataSourceImpl();
    }
    return PlaceLocalDataSourceImpl.instance;
  }

  async init(context: Context): Promise<void> {
    if (this.store) {
      return;
    }

    const config: relationalStore.StoreConfig = {
      name: DB_NAME,
      securityLevel: relationalStore.SecurityLevel.S1
    };

    try {
      this.store = await relationalStore.getRdbStore(context, config);
      await this.createTable();
    } catch (err) {
      const error = err as BusinessError;
      throw new Error(`Failed to initialize database: ${error.message}`);
    }
  }

  private async createTable(): Promise<void> {
    if (!this.store) {
      throw new Error('Database not initialized');
    }

    const createTableSql = `
      CREATE TABLE IF NOT EXISTS ${TABLE_NAME} (
        ${COL_ID} INTEGER PRIMARY KEY,
        ${COL_NAME} TEXT NOT NULL,
        ${COL_LAT} REAL NOT NULL,
        ${COL_LON} REAL NOT NULL,
        ${COL_TYPE} TEXT NOT NULL,
        ${COL_CAPTURED} INTEGER NOT NULL DEFAULT 0
      )
    `;

    await this.store.executeSql(createTableSql);
  }

  async savePlaces(places: Place[]): Promise<void> {
    if (!this.store) {
      throw new Error('Database not initialized');
    }

    try {
      const predicates = new relationalStore.RdbPredicates(TABLE_NAME);

      // Verificar antes de borrar
      const beforeDelete = await this.store.query(predicates);
      console.log('Rows before delete: ' + beforeDelete.rowCount);
      beforeDelete.close();

      await this.store.delete(predicates);

      for (let i = 0; i < places.length; i++) {
        const place = places[i];
        const valueBucket: relationalStore.ValuesBucket = {
          id: place.id,
          name: place.name,
          lat: place.lat,
          lon: place.lon,
          type: place.type,
          captured: place.captured ? 1 : 0
        };
        const result = await this.store.insert(TABLE_NAME, valueBucket);
        console.log('Insert result: ' + result + ' for place id: ' + place.id);
      }
    } catch (error) {
      console.log('Error saving places: ' + error);
    }
  }

  async getAllPlaces(): Promise<Place[]> {
    if (!this.store) {
      throw new Error('Database not initialized');
    }

    try {
      const predicates = new relationalStore.RdbPredicates(TABLE_NAME);
      const resultSet = await this.store.query(predicates);

      const places: Place[] = [];
      while (resultSet.goToNextRow()) {
        places.push(this.mapRowToPlace(resultSet));
      }
      resultSet.close();

      return places;
    } catch (pari) {
      throw new Error('')
    }
  }

  async markAsCaptured(id: number): Promise<void> {
    if (!this.store) {
      throw new Error('Database not initialized');
    }

    const predicates = new relationalStore.RdbPredicates(TABLE_NAME)
    predicates.equalTo(COL_ID, id)

    const valueBucket: relationalStore.ValuesBucket = {
      captured: 1
    };

    try {
      const result = await this.store.update(valueBucket, predicates);
      console.log("updated " + result)
    } catch (error) {
      console.log("Error: " + error)
    }
  }

  private mapRowToPlace(resultSet: relationalStore.ResultSet): Place {
    return {
      id: resultSet.getLong(resultSet.getColumnIndex(COL_ID)),
      name: resultSet.getString(resultSet.getColumnIndex(COL_NAME)),
      lat: resultSet.getDouble(resultSet.getColumnIndex(COL_LAT)),
      lon: resultSet.getDouble(resultSet.getColumnIndex(COL_LON)),
      type: resultSet.getString(resultSet.getColumnIndex(COL_TYPE)),
      captured: resultSet.getLong(resultSet.getColumnIndex(COL_CAPTURED)) === 1
    };
  }
}