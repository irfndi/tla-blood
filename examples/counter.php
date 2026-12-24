<?php
$count = 0;

function increment() {
    global $count;
    if ($count >= 2) {
        return;
    }
    $count += 1;
}

function small() {
    global $count;
    return $count < 3;
}
