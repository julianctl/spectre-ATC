CREATE EXTENSION IF NOT EXISTS timescaledb;

CREATE TYPE device_type AS ENUM ('sdr', 'esp32');


-- tables in FK dependency order
CREATE TABLE devices (
    device_id       SERIAL PRIMARY KEY,
    type            device_type,
    model           TEXT
);

CREATE TABLE sdr_sessions (
    session_id UUID PRIMARY KEY,
    started_at      TIMESTAMPTZ,
    ended_at        TIMESTAMPTZ,
    device_id       INT REFERENCES devices(device_id),
    sample_rate_hz  INT,
    gain_mode       TEXT
);

CREATE TABLE sdr_captures (
    capture_time    TIMESTAMPTZ,
    capture_id      UUID,
    PRIMARY KEY (capture_time, capture_id),
    center_freq_hz  BIGINT,
    bandwidth_hz    BIGINT,
    noise_floor_dbm NUMERIC,
    location_xy     POINT,
    session_id      UUID REFERENCES sdr_sessions(session_id)
) WITH (
    tsdb.hypertable,
    tsdb.segmentby = 'session_id',
    tsdb.orderby = 'capture_time DESC'
);

CREATE TABLE frequency_channel (
    channel_id      SERIAL PRIMARY KEY,
    parent_id       INT,
    name    TEXT,
    freq_low_hz     BIGINT,
    freq_high_hz    BIGINT
);
CREATE TABLE sdr_signals (
    capture_time    TIMESTAMPTZ,   -- serves as both partition key AND fk component
    signal_id       UUID,
    PRIMARY KEY     (capture_time, signal_id),        
    center_freq_hz  BIGINT,
    bandwidth_hz    BIGINT,
    power_dbm       NUMERIC,
    snr_db          NUMERIC,
    channel_id      INT REFERENCES frequency_channel(channel_id),
    capture_id      UUID
    -- FOREIGN KEY (capture_time, capture_id) 
    --    REFERENCES sdr_captures(capture_time, capture_id)
) WITH (
    tsdb.hypertable,
    tsdb.segmentby = 'capture_id',
    tsdb.orderby = 'capture_time DESC'
);

-- CREATE INDEX ON sdr_signals (channel_id, capture_time DESC);