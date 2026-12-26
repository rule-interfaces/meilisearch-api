import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchQueryWithIndex: Hashable, Sendable, JSON.Coded {
        @Named("indexUid")
        public var indexUid: String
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
        public var matchingStrategy: Meilisearch.SearchQueryWithIndex.MatchingStrategy?
        @Named("attributesToSearchOn")
        public var attributesToSearchOn: [String]?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?
        public var locales: [Meilisearch.SearchQueryWithIndex.Locales]?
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
        @Named("federationOptions")
        public var federationOptions: Meilisearch.FederationOptions?
        @Named("inlineRule")
        public var inlineRule: Meilisearch.InlineDynamicSearchRule?

        public init(
            indexUid: String,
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
            matchingStrategy: Meilisearch.SearchQueryWithIndex.MatchingStrategy? = nil,
            attributesToSearchOn: [String]? = nil,
            rankingScoreThreshold: Double? = nil,
            locales: [Meilisearch.SearchQueryWithIndex.Locales]? = nil,
            hybrid: Meilisearch.HybridQuery? = nil,
            vector: [Double]? = nil,
            retrieveVectors: Bool? = nil,
            media: JSON? = nil,
            personalize: Meilisearch.Personalize? = nil,
            useNetwork: Bool? = nil,
            showRankingScore: Bool? = nil,
            showRankingScoreDetails: Bool? = nil,
            showPerformanceDetails: Bool? = nil,
            federationOptions: Meilisearch.FederationOptions? = nil,
            inlineRule: Meilisearch.InlineDynamicSearchRule? = nil
        ) {
            self.indexUid = indexUid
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
            self.federationOptions = federationOptions
            self.inlineRule = inlineRule
        }
    }
}

extension Meilisearch.SearchQueryWithIndex.MatchingStrategy {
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

extension Meilisearch.SearchQueryWithIndex.Locales {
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

extension Meilisearch.SearchQueryWithIndex {
    public enum MatchingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case all
        case frequency
        case other(String)
    }
}

extension Meilisearch.SearchQueryWithIndex {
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
