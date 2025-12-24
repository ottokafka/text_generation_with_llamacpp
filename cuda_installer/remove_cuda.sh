# --- REMOVAL ---
echo "running removal cuda"
sudo apt-get -y --purge remove "*cuda*" "*cublas*" "*cufft*" "*cufile*" "*curand*" \
 "*cusolver*" "*cusparse*" "*gds-tools*" "*npp*" "*nvjpeg*" "nsight*" "*nvvm*"
 sudo apt-get -y --purge remove "*nvidia*" "libxnvctrl*"
 sudo apt-get -y autoremove 
 sudo reboot