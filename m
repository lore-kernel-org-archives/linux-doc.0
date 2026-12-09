Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785404;
	b=qOdM3CWXsjcQI8p2CJQNKjOjsVZRPKfXnOLzF+q8n+QOMNdpPDIRFRScSrVamCr3Ky2c
	 ETHWw79FQMUBIagKaN6v8fdtCHgiXePvS4zOm/1RD+UUbORfWPaMbbc5SBOagWYOBJwlB
	 usZni1HgpiISbiTxNivEhjuVKsDNLs1Z4m4uGUdYBUIXiLt0CLsHIsdWaCawxKeVFwTcw
	 ylfrkW5puQ4LE+FfB/G2ruCw21S4NmkTKAWIXZsp77xJNqsIF9J4x29GMwO+2yYSmdodT
	 T2BsZeb/E0RlhpvmCeh4aaXQUouU+31+w/G8QnbDHbSu5xhDCrCaXfVERIzIXvelg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x27Bx7PT2tvdlAInZEiIZeh115vSjGVMlqYWr7N1mNo=;
	b=VQ6mvli0rQvU/i8GuZVSrKvwGAZA8cH27vDZcjVI1UUUwGGvdyodGU1sGC89MjRvHrCX
	 doYdSct8DJmQ4QyxLNQZstUloytJU0Iscv67pIt8fTNi8mxuztXa0JQ9qg9710/pHanpa
	 0vh6+ag/i173o0X76uOvAc5b/ehikBJtJGyfqONnKk3jdLI8cVYYS+qpysPGZBc/OOuAv
	 kSkpLxizrkePbWLtDetvQWwPP9WLbfOm1rh4vZsAo7W4zsIoPZqNdqpTbzWT43Ome8jpx
	 CnjTrfAttgPFIdOqUvlinPIIbgGp8ofpNGkef/aUyMHe5zJcDJv+3uYvbBMIjyOOQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IOZ8GPO+;
	arc=none smtp.remote-ip=209.85.160.97
Received: from mail-oa1-f97.google.com (mail-oa1-f97.google.com [209.85.160.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47388606A698
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 03:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47388606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IOZ8GPO+
Received: by mail-oa1-f97.google.com with SMTP id 586e51a60fabf-4d02cee5554so110300fac.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 19:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785403; x=1797390203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x27Bx7PT2tvdlAInZEiIZeh115vSjGVMlqYWr7N1mNo=;
        b=IOZ8GPO+jv52oAgE2ydOlXwJMWBQGeVwRiZdOk8bpvASa6kBg2EpC2HFbQ4ZB8hJUd
         NQ+fcAax06426xZzGf98HM5hFzsXCV9DM8uRYJfXF2dIEc0xmBbGo8csxIc+fT3SFeQD
         qS1NMFCzRB3MqoAOUexiYTyzcFq0zx8tgyaq96axlpES73LVHU1jH/HT+3LGMskmapzq
         vb65r4NgBEy5UX6aIuDcas+UrDZ3Ydu77rkiSst+rxibofxHrHxLhRRObgxCS+edoR2l
         CsGpl5RX/HG01e4kM2qjFy41vXumyvwLJes5aPLGmsPWyUq60NVf0E9RVdGjY8obRKYS
         qomQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785403; x=1797390203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x27Bx7PT2tvdlAInZEiIZeh115vSjGVMlqYWr7N1mNo=;
        b=azf7o3sBCYys01Qod2jq3nxjHju72AZNmDs1GgisfFBCp6UJzc38JrYLgiA8yX9pDg
         Nw7zTTO8+sSGxon2iFYKPTMXq+JIDUaYVCslCzOs2i0MQhWuVEEuk2iMYUIHwpoReM73
         55gOf4SzWN/63w/Pbru1RFUQTAO0HkY0cfwYT3sy6tbZJjUWVfhBIrqFHjJwbAACWpw4
         CCKjUkZtPmTIdaCKmVP2uneOdpNo/8lyGWChCYUPVVIvUJkDVLuFxoNdU6IfLcOjWcE0
         XW+xcZiWkPcUzAWqv/HqYm/6cezzpe6HsFkrGLipiUqIMwov6Ng5JFwyewCXjq3lPedG
         NYxQ==
X-Forwarded-Encrypted: i=1; AL+hErHk90ziseS74yMfML7r8NlSdusDQP5eZVNjJc7sEanCWRAk4BvMa9SxBNCIMhc9x0aeQRuV6KqMeHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/SpQSWMqapNp3uzdM6zjRmlLZ/nNNWJuZGAzEjSSuUebddzyh
	GMJzmxDYP5fIa+Fcp8H9cdyvxIZCyvS1KWFqYaH2t9AbA044R40R3RmUyiprTYGHh3wh6ZDXUIl
	98nnqMw/IwLAvKH8cE8epmjqeEPKRPFfgqTNK
X-Gm-Gg: AZFdTZcvGQnU0MDLZFC6/sSju9Qy3USiqGbQ6/nULAQcHz6LbDXcmiXFFcRND37052L
	7KWbkggNCPs4oKjPJxFwg+vX33VE/lR6LXCsI8IP/H2mQZS0a1aAvfBRASZQnJ9yIKzh7ycp/eE
	8GCbuXW6iiLOL5aluPMXdNojT/rXADMlozHJItTY5oVgxpyjpmhZrjawGjV/2M1FVvGfwcf0drV
	esLaZJPNth9QSYAJJTtwTFQpOpDD7F5gKWvjDNgbYzqdI/SlrI9vBJOR5cWO6uOy3HER4RmP1gl
	wi68kmFMi526QTFdYoPS0VbM7tROuYwiYVNRdwW3JIYXwwrPxewFOGfrDs/SYYnqMlYSuU6+TUK
	euM9OjxAOCJOYoIP/KKQLRWfQAC6Q1dZyq6k=
X-Received: by 2002:a05:6871:329b:b0:4a7:2bbe:461b with SMTP id 586e51a60fabf-4f5137ba098mr632045fac.9.1796785403216;
        Tue, 08 Dec 2026 19:03:23 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-4f4becb58e6sm8356fac.11.2026.12.08.19.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:23 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3826340117;
	Tue,  8 Dec 2026 20:03:22 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 322A1DCE148; Tue,  8 Dec 2026 20:03:22 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v4 7/7] selftests: net: test TLS fallback after rerouting to an upper device
Date: Tue,  8 Dec 2026 20:01:17 -0700
Message-ID: <20261209030310.1207320-8-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Move an established offloaded connection to a macvlan on the same
NIC. Unlike a bond bounce, this leaves the NIC up and the socket
offloaded: the NIC must transmit the fallback's ciphertext unchanged.

Check that the resumed echo traverses the macvlan and matches the
original data. Without "tls: device: don't let the NIC encrypt
fallback output again", the echo mismatches.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/drivers/net/hw/config |  1 +
 .../drivers/net/hw/tls_hw_offload.py          | 92 ++++++++++++++++++-
 2 files changed, 92 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index ee658188670a..dab194fb27ee 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -14,6 +14,7 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_MACVLAN=m
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
 CONFIG_NET_DEVMEM=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 54ba0868e90c..8e1da27cf1f6 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -23,6 +23,7 @@ from lib.py import (
     NetDrvEpEnv,
     bkg,
     cmd,
+    ctl_file_write,
     defer,
     ethtool,
     ip,
@@ -39,6 +40,10 @@ from lib.py import (
 )
 
 BOND_IFNAME = "tlsbond0"
+MACVLAN_IFNAME = "tlsmv0"
+
+# Second half of the helper's default echo (-n 100, -b 16384).
+RESUMED_ECHO_BYTES = 50 * 16384
 
 # Budget for a bounced NIC to carry traffic again: wait_bond_ready() and
 # bounce_inflight()'s carrier wait.
@@ -950,6 +955,90 @@ def test_tls_offload_bond_bounce(cfg, bounce, cap_rto):
     run_tls_test(cfg, pause=bounce, cap_rto=cap_rto)
 
 
+def read_tx_bytes(ifname):
+    """TX bytes of a local interface."""
+    link = ip(f"-s link show dev {ifname}", json=True)[0]
+    return link["stats64"]["tx"]["bytes"]
+
+
+def require_onlink_peer(cfg):
+    """Skip unless reroute_macvlan()'s direct /32 can take over the
+    connection's route without changing its next hop.
+
+    setup_macvlan() resolves the peer statically to its own MAC: a peer
+    behind a gateway would need the gateway's. An existing /32 to the
+    peer would clash with the one added, and a route from a table other
+    than main would win over it.
+    """
+    peer, local = cfg.remote_addr_v["4"], cfg.addr_v["4"]
+    route = ip(f"-d route get {peer} from {local}", json=True)[0]
+    if route.get("dev") != cfg.ifname or "gateway" in route:
+        raise KsftSkipEx(f"{peer} is not on-link through {cfg.ifname}")
+    if route.get("table", "main") != "main":
+        raise KsftSkipEx(f"{peer} is routed by table {route['table']}, "
+                         f"not main")
+    if ip(f"route show table main exact {peer}/32", json=True):
+        raise KsftSkipEx(f"A host route to {peer} already exists")
+
+
+def setup_macvlan(cfg):
+    """Add a macvlan upper on the DUT NIC for the rest of the case.
+
+    The macvlan must never send or answer ARP: either would tie the DUT's
+    address to the macvlan's MAC on the peer, and on any host on the
+    segment, past the macvlan's deletion. So resolve the peer statically
+    and set arp_ignore. The peer keeps answering to the NIC's MAC while
+    the route points at the macvlan, so set loose rp_filter on the NIC.
+    """
+    ip(f"link add {MACVLAN_IFNAME} link {cfg.ifname} type macvlan "
+       "mode bridge")
+    defer(ip, f"link del {MACVLAN_IFNAME}")
+    # Goes away with the macvlan, so nothing to restore.
+    with open(f"/proc/sys/net/ipv4/conf/{MACVLAN_IFNAME}/arp_ignore", "w",
+              encoding="utf-8") as fp:
+        fp.write("1")
+    ctl_file_write(f"/proc/sys/net/ipv4/conf/{cfg.ifname}/rp_filter", 2)
+    ip(f"link set dev {MACVLAN_IFNAME} up")
+    wait_carrier(MACVLAN_IFNAME)
+    ip(f"neigh add {cfg.remote_addr_v['4']} "
+       f"lladdr {cfg.remote_dev['address']} dev {MACVLAN_IFNAME} "
+       "nud permanent")
+
+
+def reroute_macvlan(cfg, _port):
+    """Move the paused connection's route to the macvlan upper."""
+    peer = cfg.remote_addr_v["4"]
+    # The macvlan is unnumbered, so pin the source address.
+    ip(f"route add {peer}/32 dev {MACVLAN_IFNAME} src {cfg.addr_v['4']}")
+    defer(ip, f"route del {peer}/32 dev {MACVLAN_IFNAME}")
+    # Replies come back on the NIC, so a ping bound to the macvlan would
+    # not see them; the neighbour is static, so there is nothing to wait
+    # for either. Check the route instead.
+    route = ip(f"route get {peer} from {cfg.addr_v['4']}", json=True)[0]
+    if route.get("dev") != MACVLAN_IFNAME:
+        raise KsftFailEx(f"{peer} still routed through {route.get('dev')}")
+
+
+@ksft_disruptive
+def test_tls_offload_upper_reroute(cfg):
+    """Move an offloaded socket's route to an upper device of its NIC.
+
+    The NIC must not encrypt the SW fallback's output again.
+    """
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("Upper device reroute requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+    require_onlink_peer(cfg)
+    setup_macvlan(cfg)
+    before = read_tx_bytes(MACVLAN_IFNAME)
+    run_tls_test(cfg, pause=reroute_macvlan)
+    sent = read_tx_bytes(MACVLAN_IFNAME) - before
+    ksft_ge(sent, RESUMED_ECHO_BYTES,
+            comment=f"resumed echo did not go through {MACVLAN_IFNAME} "
+                    f"({sent} bytes)")
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -959,7 +1048,8 @@ def main() -> None:
 
         # Flap the NIC last, so a slow retrain cannot fail later cases.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
-                  test_tls_offload_record_type, test_tls_offload_bond,
+                  test_tls_offload_record_type,
+                  test_tls_offload_upper_reroute, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
-- 
2.50.1

