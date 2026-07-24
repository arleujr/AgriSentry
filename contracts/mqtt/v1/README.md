# AgriSentry MQTT Contract v1

This directory is the source of truth for communication between `agrisentry-device`, `agrisentry-iot-gateway`, and `AgriSentry`.

The hydroponics setup is the first reference deployment. It validates the platform with real sensors and actuators without limiting AgriSentry to hydroponics.

## Topics

| Direction | Topic | QoS | Retained |
|---|---|---:|---:|
| Device → Gateway | `agrisentry/v1/devices/{device_id}/telemetry` | 1 | No |
| Device → Gateway | `agrisentry/v1/devices/{device_id}/state` | 1 | Yes |
| Gateway → Device | `agrisentry/v1/devices/{device_id}/commands` | 1 | No |
| Device → Gateway | `agrisentry/v1/devices/{device_id}/commands/ack` | 1 | No |

## Sensor channels

- `air_temperature`
- `air_relative_humidity`
- `solution_temperature`
- `solution_ph`
- `solution_tds`
- `reservoir_level`
- `relative_light`

## Actuators

- `circulation_pump`
- `ventilation_fan`
- `grow_light`

The relay boards expose ten physical channels, but unassigned channels remain disabled and are not presented as real equipment.

## Rules

1. Timestamps use UTC and end with `Z`.
2. `event_id` provides telemetry and state idempotency.
3. `command_id` follows a command through its complete lifecycle.
4. `sequence` increases per device.
5. Every reading carries a quality state.
6. A command is executed only after a matching acknowledgement.
7. Unknown properties are rejected to expose integration errors early.
8. Secrets never appear in MQTT payloads.
9. Breaking changes require a new topic version such as `v2`.

## Validation

From the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File .\contracts\mqtt\v1\validate-contracts.ps1
```

## First vertical slice

Implement first:

1. air temperature;
2. relative air humidity;
3. solution temperature;
4. manual `ventilation_fan` command;
5. command acknowledgement;
6. online device state.

The remaining sensors then use the same payload shape.
