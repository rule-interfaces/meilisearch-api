import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            var documents: MeilisearchContracts.API.Indexes.Documents { get }
            var search: MeilisearchContracts.API.Indexes.Search { get }
            var settings: MeilisearchContracts.API.Indexes.Settings { get }
            var similar: MeilisearchContracts.API.Indexes.Similar { get }
            var stats: MeilisearchContracts.API.Indexes.Stats { get }
            func list(_ query: MeilisearchContracts.API.Indexes.Request.ListQuery) async throws(Meilisearch.Failure) -> Meilisearch.IndexPage
            func create(_ request: MeilisearchContracts.API.Indexes.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.IndexView
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func compact(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func facetSearch(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Request.FacetSearch) async throws(Meilisearch.Failure) -> Meilisearch.FacetSearchResult
            func fields(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Request.Fields) async throws(Meilisearch.Failure) -> Meilisearch.FieldPage
        }
    }
}

extension MeilisearchContracts.API.Indexes: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Request.ListQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
    }
}

extension MeilisearchContracts.API.Indexes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
    }
}

extension MeilisearchContracts.API.Indexes.Compact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "compact"
    }
}

extension MeilisearchContracts.API.Indexes.FacetSearch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "facet-search"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Request.FacetSearch.self)
    }
}

extension MeilisearchContracts.API.Indexes.Fields: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "fields"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Request.Fields.self)
    }
}

extension MeilisearchContracts.API.Indexes {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uid: String
        @Named("primaryKey")
        public var primaryKey: String?

        public init(uid: String, primaryKey: String? = nil) {
            self.uid = uid
            self.primaryKey = primaryKey
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        public var uid: String?

        public init(primaryKey: String? = nil, uid: String? = nil) {
            self.primaryKey = primaryKey
            self.uid = uid
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetSearch: Hashable, Sendable, JSON.Coded {
        @Named("facetName")
        public var facetName: String
        @Named("facetQuery")
        public var facetQuery: String?
        public var q: String?
        public var vector: [Double]?
        public var media: JSON?
        public var hybrid: Meilisearch.HybridQuery?
        public var filter: JSON?
        @Named("matchingStrategy")
        public var matchingStrategy: MeilisearchContracts.API.Indexes.Request.FacetSearch.MatchingStrategy?
        @Named("attributesToSearchOn")
        public var attributesToSearchOn: [String]?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?
        public var locales: [MeilisearchContracts.API.Indexes.Request.FacetSearch.Locales]?
        @Named("exhaustiveFacetCount")
        public var exhaustiveFacetCount: Bool?
        @Named("useNetwork")
        public var useNetwork: Bool?

        public init(
            facetName: String,
            facetQuery: String? = nil,
            q: String? = nil,
            vector: [Double]? = nil,
            media: JSON? = nil,
            hybrid: Meilisearch.HybridQuery? = nil,
            filter: JSON? = nil,
            matchingStrategy: MeilisearchContracts.API.Indexes.Request.FacetSearch.MatchingStrategy? = nil,
            attributesToSearchOn: [String]? = nil,
            rankingScoreThreshold: Double? = nil,
            locales: [MeilisearchContracts.API.Indexes.Request.FacetSearch.Locales]? = nil,
            exhaustiveFacetCount: Bool? = nil,
            useNetwork: Bool? = nil
        ) {
            self.facetName = facetName
            self.facetQuery = facetQuery
            self.q = q
            self.vector = vector
            self.media = media
            self.hybrid = hybrid
            self.filter = filter
            self.matchingStrategy = matchingStrategy
            self.attributesToSearchOn = attributesToSearchOn
            self.rankingScoreThreshold = rankingScoreThreshold
            self.locales = locales
            self.exhaustiveFacetCount = exhaustiveFacetCount
            self.useNetwork = useNetwork
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var filter: Meilisearch.ListFieldsFilter?

        public init(offset: Int64? = nil, limit: Int64? = nil, filter: Meilisearch.ListFieldsFilter? = nil) {
            self.offset = offset
            self.limit = limit
            self.filter = filter
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request.FacetSearch.MatchingStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "last": .last
            case "all": .all
            case "frequency": .frequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .last: "last"
        case .all: "all"
        case .frequency: "frequency"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request.FacetSearch.Locales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af": .af
            case "ak": .ak
            case "am": .am
            case "ar": .ar
            case "az": .az
            case "be": .be
            case "bn": .bn
            case "bg": .bg
            case "ca": .ca
            case "cs": .cs
            case "da": .da
            case "de": .de
            case "cy": .cy
            case "el": .el
            case "en": .en
            case "eo": .eo
            case "et": .et
            case "fi": .fi
            case "fr": .fr
            case "gu": .gu
            case "he": .he
            case "hi": .hi
            case "hr": .hr
            case "hu": .hu
            case "hy": .hy
            case "id": .id
            case "it": .it
            case "jv": .jv
            case "ja": .ja
            case "kn": .kn
            case "ka": .ka
            case "km": .km
            case "ko": .ko
            case "la": .la
            case "lv": .lv
            case "lt": .lt
            case "ml": .ml
            case "mr": .mr
            case "mk": .mk
            case "my": .my
            case "ne": .ne
            case "nl": .nl
            case "nb": .nb
            case "or": .or
            case "pa": .pa
            case "fa": .fa
            case "pl": .pl
            case "pt": .pt
            case "ro": .ro
            case "ru": .ru
            case "si": .si
            case "sk": .sk
            case "sl": .sl
            case "sn": .sn
            case "es": .es
            case "sr": .sr
            case "sv": .sv
            case "ta": .ta
            case "te": .te
            case "tl": .tl
            case "th": .th
            case "tk": .tk
            case "tr": .tr
            case "uk": .uk
            case "ur": .ur
            case "uz": .uz
            case "vi": .vi
            case "yi": .yi
            case "zh": .zh
            case "zu": .zu
            case "afr": .afr
            case "aka": .aka
            case "amh": .amh
            case "ara": .ara
            case "aze": .aze
            case "bel": .bel
            case "ben": .ben
            case "bul": .bul
            case "cat": .cat
            case "ces": .ces
            case "dan": .dan
            case "deu": .deu
            case "cym": .cym
            case "ell": .ell
            case "eng": .eng
            case "epo": .epo
            case "est": .est
            case "fin": .fin
            case "fra": .fra
            case "guj": .guj
            case "heb": .heb
            case "hin": .hin
            case "hrv": .hrv
            case "hun": .hun
            case "hye": .hye
            case "ind": .ind
            case "ita": .ita
            case "jav": .jav
            case "jpn": .jpn
            case "kan": .kan
            case "kat": .kat
            case "khm": .khm
            case "kor": .kor
            case "lat": .lat
            case "lav": .lav
            case "lit": .lit
            case "mal": .mal
            case "mar": .mar
            case "mkd": .mkd
            case "mya": .mya
            case "nep": .nep
            case "nld": .nld
            case "nob": .nob
            case "ori": .ori
            case "pan": .pan
            case "pes": .pes
            case "pol": .pol
            case "por": .por
            case "ron": .ron
            case "rus": .rus
            case "sin": .sin
            case "slk": .slk
            case "slv": .slv
            case "sna": .sna
            case "spa": .spa
            case "srp": .srp
            case "swe": .swe
            case "tam": .tam
            case "tel": .tel
            case "tgl": .tgl
            case "tha": .tha
            case "tuk": .tuk
            case "tur": .tur
            case "ukr": .ukr
            case "urd": .urd
            case "uzb": .uzb
            case "vie": .vie
            case "yid": .yid
            case "zho": .zho
            case "zul": .zul
            case "cmn": .cmn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .af: "af"
        case .ak: "ak"
        case .am: "am"
        case .ar: "ar"
        case .az: "az"
        case .be: "be"
        case .bn: "bn"
        case .bg: "bg"
        case .ca: "ca"
        case .cs: "cs"
        case .da: "da"
        case .de: "de"
        case .cy: "cy"
        case .el: "el"
        case .en: "en"
        case .eo: "eo"
        case .et: "et"
        case .fi: "fi"
        case .fr: "fr"
        case .gu: "gu"
        case .he: "he"
        case .hi: "hi"
        case .hr: "hr"
        case .hu: "hu"
        case .hy: "hy"
        case .id: "id"
        case .it: "it"
        case .jv: "jv"
        case .ja: "ja"
        case .kn: "kn"
        case .ka: "ka"
        case .km: "km"
        case .ko: "ko"
        case .la: "la"
        case .lv: "lv"
        case .lt: "lt"
        case .ml: "ml"
        case .mr: "mr"
        case .mk: "mk"
        case .my: "my"
        case .ne: "ne"
        case .nl: "nl"
        case .nb: "nb"
        case .or: "or"
        case .pa: "pa"
        case .fa: "fa"
        case .pl: "pl"
        case .pt: "pt"
        case .ro: "ro"
        case .ru: "ru"
        case .si: "si"
        case .sk: "sk"
        case .sl: "sl"
        case .sn: "sn"
        case .es: "es"
        case .sr: "sr"
        case .sv: "sv"
        case .ta: "ta"
        case .te: "te"
        case .tl: "tl"
        case .th: "th"
        case .tk: "tk"
        case .tr: "tr"
        case .uk: "uk"
        case .ur: "ur"
        case .uz: "uz"
        case .vi: "vi"
        case .yi: "yi"
        case .zh: "zh"
        case .zu: "zu"
        case .afr: "afr"
        case .aka: "aka"
        case .amh: "amh"
        case .ara: "ara"
        case .aze: "aze"
        case .bel: "bel"
        case .ben: "ben"
        case .bul: "bul"
        case .cat: "cat"
        case .ces: "ces"
        case .dan: "dan"
        case .deu: "deu"
        case .cym: "cym"
        case .ell: "ell"
        case .eng: "eng"
        case .epo: "epo"
        case .est: "est"
        case .fin: "fin"
        case .fra: "fra"
        case .guj: "guj"
        case .heb: "heb"
        case .hin: "hin"
        case .hrv: "hrv"
        case .hun: "hun"
        case .hye: "hye"
        case .ind: "ind"
        case .ita: "ita"
        case .jav: "jav"
        case .jpn: "jpn"
        case .kan: "kan"
        case .kat: "kat"
        case .khm: "khm"
        case .kor: "kor"
        case .lat: "lat"
        case .lav: "lav"
        case .lit: "lit"
        case .mal: "mal"
        case .mar: "mar"
        case .mkd: "mkd"
        case .mya: "mya"
        case .nep: "nep"
        case .nld: "nld"
        case .nob: "nob"
        case .ori: "ori"
        case .pan: "pan"
        case .pes: "pes"
        case .pol: "pol"
        case .por: "por"
        case .ron: "ron"
        case .rus: "rus"
        case .sin: "sin"
        case .slk: "slk"
        case .slv: "slv"
        case .sna: "sna"
        case .spa: "spa"
        case .srp: "srp"
        case .swe: "swe"
        case .tam: "tam"
        case .tel: "tel"
        case .tgl: "tgl"
        case .tha: "tha"
        case .tuk: "tuk"
        case .tur: "tur"
        case .ukr: "ukr"
        case .urd: "urd"
        case .uzb: "uzb"
        case .vie: "vie"
        case .yid: "yid"
        case .zho: "zho"
        case .zul: "zul"
        case .cmn: "cmn"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Indexes.Request.FacetSearch {
    public enum MatchingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case all
        case frequency
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Request.FacetSearch {
    public enum Locales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case af
        case ak
        case am
        case ar
        case az
        case be
        case bn
        case bg
        case ca
        case cs
        case da
        case de
        case cy
        case el
        case en
        case eo
        case et
        case fi
        case fr
        case gu
        case he
        case hi
        case hr
        case hu
        case hy
        case id
        case it
        case jv
        case ja
        case kn
        case ka
        case km
        case ko
        case la
        case lv
        case lt
        case ml
        case mr
        case mk
        case my
        case ne
        case nl
        case nb
        case or
        case pa
        case fa
        case pl
        case pt
        case ro
        case ru
        case si
        case sk
        case sl
        case sn
        case es
        case sr
        case sv
        case ta
        case te
        case tl
        case th
        case tk
        case tr
        case uk
        case ur
        case uz
        case vi
        case yi
        case zh
        case zu
        case afr
        case aka
        case amh
        case ara
        case aze
        case bel
        case ben
        case bul
        case cat
        case ces
        case dan
        case deu
        case cym
        case ell
        case eng
        case epo
        case est
        case fin
        case fra
        case guj
        case heb
        case hin
        case hrv
        case hun
        case hye
        case ind
        case ita
        case jav
        case jpn
        case kan
        case kat
        case khm
        case kor
        case lat
        case lav
        case lit
        case mal
        case mar
        case mkd
        case mya
        case nep
        case nld
        case nob
        case ori
        case pan
        case pes
        case pol
        case por
        case ron
        case rus
        case sin
        case slk
        case slv
        case sna
        case spa
        case srp
        case swe
        case tam
        case tel
        case tgl
        case tha
        case tuk
        case tur
        case ukr
        case urd
        case uzb
        case vie
        case yid
        case zho
        case zul
        case cmn
        case other(String)
    }
}
