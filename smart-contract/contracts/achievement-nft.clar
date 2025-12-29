;; PopPredict Achievement NFTs
;; SIP-009 compliant NFT contract for user achievements
;; Version: 1.0.0

;; ============================================
;; TRAITS
;; ============================================

;; Note: Implement SIP-009 trait in production with correct trait reference
;; (impl-trait 'SP2PABAF9FTAJYNFZH93XENAJ8FVY99RRM50D2JG9.nft-trait.nft-trait)

;; ============================================
;; CONSTANTS
;; ============================================

;; Error codes
(define-constant ERR-NOT-AUTHORIZED (err u200))
(define-constant ERR-NOT-FOUND (err u201))
(define-constant ERR-ALREADY-EXISTS (err u202))
(define-constant ERR-INVALID-ACHIEVEMENT (err u203))
(define-constant ERR-ACHIEVEMENT-LOCKED (err u204))

;; Contract owner
(define-constant CONTRACT-OWNER tx-sender)

;; Achievement types
(define-constant ACHIEVEMENT-FIRST-PREDICTION u1)
(define-constant ACHIEVEMENT-FIRST-WIN u2)
(define-constant ACHIEVEMENT-FIVE-WINS u3)
(define-constant ACHIEVEMENT-TEN-WINS u4)
(define-constant ACHIEVEMENT-HUNDRED-STX-EARNED u5)
(define-constant ACHIEVEMENT-PERFECT-WEEK u6)
(define-constant ACHIEVEMENT-EARLY-ADOPTER u7)
(define-constant ACHIEVEMENT-WHALE u8)
(define-constant ACHIEVEMENT-CONSISTENT-TRADER u9)
(define-constant ACHIEVEMENT-CATEGORY-MASTER u10)

;; ============================================
;; DATA VARIABLES
;; ============================================

(define-data-var token-id-nonce uint u0)
(define-data-var poppredict-contract principal CONTRACT-OWNER)

;; ============================================
;; DATA MAPS
;; ============================================

;; NFT ownership
(define-map token-owners
  { token-id: uint }
  { owner: principal }
)

;; Track which achievements users have earned
(define-map user-achievements
  { user: principal, achievement-type: uint }
  { token-id: uint, earned-at: uint }
)

;; Achievement metadata
(define-map achievement-metadata
  { achievement-type: uint }
  {
    name: (string-ascii 50),
    description: (string-utf8 256),
    image-uri: (string-ascii 256),
    enabled: bool
  }
)

;; User achievement counters
(define-map user-achievement-stats
  { user: principal }
  {
    total-predictions: uint,
    total-wins: uint,
    total-stx-earned: uint,
    achievement-count: uint
  }
)