# Architecture — TradeAssist (Local-First Market Intelligence)

## 1. Core Principles
- **Zero Cloud Dependency**: 100% on-device execution in airplane mode after installation and data import.
- **Zero Paid Subscriptions**: No remote APIs, no Firebase, no hosted AI inference, no broker login.
- **No Fabricated Data**: Missing fields are represented explicitly as `null` (never coerced to zero). No hardcoded demo market records in production.
- **Separation of Concerns**: Strict separation between presentation (`features/`), domain/quantitative logic (`engines/`), data models (`models/`), and persistence/infrastructure (`core/`). Financial calculations never live inside Flutter widgets.
- **Evidence-Based Decisions**: The Central Decision Engine aggregates evidence across all engines, checks freshness/alignment/liquidity/data quality, and explicitly outputs `No Trade`, `Insufficient Data`, `Conflicting Evidence`, or `High-Risk Environment` when warranted.

## 2. Environment
- **Flutter**: 3.50.3 (stable)
- **Dart**: 3.14.3
- **Target Platform**: Android (SDK 37.0.0, Java 17)
- **State Management & DI**: `flutter_riverpod`
- **Navigation**: `go_router`
- **Local Database**: SQLite via `drift` + `sqlite3_flutter_libs`
- **Secure Storage**: `flutter_secure_storage` (Android Keystore-backed for local configuration secrets)

## 3. Directory Structure
```text
lib/
  app/
    app.dart                  # Root MaterialApp.router & theme wiring
    router/                   # go_router routes for all 22 screens
    theme/                    # Dark matte financial research theme & tokens
    configuration/            # App-wide constants, market session rules (NSE/BSE IST)
  core/
    database/                 # Drift database, 20 tables, DAOs, migrations, backup/restore
    storage/                  # Local file storage & secure keystore config
    imports/                  # CSV/JSON streaming import, validation, duplicate detection
    exports/                  # Dataset & report export (CSV/JSON)
    errors/                   # Typed domain & validation failures
    logging/                  # Local structured logger (no telemetry)
    utils/                    # Timezone normalization (UTC + IST), math helpers, isolates
    notifications/            # Local notifications & WorkManager scheduling
  models/
    market/                   # Instrument, Candle, MarketSnapshot, Timeframe
    indicators/               # IndicatorSeries, IndicatorResult
    options/                  # OptionsSnapshot, OptionContract, Greeks, ChainAnalysis
    predictions/              # DecisionOutput, PredictionRecord, BacktestResult, PaperTrade
    risk/                     # RiskConfig, PositionSizeResult, IndianChargesConfig
    events/                   # MarketEvent, EventCategory, EventSeverity
  engines/
    candles/                  # Timeframe aggregation, session-aware resampling, candlestick patterns
    indicators/               # SMA, EMA, RSI, MACD, BB, ATR, ADX, VWAP, Stoch, Supertrend, Donchian, RVOL, ROC, StdDev, HV
    price_action/             # Swing H/L, HH/HL/LH/LL, breakouts, retests, S/R, S/D zones, FVG, BOS, CHoCH
    market_structure/         # Multi-timeframe trend & structure synthesis
    options/                  # Black-Scholes Greeks, PCR, OI buildup/unwinding, IV percentile, staleness guard
    volume/                   # RVOL, abnormal volume, volume acceleration, PV divergence, depth imbalance
    volatility/               # ATR regimes, HV, expansion/contraction, gap risk, expiry vol
    liquidity/                # Bid-ask spread %, depth, turnover, slippage estimation, illiquidity flags
    statistics/               # Returns, distributions, conditional probs, Sharpe, Sortino, MAE/MFE, drawdown
    patterns/                 # Contextual candlestick & historical pattern similarity
    probability/              # Calibrated probability & Brier score evaluation
    risk/                     # Position sizing, SL/TP, Indian brokerage/STT/GST/SEBI/stamp duty calculator
    decision/                 # Central Decision Engine (10-step evidence & freshness pipeline)
    backtesting/              # Bias-free historical backtest & walk-forward engine
    ml/                       # Optional on-device ONNX inference with schema & missing-feature guards
  features/                   # 22 UI screens + Riverpod controllers
  shared/
    widgets/                  # Reusable financial components (data freshness badge, empty states, tables)
    components/               # Charting primitives & layout scaffolds
    formatters/               # INR currency, Indian numbering (lakhs/crores), IST timestamps
```

## 4. Database Schema (Drift / SQLite)
20 core tables with explicit `source_timestamp_utc`, `source_timezone`, and `imported_at_utc`:
1. `exchanges`
2. `instruments`
3. `historical_candles`
4. `imported_market_snapshots`
5. `options_chain_snapshots`
6. `options_contracts`
7. `calculated_indicators`
8. `detected_patterns`
9. `market_structure_observations`
10. `events`
11. `model_configurations`
12. `model_predictions`
13. `prediction_outcomes`
14. `paper_trading_positions`
15. `paper_trading_orders`
16. `trading_journal`
17. `backtesting_results`
18. `risk_configurations`
19. `import_history`
20. `data_quality_reports`

## 5. Timestamp & Missing-Data Policy
- All timestamps are normalized to UTC epoch milliseconds in SQLite while preserving original `source_timezone` (default `Asia/Kolkata` for NSE/BSE).
- Market sessions for Indian equities/derivatives (09:15–15:30 IST) are respected during candle aggregation; missing intervals are never interpolated or filled with synthetic candles.
- Missing optional fields (e.g., OI, bid/ask, depth, IV) remain `null` and trigger explicit degradation or `Insufficient Data` in downstream engines.
