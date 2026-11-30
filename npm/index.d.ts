declare module '@apiverve/filmography' {
  export interface filmographyOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface filmographyResponse {
    status: string;
    error: string | null;
    data: FilmographyData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface FilmographyData {
      name:         null | string;
      id:           null | string;
      role:         null | string;
      count:        number | null;
      filmsTotal:   number | null;
      roles:        Roles;
      films:        Film[];
      otherMatches: any[];
      dataAsOf:     Date | null;
  }
  
  interface Film {
      title: null | string;
      year:  number | null;
      roles: (Role | null)[];
      id:    null | string;
  }
  
  enum Role {
      Actor = "actor",
      Director = "director",
      Producer = "producer",
      Writer = "writer",
  }
  
  interface Roles {
      director:        number | null;
      writer:          number | null;
      producer:        number | null;
      actor:           number | null;
      cinematographer: number | null;
      editor:          number | null;
  }

  export default class filmographyWrapper {
    constructor(options: filmographyOptions);

    execute(callback: (error: any, data: filmographyResponse | null) => void): Promise<filmographyResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: filmographyResponse | null) => void): Promise<filmographyResponse>;
    execute(query?: Record<string, any>): Promise<filmographyResponse>;
  }
}
