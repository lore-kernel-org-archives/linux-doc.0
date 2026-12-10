Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934630;
	b=vFvdfRkgAXLwJTuLiISqke8fdfOFKFcW/Yc3wqYSry3KRtgGW/dS0L5sLdrHbm8F0TJ5
	 J2rhY89o0025QPN52+a/erCPLMuG7h0FDTQ2VPJ4x8mc3lBwRx2VUZf9pID+QTV+96NNe
	 8p9HDQnKC/hZkTnp9pw/FKtVhAEnphfUBfVU9mkxqoHT8z3hCjY0jxL4bnU1XY7pb7ojn
	 uD6v6fobpK0vr1ji6fwAh4pzoJ/Muq12Z2H4a4EEshlYMeItULtjSlzGKpAq+Mu7L6jDg
	 CBMBkDmXznoLNm7FiZyG92Jw4Z9WNkZtOi64TnOMhGVynLvtcwdurvBEQCFo4xyBJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3RoWxd9ArK2/DmhHIvXgtz7pfH6B7A6bky4j7QKNOo4=;
	b=PRRBsDe84uzVvOi53I0c3bA/s5zzw7j5igoNHlBrDy1GRS4jewJyogZruy6gxDnDYTEA
	 WW9r71QpaocLVbI8+oTLsfMy28qTrNhJQK+1JNd/Ts/8WSRDTt+QQuI92g884WtV/naTV
	 rq5UW9Lc//MsxANbpVjW9wNFoiGjEvs2SNOyf1RAo/75wRWIj21qEvw7EqPEsRHRxKgjX
	 j4KtrPmQLb77D8kEP7uFOdN9N4jxLqCSQRLKoZJYo+NcalSmCHwfaa6TbUgr6o0/a+LSJ
	 Bu2uavigvwgBEUcaVsWle9LDjDMNa56W5BkhKXNRk3nV+oNVM0z7fynT6pLsfiPhB0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Xy9inTRg;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E994606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E994606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Xy9inTRg
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so141502a12.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934627; x=1797539427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3RoWxd9ArK2/DmhHIvXgtz7pfH6B7A6bky4j7QKNOo4=;
        b=Xy9inTRgyyI96IIywtCxv8pM4yPBUbENMCKgEJ7kT2JFAeSTnwFVeNebYHi+iSY8qF
         kru6+I77LCBaSRtxgTgadTgBTQrI1y7Oec9DGEpCI16N01s/gUsB5BElW7rW0NjjEYW4
         M3fs1Qvad8c5hPx7wqEidfNoZCdI0klPBAOB+lFHDaasqEeLHGPThSk/VdHG2jsjQgEw
         0IAsC/ZaLykaTnTowuCjnCnmKavl6klBzy6oIRgfaXlJu3DbG2qJPcdyAi2ra2qEpQsA
         bDuc3RItDyjcH5WsO2zUEEjIKpLK/zmMZwrpaJ1ufWfBNT9lhxcawxWYem8wIOQ9+owo
         pZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934627; x=1797539427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3RoWxd9ArK2/DmhHIvXgtz7pfH6B7A6bky4j7QKNOo4=;
        b=iZM3+vEHGxwMKf8am7CN8m4bSPEGmfJpidcVwCSQNO5NRnSYmxU+D3rvdPZxNuORUH
         nQzDchJARh7Wf7ULZgGrc3sPq17FP1/59OzpBXkvOztBlmPi12TN2LsEbKmCRKK51PCT
         awi1BkXQ1BucRJCHaYsGsPaDB3txRUgayJ7pna5eUdAR7478sUwqZVn1VO2BwIpYAtzp
         2597gSxnkQwipgml6nGV7pyYgcO+/3s4Ajewsqq7GY9WFhGXKVbyzNj1WRn4LUOx3LNW
         J/tii/n0cd4XGcAb+OOf6B+qAX9rGiWSF6wHvaB1fJGxNIGMpgvLXy4Ge7pQehtKbTEQ
         g/ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGrriqa6wupXkoKaQA2bVEoJ7g1mFzkqnfYQsV58Hjfn6Ymk+QkLWPoRIdRBNaUDF3Ve74Kgs/7y7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK4lVt3ZfC4b6YZSPuIPAFwJvGYkkW8mR3pHwxaAiJqj7Lc59Z
	17njI/h2fqCei+vjuUp6pp+XVlLS64vWZo1gp6HOAX2nZp7A47OXRBt7gL9D9H7WNvQ=
X-Gm-Gg: AZFdTZcEWNCeJVjfo9JXitwx8Ejk2Wkoh7G+qN9MiSM+UfxAddMqCmr7p3/SjkGwk/A
	Fc5vgFPFbfBQPb4LjXXz7fbMqYRJ8BEBR6dqv0TdIXfwjaUb/xFivMoKmWdO1LN0QNo9FbrY88l
	lArqrDM+I6ik664qW0jL9bdmvQ7KVeJ46gyyR+furCKcoRgPdFX2XF7oc1vZDbyH+NycrmGFznf
	QNTMqhTU5DLPOOc9nO/b1/Kx4taQhF67dtJpDx/lzQ3cgdf6IP+gKeEFiG79rGZQqilOS4NCF6m
	HkdOsUufSDIlKwpQKUMiPewGKWfbeCgipI3X2DJyRVmBCfDCYoe7sc/jgjPJt+q3t7Y8kHyA1uP
	tnIvf/Dujk0JIPv+g1kNw7zdx76hRjQ1sTYCBX0YTp4eEAscWbY6t3PbyQ2V0/swNxO94tAKllV
	WmoIpZP9iXd6sELQX8+n2PRqRwDWbISPXQMF9a5L7ZV7ZDqg5OyexXav4s4kbDPA2y0tXKFx8qs
	n+ETHU65ih7J7wGMzst8hbqTZLezaZrmhDakirdxZ/Y+ufRA8QCrHjoEZ9BxumdAAsnqYs4Gftl
	3kSraM437kJnl9EmhlZ33Wm5WCE/DUDts4IJMYBlwZ0Z/kY=
X-Received: by 2002:a05:6402:a6d1:10b0:6b8:7769:ffec with SMTP id 4fb4d7f45d1cf-6c16cf7e853mr225075a12.29.1796934627496;
        Thu, 10 Dec 2026 12:30:27 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:26 -0800 (PST)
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
Subject: [PATCH net-next v4 01/13] net: add tx_extra_headroom and netdev_get_alloc_headroom()
Date: Thu, 10 Dec 2026 20:30:04 +0000
Message-ID: <d3277142bf717b463242b7416f8ad4bc583aac8b.1796916434.git.tianyi@cloudflare.com>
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

From: David Keogh <dkeogh@amazon.com>

Programs attached at TC egress commonly push additional headers onto a
packet, for example to encapsulate it. When the packet does not carry
enough headroom the BPF helpers reallocate the head, which costs an
allocation and a copy per packet.

Locally generated UDP, raw and AF_PACKET traffic is allocated with
exactly LL_RESERVED_SPACE() of headroom, which only covers the
link-layer header and the driver's needed_headroom.

Add a tx_extra_headroom field to struct net_device for that purpose,
together with netdev_get_alloc_headroom() and
netdev_get_alloc_headroom_hlen(). These add the extra reservation to the
header length before the HH_DATA_MOD alignment, so the alignment of the
link-layer header does not change. netdev_get_alloc_needed_headroom()
returns needed_headroom plus the extra reservation, for callers that do
their own alignment.

The new functions are intended only for sites that allocate new packets.
LL_RESERVED_SPACE() keeps its current meaning and remains the threshold
used when checking whether an existing packet must be expanded, so the
extra reservation never forces a reallocation on its own: packets that
already have enough room for the headers being pushed, such as TCP
segments built with MAX_TCP_HEADER, are left alone.

Keep the extra reservation separate from needed_headroom so that driver
updates of their own requirement do not clobber it. Place the field in
the padding that follows needed_headroom, which keeps it in the TX
read-mostly cacheline group. The field is a byte in units of 4 bytes,
and netdev_get_tx_extra_headroom() returns it in bytes.

The field is not set anywhere yet. Later patches set it from TC egress
programs and from a veth attribute.

Also remove LL_RESERVED_SPACE_EXTRA(). It has had no user since
commit 6d5431555de0 ("caif: remove CAIF NETWORK LAYER"). It could add
the extra headroom, but it reads dev->hard_header_len itself. AF_PACKET
must use the value that it read once, see commit 03390aa32e66 ("packet:
use consistent hard_header_len in non-ring send paths").
netdev_get_alloc_headroom_hlen() takes the header length as an argument
instead.

Signed-off-by: David Keogh <dkeogh@amazon.com>
Co-developed-by: Tianyi Gao <tianyi@cloudflare.com>
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Make tx_extra_headroom a byte in units of 4 bytes, and add
  netdev_get_tx_extra_headroom() (Willem).

v2:
- Turn LL_ALLOC_SPACE() and LL_ALLOC_SPACE_EX() into the static inline
  functions netdev_get_alloc_headroom() and
  netdev_get_alloc_headroom_hlen(), and rename
  netdev_tx_alloc_headroom() to netdev_get_alloc_needed_headroom()
  (Willem).
- Move the netdevices.rst section here from v1 3/8, without the IFLA
  part.
---
 .../networking/net_cachelines/net_device.rst  |  1 +
 Documentation/networking/netdevices.rst       | 13 ++++++
 include/linux/netdevice.h                     | 41 +++++++++++++++++--
 net/core/dev.c                                |  1 +
 4 files changed, 53 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/net_cachelines/net_device.rst b/Documentation/networking/net_cachelines/net_device.rst
index 7620d3fcb8dc..1a56a79ebda8 100644
--- a/Documentation/networking/net_cachelines/net_device.rst
+++ b/Documentation/networking/net_cachelines/net_device.rst
@@ -35,6 +35,7 @@ unsigned_short                      gflags
 unsigned_short                      hard_header_len             read_mostly         read_mostly         ip6_xmit(tx);gro_list_prepare(rx)
 unsigned_int                        mtu                         read_mostly                             ip_finish_output2
 unsigned_short                      needed_headroom             read_mostly                             LL_RESERVED_SPACE/ip_finish_output2
+unsigned_char                       tx_extra_headroom           read_mostly                             netdev_get_alloc_headroom/__ip_append_data
 unsigned_short                      needed_tailroom
 netdev_features_t                   features                    read_mostly         read_mostly         HARD_TX_LOCK,netif_skb_features,sk_setup_caps(tx);netif_elide_gro(rx)
 netdev_features_t                   hw_features
diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index 6a87f09e7015..f593b242da9c 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -441,6 +441,19 @@ from a notifier.
 
 Drivers **must not** generate nested notifications of the ops-locked types.
 
+TX headroom reservation
+=======================
+
+``tx_extra_headroom`` is extra headroom for locally generated packets. The
+stack adds it when it allocates such a packet for the device, so that
+headers pushed later, for example at TC egress, fit without a
+reallocation. It is at most 512 bytes.
+
+Unlike ``needed_headroom``, it is not a driver requirement and stacked
+devices do not inherit it. It is not part of ``LL_RESERVED_SPACE()``, so a
+packet that reaches the device with less headroom, such as a forwarded
+packet, is not reallocated because of it.
+
 NETDEV_INTERNAL symbol namespace
 ================================
 
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f680..084fb1d28259 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -311,9 +311,6 @@ struct hh_cache {
 	  & ~(HH_DATA_MOD - 1)) + HH_DATA_MOD)
 #define LL_RESERVED_SPACE(dev) \
 	LL_RESERVED_SPACE_EX(dev, (dev)->hard_header_len)
-#define LL_RESERVED_SPACE_EXTRA(dev,extra) \
-	((((dev)->hard_header_len + READ_ONCE((dev)->needed_headroom) + (extra)) \
-	  & ~(HH_DATA_MOD - 1)) + HH_DATA_MOD)
 
 struct header_ops {
 	int	(*create) (struct sk_buff *skb, struct net_device *dev,
@@ -1934,6 +1931,9 @@ enum netdev_reg_state {
  *
  *	@needed_headroom: Extra headroom the hardware may need, but not in all
  *			  cases can this be guaranteed
+ *	@tx_extra_headroom: Extra headroom for locally generated packets, for
+ *			    headers pushed after the allocation, in units
+ *			    of 4 bytes
  *	@needed_tailroom: Extra tailroom the hardware may need, but not in all
  *			  cases can this be guaranteed. Some cases also use
  *			  LL_MAX_HEADER instead to allocate the skb
@@ -2196,6 +2196,8 @@ struct net_device {
 	 */
 	unsigned int		mtu;
 	unsigned short		needed_headroom;
+#define NETDEV_TX_EXTRA_HEADROOM_MAX	512
+	unsigned char		tx_extra_headroom;
 	struct netdev_tc_txq	tc_to_txq[TC_MAX_QUEUE];
 #ifdef CONFIG_XPS
 	struct xps_dev_maps __rcu *xps_maps[XPS_MAPS_MAX];
@@ -2778,6 +2780,39 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
 					 struct sk_buff *skb,
 					 struct net_device *sb_dev);
 
+static inline unsigned int
+netdev_get_tx_extra_headroom(const struct net_device *dev)
+{
+	return READ_ONCE(dev->tx_extra_headroom) * 4;
+}
+
+/* Headroom to reserve when allocating a locally generated packet for dev.
+ * Code that checks the headroom of an existing packet keeps using
+ * LL_RESERVED_SPACE(), so tx_extra_headroom never forces a reallocation.
+ */
+static inline unsigned int
+netdev_get_alloc_headroom_hlen(const struct net_device *dev, unsigned int hlen)
+{
+	return LL_RESERVED_SPACE_EX(dev,
+				    hlen + netdev_get_tx_extra_headroom(dev));
+}
+
+static inline unsigned int
+netdev_get_alloc_headroom(const struct net_device *dev)
+{
+	return netdev_get_alloc_headroom_hlen(dev, dev->hard_header_len);
+}
+
+/* Same as netdev_get_alloc_headroom() without hard_header_len and alignment,
+ * for callers that size the headroom themselves.
+ */
+static inline unsigned int
+netdev_get_alloc_needed_headroom(const struct net_device *dev)
+{
+	return READ_ONCE(dev->needed_headroom) +
+	       netdev_get_tx_extra_headroom(dev);
+}
+
 /* returns the headroom that the master device needs to take in account
  * when forwarding to this dev
  */
diff --git a/net/core/dev.c b/net/core/dev.c
index b7757f91fdf9..d44e7a24c1ac 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13724,6 +13724,7 @@ static void __init net_dev_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, num_tc);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, mtu);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, needed_headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, tx_extra_headroom);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, tc_to_txq);
 #ifdef CONFIG_XPS
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, xps_maps);
-- 
2.56.0

