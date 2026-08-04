
Ts = 1e-5;

rated_dc_voltage = 800;

rated_rpm = 20000;

pole_pairs = 4;

rated_power = 50e3;

rated_torque = rated_power/(rated_rpm/30*pi);
rated_dc_current = rated_power/rated_dc_voltage;

gear_ratio = 11.11;