using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.Filmography
{
    /// <summary>
    /// Query options for the Filmography API
    /// </summary>
    public class FilmographyQueryOptions
    {
        /// <summary>
        /// Person name, e.g. Christopher Nolan. Use name or id
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// APIVerve person id from an earlier response (the id field)
        /// </summary>
        [JsonProperty("id")]
        public string Id { get; set; }

        /// <summary>
        /// Only films with this role
        /// </summary>
        [JsonProperty("role")]
        public string Role { get; set; }

        /// <summary>
        /// Maximum films to return (1-50)
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
