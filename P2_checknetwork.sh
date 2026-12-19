
#!/usr/bin/env bash

print_line() {
    printf '%s\n' "------------------------------------------"
}

section() {
    echo ""
    print_line
    printf "  %s\n" "$1"
    print_line
}

# ---------- USER INPUT ----------

clear

echo "=========================================="
echo "           INTERNET JOURNEY"
echo "=========================================="

read -r -p "Enter your name: " username
read -r -p "Enter website URL: " website

if [[ -z "$website" ]]; then
    echo "Error: Website URL cannot be empty."
    exit 1
fi

# ---------- URL ANALYSIS ----------

section "STEP 1: URL ANALYSIS"

case "$website" in
    https://*)
        protocol="HTTPS"
        default_port=443
        ;;
    http://*)
        protocol="HTTP"
        default_port=80
        ;;
    *)
        echo "Unsupported URL protocol."
        exit 2
        ;;
esac

# Remove protocol from URL
url_without_scheme="${website#*://}"

# Extract hostname and optional port
authority="${url_without_scheme%%/*}"
authority="${authority%%\?*}"
authority="${authority%%\#*}"

if [[ "$authority" == *:* ]]; then
    host="${authority%%:*}"
    custom_port="${authority#*:}"

    if [[ ! "$custom_port" =~ ^[0-9]+$ ]] ||
       (( custom_port < 1 || custom_port > 65535 )); then
        echo "Invalid port number."
        exit 2
    fi

    port="$custom_port"
else
    host="$authority"
    port="$default_port"
fi

if [[ -z "$host" ]]; then
    echo "Error: No hostname found."
    exit 2
fi

printf "Welcome, %s!\n" "$username"
printf "Protocol: %s\n" "$protocol"
printf "Hostname: %s\n" "$host"
printf "Port: %s\n" "$port"

# ---------- SYSTEM INFORMATION ----------

section "STEP 2: YOUR SYSTEM"

current_user=$(whoami)
system_hostname=$(hostname)
local_ip=$(hostname -I 2>/dev/null)

printf "Linux user: %s\n" "$current_user"
printf "Hostname: %s\n" "$system_hostname"
printf "Local IP: %s\n" "${local_ip:-Unavailable}"

# ---------- DNS RESOLUTION ----------

section "STEP 3: DNS RESOLUTION"

echo "Querying the system DNS resolver..."

if ! command -v getent >/dev/null 2>&1; then
    echo "Error: getent is not installed."
    exit 3
fi

dns_output=$(getent ahosts "$host" 2>/dev/null)
dns_status=$?

if [[ $dns_status -ne 0 || -z "$dns_output" ]]; then
    echo "DNS resolution failed."
    exit 3
fi

resolved_ip=$(printf '%s\n' "$dns_output" |
    awk 'NR==1 {print $1}')

echo "DNS resolution successful!"
printf "Resolved IP: %s\n" "$resolved_ip"

# ---------- ROUTING INFORMATION ----------

section "STEP 4: NETWORK ROUTING"

if command -v ip >/dev/null 2>&1; then
    route_info=$(ip route get "$resolved_ip" 2>&1)

    if [[ $? -eq 0 ]]; then
        echo "Kernel routing decision:"
        printf '%s\n' "$route_info"
    else
        echo "Unable to retrieve routing information."
    fi
else
    echo "The ip command is unavailable."
fi

# ---------- TCP CONNECTIVITY ----------

section "STEP 5: TCP CONNECTIVITY"

if command -v nc >/dev/null 2>&1; then
    if nc -z -v -w 5 "$host" "$port" 2>&1; then
        echo "TCP port connectivity successful."
    else
        echo "TCP connection test failed."
    fi
else
    echo "Netcat (nc) is unavailable. Skipping TCP test."
fi

# ---------- TLS INSPECTION ----------

if [[ "$protocol" == "HTTPS" ]]; then

    section "STEP 6: TLS HANDSHAKE"

    if command -v openssl >/dev/null 2>&1; then
        echo "Attempting TLS connection..."

        timeout 8 openssl s_client \
            -connect "$host:$port" \
            -servername "$host" \
            -brief </dev/null 2>&1

        tls_status=${PIPESTATUS[0]}

        if [[ $tls_status -eq 0 ]]; then
            echo "TLS inspection completed."
        else
            echo "TLS inspection failed or timed out."
        fi
    else
        echo "OpenSSL is unavailable."
    fi

fi

# ---------- HTTP REQUEST AND RESPONSE ----------

section "STEP 7: HTTP COMMUNICATION"

if command -v curl >/dev/null 2>&1; then

    echo "Sending HTTP request..."
    echo ""

    curl -sS \
        --connect-timeout 8 \
        --max-time 20 \
        -o /dev/null \
        -D - \
        -w "\nHTTP SUMMARY\n\
Remote IP: %{remote_ip}\n\
HTTP Version: %{http_version}\n\
HTTP Status: %{http_code}\n\
TCP Connection Time: %{time_connect}s\n\
TLS Handshake Time: %{time_appconnect}s\n\
Time to First Byte: %{time_starttransfer}s\n\
Total Time: %{time_total}s\n\
TLS Verification Result: %{ssl_verify_result}\n" \
        "$website"

    curl_status=$?

    if [[ $curl_status -eq 0 ]]; then
        echo "HTTP communication completed."
    else
        echo "HTTP request failed. curl exit status: $curl_status"
    fi

else
    echo "Error: curl is not installed."
fi

# ---------- FINAL SUMMARY ----------

section "JOURNEY COMPLETED"

echo "Website: $website"
echo "Domain: $host"
echo "Protocol: $protocol"
echo "Port: $port"
echo "DNS IP: $resolved_ip"

echo ""
echo "Thank you for using Internet Journey!"
print_line
