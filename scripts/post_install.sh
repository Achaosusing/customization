#!/bin/bash
echo ">>> Running post-install customization ..."
bash /customization/scripts/install_ai_env.sh
bash /customization/scripts/setup_flask_service.sh
echo ">>> Customization finished."
