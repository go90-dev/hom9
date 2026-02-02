# Тестирование IoT Device Management Server

## Запуск:
```bash
cd iotserv
rebar3 shell

% Инициализация
iotserv:start_link().

% 1. Добавление
iotserv:add(10, "Устройство A", "Адрес A", 20.0, [{pressure, 1013}]).
iotserv:add(11, "Устройство B", "Адрес B", 30.0, [{temp, 40}, {humidity, 60}]).

% 2. Поиск
iotserv:lookup(10).
iotserv:lookup(11).
iotserv:lookup(12).  % Не существует

% 3. Изменение
iotserv:change(10, [{temperature, 22.5}, {name, "Обновленное A"}]).
iotserv:lookup(10).

% 4. Удаление
iotserv:delete(11).
iotserv:lookup(11).

% 5. Массовое добавление
lists:map(fun(N) ->
    iotserv:add(N, 
                "Device_" ++ integer_to_list(N),
                "Address_" ++ integer_to_list(N),
                20 + N,
                [{sensor, N * 10}])
end, lists:seq(100, 105)).

% Проверка массового добавления
[iotserv:lookup(N) || N <- lists:seq(100, 105)].
