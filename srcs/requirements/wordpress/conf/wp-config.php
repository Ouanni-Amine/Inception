<?php

define( 'DB_NAME', 'DB_NAME_HERE' );

define( 'DB_USER', 'DB_USER_HERE' );

define( 'DB_PASSWORD', 'DB_PWD_HERE' );

define( 'DB_HOST', 'MariaDB:3306' );

define( 'DB_CHARSET', 'utf8mb4' );

define( 'DB_COLLATE', '' );

define('AUTH_KEY',         '2XID42LuGvemR 4-:C]>00pC8?tj:_lTqbl5*p$1.T}M4hvm,nv]NFYmMz(J^)-K');
define('SECURE_AUTH_KEY',  '~O37},L_A|qli*/v4H#366xVsZ/T:--y3aDo5.OkqDP+9#c5wYl5h~*/qVX?4^qx');
define('LOGGED_IN_KEY',    '{tCT7F}*m)o.`{T9+Y,5m~u5HrwFNQ0F8=N-T~&JL`p=;N uTPHn4EN<Nh,[:rjF');
define('NONCE_KEY',        '@N[p|~BgYV<={sD! t2WM+NJSgFO)Mr{lH!HhP5n(0rtIO&+;i}1upuT/~wc!p`2');
define('AUTH_SALT',        't5|UjUY~uj8/LWj:u.aX>C1y_/vy]Y:s%|nZepPvZ]<3u?>s|JmLlQ,11Z;^ia:v');
define('SECURE_AUTH_SALT', '-OxXBM9}V&GNcF&c00,n&=je$,h>L-$7`|.w3iQ*`0tp$e+~->s-mvIz+Rb1b5Yb');
define('LOGGED_IN_SALT',   ';DetYT(#J7S$N4hh48XT~sj-CzP%nRQGr[1^M*7,ZBoy7XXCSJ2) --,]df*zz|p');
define('NONCE_SALT',       'Lp,L!=+L|hEI-C%*O^48|Y`;Kj5b$k+|H%^tPl7ufc:=5 V@YPwKR<]1sl|dFS-/');

define( 'WP_REDIS_HOST', 'redis' );
define( 'WP_REDIS_PORT', 6379 );
define('WP_CACHE', true);

$table_prefix = 'wp_';

if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

require_once ABSPATH . 'wp-settings.php';