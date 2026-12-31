Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754843;
	b=Od6bvHVodGZEod2Sry91lzhhNaeeyQYzRHp0DNqI+gQ79s5jr0nFeFiCgbSDNNloATka
	 1GlgJdIbS4QPS1s72VQZ19QWtT2deAx1WFkCoZeBdZOEF0QHrVsZbPutyCJ1n4i68EPLu
	 oxngP3qyQjLfT5qI9DbxqXuT2N3ieXZXZFjqX5kbhykxBdyV5JXR2vevStKjgKNftTCWA
	 j/1+VW05sxJlNJc80ssKxaqbA6Duhcq/oMPKTf+zoTBSD/+MXQKOcJId3Q2QEnVtpQZ27
	 MgqUvYRPbSTxc8zhD4BbN/sYsFLSq3Q6qyKVvfM/bYE1QVVlvM2v8u2jcv3VnZrIUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Uw16P+uesTjT8x8bJb7gRaNxrKH/cKOztl5AAmB3u4=;
	b=A6+OcNNerWhgva6do2kk69IiDAwC1VlUmO2lSz+AAc6lg50WBGDcizC9H2r855uPSztQ
	 t07D6IKTdanw7iN6y+8x+w4VWpG/86VgPPE9Wd6bQZElucTQuqAN3kCHkDS5Z/dXVNDW7
	 jQANQTyFErWesUa8RcOXyZj6gPe+7vHHOVsOZ9uOdyPPThKs1OkI4nb5WUVAo38jim8dB
	 a8/y93JILvT9QUeNw2/OoWkdXJq6AU5LN7OKvQIiRmsL4aPb3fsUdhSv8WF6P9QF7EmjT
	 agqe0QyJnJGKNQQkuiypEflJUlEMME75wYGbDkevCJ6QmLwKtxgw5bHVqHHMzyBVduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gly+tgu2;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9A9606A689
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 22:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9A9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gly+tgu2
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14335832eec.1
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 14:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754841; x=1799359641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Uw16P+uesTjT8x8bJb7gRaNxrKH/cKOztl5AAmB3u4=;
        b=gly+tgu2VnF5qe9HZAGLz1qUIE7aJkK1K2gdMvGZ3NgdWDhYKupmp1MCdgGIgmkFDi
         6cJGI9ZNTM3qc3dpzaZevAWXj9HQJbuQFZOvpOX3P+0B0CaqZ/bs0tFKJ6EUOpAwnGfJ
         5gTAh62AZ6IwtqlLiiP4DVugNc4MyWmf2cX/lKLQsN0mZAAfvLXbxWX1VGiGoQQknTUv
         /RyKiILz7UBwTWytD/Kp9HzjMKtqqVAG6TQhAjpZ9edQjMJRfVcq0RMgQPQ3/8uFq+Ig
         69/iNPheIUIoO1kti3EI+q0Kjuu687O+c7fGWnoN4GBXmkCV8HpJDpwACGrrpxrgenhm
         A8dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754841; x=1799359641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Uw16P+uesTjT8x8bJb7gRaNxrKH/cKOztl5AAmB3u4=;
        b=Gb94OVqILvolxsm9Z8i1J7P0rR0yuRxvL1o5dkvQ6JkHz5NDavYQjmZFl2BkeOeTjI
         1rMp7XVzEhE/6RSTwxyyxC54WTd1loHOnBhu01MXmFtUP9C6KuE4SF4OoXZHPuRsYU6Y
         +0dUXpe1BS+BBSo9cdZhscBrMTtnkH7w0tzocNzVz4a08lCmj7s7L6/LjVfTUvoZ19Qw
         vzvVWITfxpGsGKW2RNO0HzWfWN57f52m8kTs+ZoVpON8iF5ZdnsPhHeQTjG+V9pdAU0P
         4L4U1eg99XHr/GpMIbi7hDMDa0nFBTvpzmx07BkW1cpzmlTxLmm+QoQU2wABFENtOAD8
         zmJw==
X-Forwarded-Encrypted: i=1; AL+hErHCMPNuO8uW6Mjvdb2MtnabI0iQ0WJ7uDs6E1n7+ddo8vPKrk8KN9JhWVRL1qALZ7bbGgvcY7KNlJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE48CLoIw5Zhg1nsFz/OBHx2MArTajw70xFKO1xrK5uS8ocL5oO
	0QsjUf8TyVe3opqkzQ80LDmxZf6/0HjPNH0XlIH75i2uF/O53LRugxDdWBoKXj8WEJzuHwsebOG
	VLuXMUqgrbBEhr1D7UBlXCrNkev7ukpW1iKcc
X-Gm-Gg: AZFdTZcxAKCJNV1ADReE2jcVU3qqzp1jL+gpesejt8ClYWa1JMrLaDLn5NllSN09BEp
	VUhT6TnnGw58pS4WCiglfDPY2NAhLlv6bTwEoodtSt4ZLVfyBxPvnwckTK2MpdCHv7SRwUCchr/
	Cq4RzrEe2e5jpwOu5eIH/4oop+Rjq1NXLh9+zUYo8r9yYim+piTgBEUj3VK7Vf5Hn5q6t3Dfduf
	4JW9dbBMTcUmYbhb1jd4QKVhrOWj2N8hqE+t8krfSNChPODkZ1GhHAKNCnkWpQpGKVndg8+/rsp
	RW3fDRNTdGEPWtC/CVbql+8wV/B9m9T6gG2rE6KV+ZH9CqwRN9trLSw0je4306paewAUrtu2hyC
	JMeijCraAQOiuJoiudKvj4oWSdfbPkLLswph9rer6J9gI3w==
X-Received: by 2002:a05:7022:296:20b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1c9b81887e2mr28378733c88.27.1798754840906;
        Thu, 31 Dec 2026 14:07:20 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1c15e9561e0sm1632777c88.18.2026.12.31.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:20 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3782B40115;
	Thu, 31 Dec 2026 15:07:20 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 34D99DC08EA; Thu, 31 Dec 2026 15:07:20 -0700 (MST)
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
Subject: [PATCH net v6 07/10] selftests: net: test TLS fallback after rerouting through ipvlan
Date: Thu, 31 Dec 2026 15:03:44 -0700
Message-ID: <20261231220634.2990932-8-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Reroute a live TLS connection through an L2 ipvlan on the same NIC.
This forces software fallback without removing the NIC's TX context.
Check that the echo traverses the ipvlan and matches the input.

Unlike macvlan, ipvlan keeps the NIC's MAC so neither the switch nor
the peer needs to learn a new address.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/README.rst  | 14 ++--
 tools/testing/selftests/drivers/net/hw/config |  1 +
 .../drivers/net/hw/tls_hw_offload.py          | 75 ++++++++++++++++++-
 3 files changed, 84 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
index 9d553a12b9f7..cbecaeb5402c 100644
--- a/tools/testing/selftests/drivers/net/README.rst
+++ b/tools/testing/selftests/drivers/net/README.rst
@@ -82,11 +82,15 @@ a second unusable while waiting for DAD to finish.
 Dedicated NETIF
 ~~~~~~~~~~~~~~~
 
-The TLS bond tests require a dedicated ``NETIF`` with an on-link peer.
-They move the configured ``LOCAL_V4`` and ``LOCAL_V6`` addresses to a
-temporary bond and restore only those addresses. Do not stack other
-devices on ``NETIF``, even in another network namespace: the tests can
-only check their own.
+The TLS bond and ipvlan reroute tests require a dedicated ``NETIF``.
+Do not stack other devices on ``NETIF``, even in another network
+namespace: the tests can only check their own.
+
+The bond and ipvlan tests require an on-link peer. The bond tests move
+the configured ``LOCAL_V4`` and ``LOCAL_V6`` addresses to a temporary
+bond and restore only those addresses. The ipvlan test creates an L2
+ipvlan. All ipvlan devices on the same port share the mode, and deleting
+the test device does not restore the previous mode.
 
 LOCAL_PREFIX_V6
 ~~~~~~~~~~~~~~~
diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index 2b81fb42bb88..03bf1415873d 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -14,6 +14,7 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_IPVLAN=m
 CONFIG_NET_ACT_POLICE=y
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 30f1425581a2..8cc389841c59 100755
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
+IPVLAN_IFNAME = "tlsiv0"
+
+# Half the default echo (-n 100 -b 16384).
+RESUMED_ECHO_BYTES = 50 * 16384
 
 BOND_READY_DEADLINE_S = 30
 INFLIGHT_OUTAGE_S = 2
@@ -838,6 +843,73 @@ def test_tls_offload_bond_bounce(cfg, bounce, cap_rto):
     run_tls_test(cfg, pause=bounce, cap_rto=cap_rto)
 
 
+def read_tx_bytes(ifname):
+    """Read the link's 64-bit TX byte counter."""
+    link = ip(f"-s link show dev {ifname}", json=True)[0]
+    return link["stats64"]["tx"]["bytes"]
+
+
+def require_onlink_peer(cfg):
+    """Require the test's /32 to win without changing the next hop."""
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
+def setup_ipvlan(cfg):
+    """Share the NIC's MAC with an L2 ipvlan.
+
+    Replies reach the NIC, not the ipvlan. Use a static neighbour on
+    the ipvlan and loose reverse-path filtering on the NIC.
+    """
+    require_no_uppers(cfg.ifname)
+    kind = cfg.dev.get("linkinfo", {}).get("info_kind")
+    if kind in ("ipvlan", "ipvtap"):
+        raise KsftSkipEx(f"{cfg.ifname} shares its parent's ipvlan mode")
+    ip(f"link add {IPVLAN_IFNAME} link {cfg.ifname} type ipvlan mode l2")
+    defer(ip, f"link del {IPVLAN_IFNAME}")
+    ctl_file_write(f"/proc/sys/net/ipv4/conf/{cfg.ifname}/rp_filter", 2)
+    ip(f"link set dev {IPVLAN_IFNAME} up")
+    wait_carrier(IPVLAN_IFNAME)
+    ip(f"neigh add {cfg.remote_addr_v['4']} "
+       f"lladdr {cfg.remote_dev['address']} dev {IPVLAN_IFNAME} "
+       "nud permanent")
+
+
+def reroute_ipvlan(cfg, _port):
+    """Pin the source address because the ipvlan is unnumbered."""
+    peer = cfg.remote_addr_v["4"]
+    ip(f"route add {peer}/32 dev {IPVLAN_IFNAME} src {cfg.addr_v['4']}")
+    defer(ip, f"route del {peer}/32 dev {IPVLAN_IFNAME}")
+    # A ping bound to the ipvlan would miss replies arriving on the NIC.
+    route = ip(f"route get {peer} from {cfg.addr_v['4']}", json=True)[0]
+    if route.get("dev") != IPVLAN_IFNAME:
+        raise KsftFailEx(f"{peer} still routed through {route.get('dev')}")
+
+
+@ksft_disruptive
+def test_tls_offload_upper_reroute(cfg):
+    """The NIC must send fallback ciphertext unchanged after the reroute."""
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("Upper device reroute requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+    require_onlink_peer(cfg)
+    setup_ipvlan(cfg)
+    before = read_tx_bytes(IPVLAN_IFNAME)
+    run_tls_test(cfg, pause=reroute_ipvlan)
+    sent = read_tx_bytes(IPVLAN_IFNAME) - before
+    ksft_ge(sent, RESUMED_ECHO_BYTES,
+            comment=f"resumed echo did not go through {IPVLAN_IFNAME} "
+                    f"({sent} bytes)")
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__) as cfg:
@@ -847,7 +919,8 @@ def main() -> None:
 
         # Run link flaps last to allow for slow retraining.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
-                  test_tls_offload_record_type, test_tls_offload_bond,
+                  test_tls_offload_record_type,
+                  test_tls_offload_upper_reroute, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
-- 
2.50.1

