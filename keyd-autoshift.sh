#!/bin/bash
TIMEOUT=130

cat > /etc/keyd/default.conf << EOF
[ids]
*

[main]
$(for key in a b c d e f g h i j k l m n o p q r s t u v w x y z; do
  echo "$key = timeout($key, $TIMEOUT, S-$key)"
done)
EOF

keyd reload
