#!/bin/bash



if test $1 == "--info"; then
  echo -e "Version: 0.4\t\tAuthor: Sparkle"
fi

if test $1 == "--help"; then
  echo -e "hilfe"
fi



### Festlegen der Umgebung ###
if test $1 == "--dummy"; then

	config_path="./config/dummy.conf"
	image_path="./banner/zodiacon_clear.jpg"
	output_path="./export/zodiacon_today.png"
	convention=$( echo $1 | cut -d '-' -f3 )

fi

if test $1 == "--zodiacon"; then

	config_path="./config/zodiacon.conf"
	image_path="./banner/zodiacon_clear.jpg"
	output_path="./export/zodiacon_today.png"
	convention="Zodiacon"

fi

if test $1 == "--awoostria"; then

	config_path="./config/awoostria.conf"
	image_path="./banner/awoostria_clear.png"
	output_path="./export/awoostria_today.png"
	convention="Awoostria"

fi

if test $1 == "--purpleclouds"; then

	config_path="./config/purple-clouds.conf"
	image_path="./banner/purple-clouds_clear.png"
	output_path="./export/purple-clouds_today.png"
	convention="Purple Clouds"

fi

if test $1 == "--wintersembrace"; then

	config_path="./config/winters-embrace.conf"
	image_path="./banner/winters-embrace_clear.png"
	output_path="./export/winters-embrace_today.png"
	convention="Winters Embrace"

fi

if test $1 == "--berlinfurs"; then

	config_path="./config/berlinfurs-sommerfest26.conf"
	image_path="./banner/berlinfurs-sommerfest26_clear.jpg"
	output_path="./export/berlinfurs-sommerfest26_today.png"
	convention="BerlinFurs Sommerfest"

fi

if [[ -z "$4" ]]; then
	touch $config_path
else

	echo -e "You Choose the custom mode."
	echo $4
	convention=$( echo $1 | cut -d '-' -f3 )
	config_path=$2
	image_path=$3
	output_path=$4
	
fi



### Prüfen ob Config vorhanden ist
if [ -f "$config_path" ]; then

    echo -e "Konfiguration für $convention gefunden!"
	
else

    echo -e "Konfiguration für $convention fehlt!"
	exit 1
	
fi



### Auslesen der Variabeln ###
target_date=$( cat $config_path | grep value | cut -d ';' -f2 )
# Erster Text -> Countdown
position_t1=$( cat $config_path | grep value | cut -d ';' -f3 )
color_t1=$( cat $config_path | grep value | cut -d ';' -f4 )
outline_strong_t1=$( cat $config_path | grep value | cut -d ';' -f5 )
outline_color_t1=$( cat $config_path | grep value | cut -d ';' -f6 )
font_type_t1=$( cat $config_path | grep value | cut -d ';' -f7 )
font_size_t1a=$( cat $config_path | grep value | cut -d ';' -f8 )
font_size_t1b=$( cat $config_path | grep value | cut -d ';' -f9 )
center_point_t1=$( cat $config_path | grep value | cut -d ';' -f10 )

# Zweiter Text -> Infotext
content_t2=$( cat $config_path | grep value | cut -d ';' -f12 )
position_t2=$( cat $config_path | grep value | cut -d ';' -f13 )
color_t2=$( cat $config_path | grep value | cut -d ';' -f14 )
outline_strong_t2=$( cat $config_path | grep value | cut -d ';' -f15 )
outline_color_t2=$( cat $config_path | grep value | cut -d ';' -f16 )
font_type_t2=$( cat $config_path | grep value | cut -d ';' -f17 )
font_size_t2=$( cat $config_path | grep value | cut -d ';' -f18 )
center_point_t2=$( cat $config_path | grep value | cut -d ';' -f19 )

duration=$( cat $config_path | grep value | cut -d ';' -f21 )

# Dritter Text -> Titel
position_t3=$( cat $config_path | grep value | cut -d ';' -f23 )
color_t3=$( cat $config_path | grep value | cut -d ';' -f24 )
outline_strong_t3=$( cat $config_path | grep value | cut -d ';' -f25 )
outline_color_t3=$( cat $config_path | grep value | cut -d ';' -f26 )
font_type_t3=$( cat $config_path | grep value | cut -d ';' -f27 )
font_size_t3=$( cat $config_path | grep value | cut -d ';' -f28 )
center_point_t3=$( cat $config_path | grep value | cut -d ';' -f29 )


### Bildgenerierung ###
if [ -f "$image_path" ]; then

    echo -e "Templatedatei wurde angegeben, Verarbetung wird probiert."
	days=$(( ($(date -d $target_date +%s) - $(date -d "today 00:00" +%s) ) / 86400 ))
	
	echo $days "Tage verblieben bis zur Veranstaltung."
	echo "Event hat eine Dauer von:" $duration
	
	
	if [ $days -gt 0 ]; then
	
		magick $image_path -gravity $center_point_t1 -font $font_type_t1 -pointsize $font_size_t1a -fill "$color_t1" -stroke "$outline_color_t1" -strokewidth "$outline_strong_t1" -annotate "$position_t1" "$days days left" $output_path
	
	fi
	
	if [ $days -lt 1 ] && [ $days -gt $duration ]; then
	
		magick $image_path -gravity $center_point_t1 -font $font_type_t1 -pointsize $font_size_t1b -fill "$color_t1" -stroke "$outline_color_t1" -strokewidth "$outline_strong_t1" -annotate "$position_t1" "... is now running" $output_path
	
	fi
	
	if [ $days -lt $duration ]; then
	
		magick $image_path -gravity $center_point_t1 -font $font_type_t1 -pointsize $font_size_t1b -fill "$color_t1" -stroke "$outline_color_t1" -strokewidth "$outline_strong_t1" -annotate "$position_t1" "... is now over" $output_path
	
	fi
	
	# Fußzeile generieren
	magick $output_path -gravity $center_point_t2 -font $font_type_t2 -pointsize $font_size_t2 -fill "$color_t2" -stroke "$outline_color_t2" -strokewidth "$outline_strong_t2" -annotate "$position_t2" "$content_t2" $output_path

	# Name generieren
	magick $output_path -gravity $center_point_t3 -font $font_type_t3 -pointsize $font_size_t3 -fill "$color_t3" -stroke "$outline_color_t3" -strokewidth "$outline_strong_t3" -annotate "$position_t3" "$convention" $output_path
	
else

    echo "Es existiert keine Templatedatei unter dem angegebenen Pfad. Prozess daher nicht möglich. Bitte gebe einen gültigen Pfad zu einem Tamplate an."
	exit 2

fi



### Prüfen ob die letzte änderung der Datei jünger als 30 Sekunden ist ###
if [ $(( $(date +%s) - $(stat -c %Y "$output_path") )) -le 30 ]; then
    echo "Datei für $convention wurde erfolgreich geschrieben!" $output_path
else
    echo "Datei für $convention konnte nicht geschrieben werden! Keine änderung in den letzten 30 Sekunden!" $output_path
	exit 42
fi
