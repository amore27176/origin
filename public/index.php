<?php
$temperature = 25;
if ($temperature > 30) {
    echo "very hot";
} elseif ($temperature >= 20) {
    echo "vibe";
} else {
    echo "bad";
}
echo "<br><br>";

$useRole = "admin";
switch ($useRole) {
    case "admin":
        echo "<p>Полный доступ!</p>";
        break;
    case "editor":
        echo "<p>Редактировать разрешенно!</p>";
        break;
    default:
        echo "<p>Только просмотр!</p>";
        break;
}
echo "<br><br>";
for ($i = 1; $i <= 5; $i++) {
    echo "<p>Число for: " . $i . "<p>";
}
echo "<br><br>";
echo "<h3>Цикл while:</h3>";
$j = 10;
while ($j >= 7) {
    echo "<p>Счетчик: " . $j . "</p>";
    $j--;
}
echo "<br><br>";
echo "<h3>Цикл do-while:</h3>";
$d = 0;
do {
    echo "<p>Do-while итерация: " . $d . "</p>";
} while ($d > 0);
echo "<br><br>";
for ($s = 1; $s <= 10; $s++) {
    if ($s == 5) {
        echo "<p> Цикл прерван на 5! </p>";
        break;
    }
    echo "<p>Число for: " . $s . "<p>";
}
echo "<br><br>";
"<h3>Цикл с continue:</h3>";
for ($v = 1; $v <= 10; $v++) {
    if ($v == 3) {
        echo "<p>Пропускаем число 3!</p>";
        continue;
    } elseif ($v == 7) {
        echo "<p>Пропускаем число 7!</p>";
        continue;
    } else {
        echo "<p>Обрабатываем число:" . $v . "</p>";
    }
}
