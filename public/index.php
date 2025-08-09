<?php
for ($i = 1; $i <= 10; $i++) {
    if ($i == 7) {
        break;
    } else {
        echo "<br><br>" . "Счет: $i";
    }
}
for ($j = 1; $j <= 10; $j++) {
    if ($j == 4) {
        continue;
    } elseif ($j == 6) {
        continue;
    } else {
        echo "<br><br>" . "Счет j: $j";
    }
}
