iotserv
=====

An OTP application

Build
-----

    $ rebar3 compile
## Тестирование

```erlang
iotserv:start_link().
iotserv:add(1, "Sensor1", "Room101", 25.5, [{water, 100}]).
iotserv:lookup(1).
iotserv:change(1, [{temperature, 26.0}]).
iotserv:delete(1).


---

### 4. **Проверить сохранение в DETS**  
Убедиться, что данные действительно сохраняются между перезапусками:

```erlang
% В оболочке Erlang:
iotserv:add(2, "Device2", "Room202", 30, [{temp, 40}, {mem_load, 50}]).
init:stop().
