Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934676;
	b=3sg0YEnl7dgG+3UrooFkuitxN4QqOHV5kylGwVxPvWKa4DJ8nX8O9iSWRFeF+6q9ld2h
	 j4ivKDdY5K2KG6b+BO9vfUJf2loNOoIKi3gumFPkg5BUGDrP+VJSFpBf9kyoi7MLwDYlK
	 BLO52yQmEPLP35pG4yUxOOZxZw8WoV4/Qjukl6qqYpPHB9nzps+Rs55yrmYJARAOeIYG5
	 zAQ4UPgSvBfrfzqXOKZTQmLYvtGLfIwSDSrjw/8turb0mKjQLH2zdMNpUxCeLKDDjTjBG
	 SrOr3PNEPPP1gWkm/hOBvJBqhM5Hvqc/Kgari//vC6HmX2zLCdCLUVXqXlTg9PHolKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
	b=vywEz3QqmRf0LJkI+vfxxg5wYmHVUzHb/H8p1TB1G4ZnQH8KU0cfSZ4uie0KMBrs5q63
	 W2pazTJwtl3VF1OrOWR1+qgsOpZ3ZZcpJ9JN3XnC+b13ylQWUhf10RfgQXEuz59FB8f+1
	 rqNVRq5ZV9GljIq02lSq3Ti+Pc28YklU7I6pDiKbRkbMpDX4V/tXIBQYrs6taeMMZEaQP
	 RBnCqMBEouf9B5Br7/i+MY1nCvSw7HvBxntTdCuClEm9Gr3+sWVK9AbFZBEGLkOHQ+zcG
	 jkCc+hN3rcyMOctNyaGerA7AF/cdLC+ODjjl/ChVib86Ye3Q63jhFIp1er8lFEBM9rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OjwGP0zH;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232CE606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OjwGP0zH
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso215252a12.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934675; x=1797539475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
        b=OjwGP0zH3gc1DCEjYqGxEz+vzvxlzab09ao6mA/bwK+IVgzGpkteaKxLPZNbbhYksJ
         A8j79dyt20TEFZGKx8dQpuH3i2NccufpJvdss5i/4qDFOjq2YA+716IiNwvU2ZGQG4C2
         HBrE2K4Tu33kgE8pZoKtQOIa86uFOdFd320BT+Wrvjr59s8j5yt2h/sa/wnCd1puYfXT
         3zZ7PCtgTNVyj5XL29t2F55Jtap8EPwk5vqXnQyEdGXC/HDeT1SsgKENGfZ64XbixmQR
         PpJwzsXAv1qC/7KVXHr9OoEP7wEIG6vX5I3AJvQQ3fci3wde5p39e2NxhKnh1pf3PtvQ
         CEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934675; x=1797539475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
        b=ZC7hpyNF2bZrp9U1iEw4ccBhaEJDFGfCn8hQz/yBMTRyEP2B3LNfzxRrGMDY5xFeYw
         I9IY6PA3xkVRmZ4Z0A7/7OrE39iyi4ncJbI0y+sRzNCsi2bvgLJAt0pHbjbx52bn1D90
         U+qSgnGVd7r0tHetKeXx1+sJYYu4JUpf5onJkv90VQRRokjODpYSr1LpA0zLIZHPaXbu
         +7YshLjuZx26PEC80l//tg6sLCUFNW2pA2UMAY1ECNpcLylIAxwdbzX3PQ7OhQaD7HLW
         IxgPCF0/N4XbN//nqVXFedE5oyV7Pcd+77SW/eIt/tmCa2OVNT93KhtuJGGh3JYfMEvN
         lY7w==
X-Forwarded-Encrypted: i=1; AL+hErEtBqUX0E16TTuFnuDRpWh++JRzsE0Iz90j3+v7m9mdLe5a+RIYOqFfb4LokzltXgMEIQX4nfyU9Y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTsqrTRyZsE4NfgosE0L8q0wzSw3DhbGuc9xWDhJZdgQrHpCRk
	UiWgYhNlxGTB8lRnTVtpRto7+X5tohTH9c2oZQGtoLwJOYXn+ilCAuTJhU6T7gz2iLY=
X-Gm-Gg: AZFdTZd6vHghEbCvFTj+d2vAriFMa8DCBSP4YuNX/toGnRR5rZ1C5G7ZtYRPf19ikMT
	dx5kV8hDV4b4JzWi7UgAS+2WqMRuxa1a+xEnbjs+ZRx8M6tAuy0R4KscyKtfOrWV0LotcDhEj53
	lXJrAvzl4G16ce7XtlNRU4V4j8Hx9QECTJShztsVEjhBkW3OvNqufeDVziaNQeqGDtAAF4wGWmn
	lNEhukzl1tpc8xKT1AU8ewdQSiIcEBFSILS8tovKkM6RQTLGBN6ri6LSldX8v+t9Tv0VLKzUuY2
	/PIRBTcsX8KLpxsIVrMJ4sFb2Mhhd0Gd0ao56J/XBrbmlq8WG2346I8fET9S+g7067sNUmqSQln
	1czhzvp4J6WwYMjR3hOMbXzBoro788vUPELqNCPRHPujdb9BpYg8SPNkYS8cGlawlKZeV0/BQ0j
	zjtUjMq2VWUGiRbUNskIKJccpnhp6y1qizEx+CWmffisSqA/qWrmCCO2Us2pPOy4ChyhIjyFy9J
	fuGvPk3il3RG19IQovLH923eR0nE3KYMuMX1SOGhCG2y0jT2/PB9D78L2b6Q2AvZMc0soLqQphA
	lcb3aHNS2+kYWg/nrIbWuwu1GOAL6vyZQ2w50If7AyJFBlM=
X-Received: by 2002:a05:6402:2105:b0:6b8:ac39:bb7b with SMTP id 4fb4d7f45d1cf-6c16e0075e4mr297364a12.45.1796934674622;
        Thu, 10 Dec 2026 12:31:14 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.31.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:13 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 13/13] selftests: net: tx_extra_headroom: test that TCP is unchanged
Date: Thu, 10 Dec 2026 20:30:16 +0000
Message-ID: <fc1315d407e8a2c4534dbfb87d443386490bec52.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

TCP reserves MAX_TCP_HEADER of headroom when it allocates an skb, and
tx_extra_headroom does not change that. ip_finish_output2() and
ip6_finish_output2() check the headroom against LL_RESERVED_SPACE(),
so a large tx_extra_headroom must not make them reallocate a TCP skb.

Send a TCP SYN over IPv4 and over IPv6 and record its headroom at tcx
egress of veth0. Then attach a program with a decl tag of 512 bytes,
send another SYN and check that the headroom is the same.

The test packet filter matches TCP as well as UDP, so UDP_TEST_PORT
becomes TEST_PORT.

Suggested-by: David Keogh <dkeogh@amazon.com>
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- New patch.
---
 .../selftests/net/tx_extra_headroom.bpf.c     |  9 +++--
 .../selftests/net/tx_extra_headroom.py        | 37 ++++++++++++++++++-
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/tx_extra_headroom.bpf.c b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
index d04f4fad7de8..5860fffbdfaf 100644
--- a/tools/testing/selftests/net/tx_extra_headroom.bpf.c
+++ b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
@@ -10,7 +10,7 @@
 #include <bpf/bpf_endian.h>
 #include <bpf/bpf_helpers.h>
 
-#define UDP_TEST_PORT 9999
+#define TEST_PORT 9999
 #define PUSH_LEN 20
 #define PUSH_LONG_LEN 102
 #define PUSH_MARK 0x1d
@@ -49,23 +49,24 @@ static bool is_test_packet(struct __sk_buff *skb)
 	if (skb->protocol == bpf_htons(ETH_P_IP)) {
 		if (bpf_skb_load_bytes(skb, ETH_HLEN, &iph, sizeof(iph)))
 			return false;
-		if (iph.protocol != IPPROTO_UDP)
+		if (iph.protocol != IPPROTO_UDP && iph.protocol != IPPROTO_TCP)
 			return false;
 		off = ETH_HLEN + sizeof(iph);
 	} else if (skb->protocol == bpf_htons(ETH_P_IPV6)) {
 		if (bpf_skb_load_bytes(skb, ETH_HLEN, &ip6h, sizeof(ip6h)))
 			return false;
-		if (ip6h.nexthdr != IPPROTO_UDP)
+		if (ip6h.nexthdr != IPPROTO_UDP && ip6h.nexthdr != IPPROTO_TCP)
 			return false;
 		off = ETH_HLEN + sizeof(ip6h);
 	} else {
 		return false;
 	}
 
+	/* TCP has the destination port at the same offset as UDP. */
 	if (bpf_skb_load_bytes(skb, off, &udph, sizeof(udph)))
 		return false;
 
-	return udph.dest == bpf_htons(UDP_TEST_PORT);
+	return udph.dest == bpf_htons(TEST_PORT);
 }
 
 /* Attached at tcx ingress and at tcx egress. */
diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/testing/selftests/net/tx_extra_headroom.py
index e0a54c7c881c..3b0399efcd3d 100755
--- a/tools/testing/selftests/net/tx_extra_headroom.py
+++ b/tools/testing/selftests/net/tx_extra_headroom.py
@@ -19,7 +19,7 @@ BPF_OBJ = Path(__file__).parent / "tx_extra_headroom.bpf.o"
 XDP_OBJ = Path(__file__).parent / "lib/xdp_dummy.bpf.o"
 XDP_HELPER = Path(__file__).parent / "lib/xdp_helper"
 PIN_DIR = Path("/sys/fs/bpf/tx_extra_headroom")
-PORT = 9999  # UDP_TEST_PORT in tx_extra_headroom.bpf.c
+PORT = 9999  # TEST_PORT in tx_extra_headroom.bpf.c
 PUSH_LEN = 20  # PUSH_LEN in tx_extra_headroom.bpf.c
 PUSH_LONG_LEN = 102  # PUSH_LONG_LEN in tx_extra_headroom.bpf.c
 ETH_P_ALL = 0x0003
@@ -112,6 +112,20 @@ def _send_udp6():
         s.sendto(b"x", ("2001:db8::2", PORT))
 
 
+def _send_tcp4():
+    """Send one TCP SYN from veth0 to veth1."""
+    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
+        s.setblocking(False)
+        s.connect_ex(("192.0.2.2", PORT))
+
+
+def _send_tcp6():
+    """Send one TCP SYN from veth0 to veth1 over IPv6."""
+    with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
+        s.setblocking(False)
+        s.connect_ex(("2001:db8::2", PORT))
+
+
 def _csum(data):
     """Return the Internet checksum of data."""
     data += b"\0" * (len(data) % 2)
@@ -388,6 +402,26 @@ def test_tag_max() -> None:
     ksft_eq(bss_xdp["headroom"], bss["headroom"])
 
 
+@ksft_variants([
+    KsftNamedVariant("tcp4", _send_tcp4),
+    KsftNamedVariant("tcp6", _send_tcp6),
+])
+def test_tcp(send) -> None:
+    """Check that tx_extra_headroom does not change the headroom of TCP."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        send()
+        headroom = _read_bss(map_id)["headroom"]
+        _attach_tcx("veth0", "egress", "tag_max")
+        send()
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["tx_extra_headroom"], TX_EXTRA_HEADROOM_MAX)
+    ksft_eq(bss["headroom"], headroom)
+
+
 def test_veth_info() -> None:
     """Check VETH_INFO_TX_EXTRA_HEADROOM on both devices of the pair."""
     with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
@@ -475,6 +509,7 @@ def main() -> None:
               test_push_peer_xdp,
               test_push_two_progs,
               test_tag_max,
+              test_tcp,
               test_veth_info,
               test_veth_info_tag,
               test_veth_info_forward,
-- 
2.56.0

