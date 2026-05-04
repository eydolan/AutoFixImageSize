<?php
/**
 * @name SanitizeSmartQuotes
 * @version 1.0.0
 * @description Replaces typographic ("smart") quotes and other problematic
 *              Unicode punctuation with their plain ASCII equivalents before
 *              a resource is saved. This prevents data loss on MODX installs
 *              whose DB connection uses utf8 (3-byte) instead of utf8mb4.
 *
 * Bind to the event:  OnBeforeDocFormSave
 *
 * Characters replaced:
 *   U+2018  '  LEFT SINGLE QUOTATION MARK   →  '
 *   U+2019  '  RIGHT SINGLE QUOTATION MARK  →  '
 *   U+201A  ‚  SINGLE LOW-9 QUOTATION MARK  →  '
 *   U+201C  "  LEFT DOUBLE QUOTATION MARK   →  "
 *   U+201D  "  RIGHT DOUBLE QUOTATION MARK  →  "
 *   U+201E  „  DOUBLE LOW-9 QUOTATION MARK  →  "
 *   U+2013  –  EN DASH                      →  -
 *   U+2014  —  EM DASH                      →  -
 *   U+2026  …  HORIZONTAL ELLIPSIS          →  ...
 *   U+00A0     NO-BREAK SPACE               →  (regular space)
 */

if ($modx->event->name !== 'OnBeforeDocFormSave') return;

$replacements = [
    "\xE2\x80\x98" => "'",   // '
    "\xE2\x80\x99" => "'",   // '
    "\xE2\x80\x9A" => "'",   // ‚
    "\xE2\x80\x9C" => '"',   // "
    "\xE2\x80\x9D" => '"',   // "
    "\xE2\x80\x9E" => '"',   // „
    "\xE2\x80\x93" => '-',   // –
    "\xE2\x80\x94" => '-',   // —
    "\xE2\x80\xA6" => '...',  // …
    "\xC2\xA0"     => ' ',   // non-breaking space
];

$search  = array_keys($replacements);
$replace = array_values($replacements);

$fields = ['content', 'pagetitle', 'longtitle', 'description', 'introtext', 'menutitle'];

foreach ($fields as $field) {
    $value = $resource->get($field);
    if ($value !== null && $value !== '') {
        $cleaned = str_replace($search, $replace, $value);
        if ($cleaned !== $value) {
            $resource->set($field, $cleaned);
        }
    }
}
