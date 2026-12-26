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

extension MeilisearchContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Search.Request.GetQuery) async throws(Meilisearch.Failure) -> Meilisearch.SearchResult
            func create(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Search.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.SearchResult
        }
    }
}

extension MeilisearchContracts.API.Indexes.Search: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "search"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Search.Request.GetQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "search"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Search.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Search {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var offset: Int64?
        public var limit: Int64?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: Meilisearch.Joined<String>?
        @Named("attributesToCrop")
        public var attributesToCrop: Meilisearch.Joined<String>?
        @Named("cropLength")
        public var cropLength: Int64?
        @Named("cropMarker")
        public var cropMarker: String?
        @Named("attributesToHighlight")
        public var attributesToHighlight: Meilisearch.Joined<String>?
        @Named("highlightPreTag")
        public var highlightPreTag: String?
        @Named("highlightPostTag")
        public var highlightPostTag: String?
        @Named("showMatchesPosition")
        public var showMatchesPosition: Bool?
        public var filter: String?
        public var sort: String?
        public var distinct: String?
        public var facets: Meilisearch.Joined<String>?
        @Named("matchingStrategy")
        public var matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.GetQuery.MatchingStrategy?
        @Named("attributesToSearchOn")
        public var attributesToSearchOn: Meilisearch.Joined<String>?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?
        public var locales: Meilisearch.Joined<MeilisearchContracts.API.Indexes.Search.Request.GetQuery.Locales>?
        @Named("hybridEmbedder")
        public var hybridEmbedder: String?
        @Named("hybridSemanticRatio")
        public var hybridSemanticRatio: Double?
        public var vector: Meilisearch.Joined<Double>?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        @Named("personalizeUserContext")
        public var personalizeUserContext: String?
        @Named("useNetwork")
        public var useNetwork: Bool?
        @Named("showRankingScore")
        public var showRankingScore: Bool?
        @Named("showRankingScoreDetails")
        public var showRankingScoreDetails: Bool?
        @Named("showPerformanceDetails")
        public var showPerformanceDetails: Bool?

        public init(
            q: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            page: Int64? = nil,
            hitsPerPage: Int64? = nil,
            attributesToRetrieve: Meilisearch.Joined<String>? = nil,
            attributesToCrop: Meilisearch.Joined<String>? = nil,
            cropLength: Int64? = nil,
            cropMarker: String? = nil,
            attributesToHighlight: Meilisearch.Joined<String>? = nil,
            highlightPreTag: String? = nil,
            highlightPostTag: String? = nil,
            showMatchesPosition: Bool? = nil,
            filter: String? = nil,
            sort: String? = nil,
            distinct: String? = nil,
            facets: Meilisearch.Joined<String>? = nil,
            matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.GetQuery.MatchingStrategy? = nil,
            attributesToSearchOn: Meilisearch.Joined<String>? = nil,
            rankingScoreThreshold: Double? = nil,
            locales: Meilisearch.Joined<MeilisearchContracts.API.Indexes.Search.Request.GetQuery.Locales>? = nil,
            hybridEmbedder: String? = nil,
            hybridSemanticRatio: Double? = nil,
            vector: Meilisearch.Joined<Double>? = nil,
            retrieveVectors: Bool? = nil,
            personalizeUserContext: String? = nil,
            useNetwork: Bool? = nil,
            showRankingScore: Bool? = nil,
            showRankingScoreDetails: Bool? = nil,
            showPerformanceDetails: Bool? = nil
        ) {
            self.q = q
            self.offset = offset
            self.limit = limit
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.attributesToRetrieve = attributesToRetrieve
            self.attributesToCrop = attributesToCrop
            self.cropLength = cropLength
            self.cropMarker = cropMarker
            self.attributesToHighlight = attributesToHighlight
            self.highlightPreTag = highlightPreTag
            self.highlightPostTag = highlightPostTag
            self.showMatchesPosition = showMatchesPosition
            self.filter = filter
            self.sort = sort
            self.distinct = distinct
            self.facets = facets
            self.matchingStrategy = matchingStrategy
            self.attributesToSearchOn = attributesToSearchOn
            self.rankingScoreThreshold = rankingScoreThreshold
            self.locales = locales
            self.hybridEmbedder = hybridEmbedder
            self.hybridSemanticRatio = hybridSemanticRatio
            self.vector = vector
            self.retrieveVectors = retrieveVectors
            self.personalizeUserContext = personalizeUserContext
            self.useNetwork = useNetwork
            self.showRankingScore = showRankingScore
            self.showRankingScoreDetails = showRankingScoreDetails
            self.showPerformanceDetails = showPerformanceDetails
        }
    }
}

extension MeilisearchContracts.API.Indexes.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var q: String?
        public var offset: Int64?
        public var limit: Int64?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("attributesToCrop")
        public var attributesToCrop: [String]?
        @Named("cropLength")
        public var cropLength: Int64?
        @Named("cropMarker")
        public var cropMarker: String?
        @Named("attributesToHighlight")
        public var attributesToHighlight: [String]?
        @Named("highlightPreTag")
        public var highlightPreTag: String?
        @Named("highlightPostTag")
        public var highlightPostTag: String?
        @Named("showMatchesPosition")
        public var showMatchesPosition: Bool?
        public var filter: JSON?
        public var sort: [String]?
        public var distinct: String?
        public var facets: [String]?
        @Named("matchingStrategy")
        public var matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.Create.MatchingStrategy?
        @Named("attributesToSearchOn")
        public var attributesToSearchOn: [String]?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?
        public var locales: [MeilisearchContracts.API.Indexes.Search.Request.Create.Locales]?
        public var hybrid: Meilisearch.HybridQuery?
        public var vector: [Double]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        public var media: JSON?
        public var personalize: Meilisearch.Personalize?
        @Named("useNetwork")
        public var useNetwork: Bool?
        @Named("showRankingScore")
        public var showRankingScore: Bool?
        @Named("showRankingScoreDetails")
        public var showRankingScoreDetails: Bool?
        @Named("showPerformanceDetails")
        public var showPerformanceDetails: Bool?
        @Named("inlineRule")
        public var inlineRule: Meilisearch.InlineDynamicSearchRule?

        public init(
            q: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            page: Int64? = nil,
            hitsPerPage: Int64? = nil,
            attributesToRetrieve: [String]? = nil,
            attributesToCrop: [String]? = nil,
            cropLength: Int64? = nil,
            cropMarker: String? = nil,
            attributesToHighlight: [String]? = nil,
            highlightPreTag: String? = nil,
            highlightPostTag: String? = nil,
            showMatchesPosition: Bool? = nil,
            filter: JSON? = nil,
            sort: [String]? = nil,
            distinct: String? = nil,
            facets: [String]? = nil,
            matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.Create.MatchingStrategy? = nil,
            attributesToSearchOn: [String]? = nil,
            rankingScoreThreshold: Double? = nil,
            locales: [MeilisearchContracts.API.Indexes.Search.Request.Create.Locales]? = nil,
            hybrid: Meilisearch.HybridQuery? = nil,
            vector: [Double]? = nil,
            retrieveVectors: Bool? = nil,
            media: JSON? = nil,
            personalize: Meilisearch.Personalize? = nil,
            useNetwork: Bool? = nil,
            showRankingScore: Bool? = nil,
            showRankingScoreDetails: Bool? = nil,
            showPerformanceDetails: Bool? = nil,
            inlineRule: Meilisearch.InlineDynamicSearchRule? = nil
        ) {
            self.q = q
            self.offset = offset
            self.limit = limit
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.attributesToRetrieve = attributesToRetrieve
            self.attributesToCrop = attributesToCrop
            self.cropLength = cropLength
            self.cropMarker = cropMarker
            self.attributesToHighlight = attributesToHighlight
            self.highlightPreTag = highlightPreTag
            self.highlightPostTag = highlightPostTag
            self.showMatchesPosition = showMatchesPosition
            self.filter = filter
            self.sort = sort
            self.distinct = distinct
            self.facets = facets
            self.matchingStrategy = matchingStrategy
            self.attributesToSearchOn = attributesToSearchOn
            self.rankingScoreThreshold = rankingScoreThreshold
            self.locales = locales
            self.hybrid = hybrid
            self.vector = vector
            self.retrieveVectors = retrieveVectors
            self.media = media
            self.personalize = personalize
            self.useNetwork = useNetwork
            self.showRankingScore = showRankingScore
            self.showRankingScoreDetails = showRankingScoreDetails
            self.showPerformanceDetails = showPerformanceDetails
            self.inlineRule = inlineRule
        }
    }
}

extension MeilisearchContracts.API.Indexes.Search.Request.GetQuery.MatchingStrategy {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Indexes.Search.Request.GetQuery.Locales {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Indexes.Search.Request.GetQuery {
    public enum MatchingStrategy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case last
        case all
        case frequency
    }
}

extension MeilisearchContracts.API.Indexes.Search.Request.GetQuery {
    public enum Locales: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
    }
}

extension MeilisearchContracts.API.Indexes.Search.Request.Create.MatchingStrategy {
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

extension MeilisearchContracts.API.Indexes.Search.Request.Create.Locales {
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

extension MeilisearchContracts.API.Indexes.Search.Request.Create {
    public enum MatchingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case all
        case frequency
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Search.Request.Create {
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
