Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934642;
	b=MkZvxe5wmiJ6A5xN7AQXX6b6iPWZUhr3PvVU6KBgkovXOUcm9wC10gJoCPIerc1a1XLV
	 +SCDWzqbEhggtCWA+7C4bZy8GHH76soLKcIAWt5aV9R/L49vw5s9oReoEKE4TqXGvZ+JJ
	 s+zHGwrHTwJ6OHKN0b3RR+U5503QgttG+SixMXKAH5ba8HAbCAGwiOf32E+xqUmB+NpSQ
	 ClMqUIYfO+fx13xWD1/NQl9W246c9V5mF32e/Cc8/unt2tdMBl5Eym67rgMsJhz8Yb3CD
	 5FMH0dnbeIICx55x0iaQ7dkAMlIieaUBLVu/0zH1FI1oRM82/B3jhCjijZEx1AS6BQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MI/XO/3Bh58eH9VtAlemFCYnw2YzKhnPtOIc8exIyXk=;
	b=sTwxhdJfzWHsaaulM7irp2aHW+SsgYyx3jk+ccRR9SrNtkLB/mJ3Msmj8AaLgx+COF39
	 W0IrzWfC95L1Ru61d6znbu14Tm0aHzDVUzNtjU0ZCrBOXkETc6x2n2p9q5jYT2fV+6Z7/
	 N+irTFqgkr9JFok4WmG9jsv8/BOEkSF917VGu4vw3VmHc8m4nJvdMHirBiwvoSsGMfs+I
	 XE3LX81Ghxw+ngzfe5xeoqd09R0GXIg3Fk5bF7DVUrxSHQ9EA6jRI+DmmCoydbcEe6OT/
	 KA9dcIfKkC5TfNoA+vw1DRsJDMd6oOq8ST/z6+SgXviHYhy842NJ+D++lE0mvsLdtgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=UdlWM82L;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69095606A327
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69095606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=UdlWM82L
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso214367a12.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934640; x=1797539440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MI/XO/3Bh58eH9VtAlemFCYnw2YzKhnPtOIc8exIyXk=;
        b=UdlWM82Lgu+nUH4f992Nez8zLeFeWNALR+Gk1GCEyTwNL2x93MxM+37vLAtkZhHgVs
         M8I5ZlE7839miwEAUjuxerYBC2lQjSvxyZxk95xmSQdjmGyUuzyt4VN7vqRA5s5d6QAt
         vh56PAymvJjJMVWCTbJkUZtRR+EKeUBcYMkaTbA6o17IbN3sAFctQcadpfmoctu6IEud
         KyodTc/YPpZPI3nUVw88pz/VCBllFhmYJT0rUHHyVVoxc7TXaPiIorDjDYxYcW6SwSS0
         8lyuLgo7252unPcx7seamtevTDzkHBmIpc/xLuyzBVnj/wCW6UJtBpWeWw3HfQQl0i4r
         0Vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934640; x=1797539440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MI/XO/3Bh58eH9VtAlemFCYnw2YzKhnPtOIc8exIyXk=;
        b=ZUMhmmuhjh7C9bDSdvcSHuH+qJEWuFk3hXtXh44Kjk3kYJ6ozI0I5WuOZLOnvwAUid
         RqXYTVAaxGNhdW3J2SbnlVaPzkB9KJmazS+TrarCr1TYDpSErp2GeJvO+O02lALFmhCb
         3Kx4SfYqJuiP5s1FdVNjN6+th7zJhllzVJXJ7BZZLMW9t6+bCiGc2Ws5VUXem78L4SEb
         YEMLFF/wPK43Qj1M+CWO7k7IDvJgTQRh4HNlckSbGPVzusyJs9V81XembUzsDjwn72xQ
         cHxebpFsTpLYk1NwR4b/I5h58bZKfROLHU2zvCJrbAsRHmIRJrvAAubRaWG6C8sJ0xEu
         vJfg==
X-Forwarded-Encrypted: i=1; AL+hErEqnZU21xvOL4OATfAks4g5/blRGcu+gEwqE+nw1TDgP2WkmLZgng+xO+hjMeNk1hoDIyt+yfEUj3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgqrbTiMp9Maisltx0laEbdRuA2cuI9WJlTG4+2uMlt8tu9/FO
	yBDued6ADq/txk5B5FDKpt9mY1BsBpjS1IUKz9rMROgZ4K7SGWep7lwzyM4dVJjf5YQ=
X-Gm-Gg: AZFdTZdsJ/AvJWV3efKP7s9qZSGievHFj5Ir094ynUHy/tuXQMA2DHIVSb1jfaKRQa4
	p/q9AevQKI/SC2zF94edKVB/EdXzLIUTQZODoM9OI5lfIjJodwhHAK469Qxtxv9xOuDWMFT6Sj5
	6/FLh8bKRQiRXgHM4StA/KyX9luFuZ6EzoPfvhvswHvAazvIF9Wk8YgS179rnwkO/h5fTjmXdSz
	cTdEG4gLf/W8cp/s9EEtQAiGVU9K66FCoQKFDwIi4hqLhfMWF78NOF0GZ+nJHItbHRVp5BQg1Fj
	oSn9mAV1nbmmtWHScOfFjLqfMcqO+k9QnWfYJTYsfzIjrLNYt3iwDNFetqBjdUV4d8FJwOe2lS0
	qtM15Zx11UpOGdHU2tY0sfn185iMsBD/m//kVVG9T7WPH38r7tMlYn3NlBW7leppo12G74EGoRz
	lJhzrSyK+OrdFR6NZNjex2eWpYI4L9cPYxzeOYXqI59mwjH5Kn9y60iPT+RHfGpykk8cPE/zu01
	OddO3L1V0HI2hyDBvTT7PdUsAQ6YqYdlcUUJXiLJgv9HDotcNUonHbmUC+7dDCbBV058sx/qpFb
	JF6te492hJ1gl3jvsQfKTG1t589qunZzgUtfsLj8ij5ROsrr
X-Received: by 2002:a05:6402:c9e3:b0:6b9:c43d:893 with SMTP id 4fb4d7f45d1cf-6c16d551ebdmr332733a12.35.1796934639786;
        Thu, 10 Dec 2026 12:30:39 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:38 -0800 (PST)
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
Subject: [PATCH net-next v4 04/13] selftests: net: add an option to send a frame in xdp_helper
Date: Thu, 10 Dec 2026 20:30:07 +0000
Message-ID: <84e158f712dba8efe10ae24add474656008841ce.1796916434.git.tianyi@cloudflare.com>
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

xdp_helper only binds an XDP socket and waits. Tests in selftests/net
have no way to send a frame through the AF_XDP TX path.

Add a -t option that takes one Ethernet frame in hex. With -t, the
helper also creates a TX ring, sends the frame and exits. It returns 1
if sendto() fails. Without -t, nothing changes.

Parse the options with getopt(). They still follow ifindex and
queue_id, so the callers in drivers/net do not change.

The test passes the whole frame in hex, so xdp_helper does not need to
know about IP or UDP.

-t binds the socket in copy mode. Copy mode sends the frame within
sendto(), so the helper can exit right after it. In zerocopy mode,
sendto() only wakes up the driver, which may send the frame after the
helper has exited and closed the socket. Also, the extra headroom is
added when copy mode allocates an skb for the frame in xsk_build_skb().

send_frame() follows tools/testing/selftests/net/lib/xsk/xsk.c and
tools/testing/selftests/bpf/prog_tests/xdp_metadata.c. XDP_PGOFF_TX_RING
(0x80000000) does not fit in a 32-bit off_t. xsk.c also passes it to
mmap() without _FILE_OFFSET_BITS, so xdp_helper does not define it
either.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Parse the options with getopt() (Willem).

v3:
- Bind in copy mode with -t (Sashiko).

v2:
- Exit after sendto() and do not wait for the TX completion, as
  xdp_metadata.c does.
- Drop the _FILE_OFFSET_BITS define, as xsk.c does.
---
 tools/testing/selftests/net/lib/xdp_helper.c | 102 +++++++++++++++++--
 1 file changed, 93 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xdp_helper.c b/tools/testing/selftests/net/lib/xdp_helper.c
index eb025a9f35b1..87b45f0538ee 100644
--- a/tools/testing/selftests/net/lib/xdp_helper.c
+++ b/tools/testing/selftests/net/lib/xdp_helper.c
@@ -19,15 +19,65 @@
 
 static void print_usage(const char *bin)
 {
-	fprintf(stderr, "Usage: %s ifindex queue_id [-z]\n\n"
-		"where:\n\t-z: force zerocopy mode", bin);
+	fprintf(stderr, "Usage: %s ifindex queue_id [-z] [-t frame_hex]\n\n"
+		"where:\n\t-z: force zerocopy mode\n"
+		"\t-t: send one frame, given in hex, and exit\n", bin);
+}
+
+static int parse_frame(unsigned char *buf, const char *hex)
+{
+	size_t len = strlen(hex) / 2;
+	size_t i;
+
+	if (!len || len > 2048 || strlen(hex) % 2)
+		return -1;
+	for (i = 0; i < len; i++)
+		if (sscanf(hex + 2 * i, "%2hhx", &buf[i]) != 1)
+			return -1;
+	return len;
+}
+
+static int send_frame(int sock_fd, __u32 len)
+{
+	struct xdp_mmap_offsets off;
+	socklen_t optlen = sizeof(off);
+	struct xdp_desc *desc;
+	size_t tx_sz;
+	int ret = 0;
+	char *tx;
+
+	if (getsockopt(sock_fd, SOL_XDP, XDP_MMAP_OFFSETS, &off, &optlen)) {
+		perror("getsockopt failed");
+		return 1;
+	}
+
+	tx_sz = off.tx.desc + NUM_DESC * sizeof(*desc);
+	tx = mmap(NULL, tx_sz, PROT_READ | PROT_WRITE, MAP_SHARED, sock_fd,
+		  XDP_PGOFF_TX_RING);
+	if (tx == MAP_FAILED) {
+		perror("TX ring mmap failed");
+		return 1;
+	}
+
+	desc = (struct xdp_desc *)(tx + off.tx.desc);
+	desc->addr = 0;
+	desc->len = len;
+	__atomic_store_n((__u32 *)(tx + off.tx.producer), 1, __ATOMIC_RELEASE);
+
+	if (sendto(sock_fd, NULL, 0, MSG_DONTWAIT, NULL, 0) < 0) {
+		perror("sendto failed");
+		ret = 1;
+	}
+
+	munmap(tx, tx_sz);
+	return ret;
 }
 
 /* this is a simple helper program that creates an XDP socket and does the
  * minimum necessary to get bind() to succeed.
  *
- * this test program is not intended to actually process packets, but could be
- * extended in the future if that is actually needed.
+ * without -t it does not process packets. with -t it sends one frame
+ * through the TX ring and exits.
  *
  * it is used by queues.py to ensure the xsk netlinux attribute is set
  * correctly.
@@ -37,13 +87,17 @@ int main(int argc, char **argv)
 	struct xdp_umem_reg umem_reg = { 0 };
 	struct sockaddr_xdp sxdp = { 0 };
 	int num_desc = NUM_DESC;
+	char *frame = NULL;
+	int frame_len = 0;
 	void *umem_area;
 	int retry = 0;
 	int ifindex;
 	int sock_fd;
 	int queue;
+	int opt;
+	int ret;
 
-	if (argc != 3 && argc != 4) {
+	if (argc < 3) {
 		print_usage(argv[0]);
 		return 1;
 	}
@@ -94,13 +148,37 @@ int main(int argc, char **argv)
 	sxdp.sxdp_queue_id = queue;
 	sxdp.sxdp_flags = 0;
 
-	if (argc > 3) {
-		if (!strcmp(argv[3], "-z")) {
-			sxdp.sxdp_flags = XDP_ZEROCOPY;
-		} else {
+	optind = 3; /* skip ifindex and queue_id */
+	while ((opt = getopt(argc, argv, "zt:")) != -1) {
+		switch (opt) {
+		case 'z':
+			sxdp.sxdp_flags |= XDP_ZEROCOPY;
+			break;
+		case 't':
+			sxdp.sxdp_flags |= XDP_COPY;
+			frame = optarg;
+			break;
+		default:
+			print_usage(argv[0]);
+			return 1;
+		}
+	}
+	if (optind != argc) {
+		print_usage(argv[0]);
+		return 1;
+	}
+
+	if (frame) {
+		frame_len = parse_frame(umem_area, frame);
+		if (frame_len < 0) {
 			print_usage(argv[0]);
 			return 1;
 		}
+		if (setsockopt(sock_fd, SOL_XDP, XDP_TX_RING, &num_desc,
+			       sizeof(num_desc))) {
+			perror("setsockopt XDP_TX_RING failed");
+			return 1;
+		}
 	}
 
 	while (1) {
@@ -119,6 +197,12 @@ int main(int argc, char **argv)
 		}
 	}
 
+	if (frame) {
+		ret = send_frame(sock_fd, frame_len);
+		close(sock_fd);
+		return ret;
+	}
+
 	ksft_ready();
 	ksft_wait();
 
-- 
2.56.0

