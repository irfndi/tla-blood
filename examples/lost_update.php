<?php
$shared = 0;
$r1 = 0;
$r2 = 0;
$p1 = 0;
$p2 = 0;

function read1() {
    global $shared, $r1, $p1;
    if ($p1 != 0) {
        return;
    }
    $r1 = $shared;
    $p1 = 1;
}

function write1() {
    global $shared, $r1, $p1;
    if ($p1 != 1) {
        return;
    }
    $shared = $r1 + 1;
    $p1 = 2;
}

function read2() {
    global $shared, $r2, $p2;
    if ($p2 != 0) {
        return;
    }
    $r2 = $shared;
    $p2 = 1;
}

function write2() {
    global $shared, $r2, $p2;
    if ($p2 != 1) {
        return;
    }
    $shared = $r2 + 1;
    $p2 = 2;
}

function noLostUpdate() {
    global $shared, $p1, $p2;
    return $p1 != 2 || $p2 != 2 || $shared == 2;
}
