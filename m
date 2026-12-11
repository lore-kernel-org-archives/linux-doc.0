Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955388;
	b=udQF3GwZQyjrFoB+zwMKXf6bgVlA4uJZtFZg9lDgYZUn4gniI2AFdOUtwX9iFiyn8bGd
	 gM/5JTh43RPLYRLVb4xbqvORRsM2G/6DHpuYzoxigcPGhPCyGcq9rawxLavqVyUgZ+OEg
	 79sdJggPhfHw38u9uZCc+e+pM/6QsdjKUtV2/odYxnJ+qQuEDOAyE0kuPmXpOsybr1uOG
	 5PBOY3ghIP7DaNKssWYyykxzk3nN0c2HT3QEss7igmRZdbaLB2PMZ5yzd+Pn2qu1GX+44
	 GTkm1hOJIe7OMUWh51OsZQCfQzZZp+kZMWuJaoPLwj3HrYzA4ruVuuwqfAm0g9mZmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=l+Zd1eu+V6ZNZEmXEyxfSnYm8FRFeON6Ax6KtSpnqYg=;
	b=gI6ZhgC4HVAW2+53cvYNvBG3FslrnW38vbkRhOXdv3dzkxsDa1Pu30LY9wY+gjsOqhQV
	 YPNwyh4jGz/d4Cf4qwq/vicyhmhTXI2ta36zPSxuK46IuFR08YwtdSM7ZPHVhNIdfwmTY
	 xJLZYfgxvw+Ojfz+EeqA8Gbwb0Mf5Mc7KIRlpBaAyFPhFzR3ycdICpc36pRKBMlXCH5Lt
	 5r6gMBlOO4EqfB/FhwZHxLA88anojwyThDq5lUZ/ySjkWTm4c2gm/gOMXakLU1q9nm3+f
	 mSZRviT7h+whAQP0I+aB+KBNztxD0+rjIj4J4QU7vbJWBCw3105qc6JZOblOOyM0L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iH0n9M1c;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A4606A331
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 02:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244A4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iH0n9M1c
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85d630e451aso597518a34.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955387; x=1797560187; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l+Zd1eu+V6ZNZEmXEyxfSnYm8FRFeON6Ax6KtSpnqYg=;
        b=iH0n9M1clDPdNZL4Nf9aqh46vE9qPVtkJTVaC/A2DCdR72BKNFL1+DoSpQeeWxPGUb
         otf/A0QJvfH9KkYOhN6GqKtPiSY0vUEu9/P0uLH3kJsMpbSX8wW0UZkcvWDlbYJ56Oig
         0DjBhocRORwwIsUaG8eMXmwflldQKRY+i6dQ7Dqr5etNiXe79KDcGhl1RbbZ8kCe2qnL
         LrEmhNH8ogqV7+Y7ahiOI/kc+td9UhUNpubGhObyCf6v6VyNgAKcEa7f7R2FShMZe4mZ
         hxSG5BkSogpq0FPTaUg2otj1Yeyxg+oTZBMO0q8InCNyR/gG2EgQ99oGjgL9pGZKnPnh
         GKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955387; x=1797560187;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+Zd1eu+V6ZNZEmXEyxfSnYm8FRFeON6Ax6KtSpnqYg=;
        b=UbL3pEJ5O6yO7OHgAgJ4uit53v4AsLApISvMmpJYhD1jWBlB9tJBt3sPOCelE/h8Kg
         RVu5qdaPZMtPgFV85pqe9Z9kiCvpnzzKTVOHPWljOozcj8cxX9SR46bzP7qyXn9nkeIx
         ZzHgDaWN/027/FXy7vXF9wgmMvNPdK9rfGZ9/ft66iGsG8Yzyqe/nrejXkmNWIxXnW4l
         KGi/t81g4X8RqqdgUEKMpLMhmKMgmo004PFJoZX7D4SBugBTtlzozRpBoda56YSBovpA
         8J7FOjzkmQSQnXIO6XpIx5SQHbeQQpuYIvkUVUIGts6CSUMhNNIGR+xn/bC+MqoNZCC3
         HDlw==
X-Forwarded-Encrypted: i=1; AL+hErHvSyulsfExWHI7fZqFlRXEGSvj+r7tjp9dK2ElhR5/9mwNPGnHDxutwyxdtsS7G44foZ8FdEkE4EA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FMZeFrG2MuOZcKdHaL0tr3r8Pfgt+5/AdQIEkJf+f9UvKwAHB
	4WbclQdDVr4rUCctmKB/4it9azCRPor8TrBheYN6+aTJGD6nccniWrr74S0tDzYCcCd7YY0mzme
	eeCnnlSo/dHKq8N3kqQ==
X-Received: from iobgy2.prod.google.com ([2002:a05:6602:6682:b0:9c4:a4a1:b54d])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a16:b0:578:c3ab:6abc with SMTP id 5614622812f47-57fc63190e9mr1354799b6e.32.1796955386814;
 Thu, 10 Dec 2026 18:16:26 -0800 (PST)
Date: Fri, 11 Dec 2026 02:16:16 +0000
In-Reply-To: <20261211021618.3608436-1-starchang@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211021618.3608436-1-starchang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211021618.3608436-2-starchang@google.com>
Subject: [PATCH net-next v8 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Star Chang <starchang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Wi-Fi, any station that knows the group key can inject frames as
group-addressed traffic ("Hole-196"). drop_unicast_in_l2_multicast
already drops unicast IP packets received in link-layer multicast or
broadcast frames, but ARP is not covered: a broadcast ARP request or
reply with sip set to the gateway address and sha set to the attacker
MAC still creates or updates the gateway neighbour entry, so the
attacker can poison the ARP cache of other stations. ARP requests are
legitimately broadcast and cannot simply be dropped, and
drop_gratuitous_arp only catches sip == tip.

This was found in an internal security review and reproduced in a lab
on a WPA2-PSK network: a group-addressed ARP reply injected by another
station changed the victim's gateway neighbour entry to the attacker
MAC, with no kernel messages.

Extending drop_unicast_in_l2_multicast to ARP would change the
behaviour of an existing knob, so add a separate per-device sysctl,
arp_no_learn_l2_multicast, disabled by default. When it is set, ARP
packets received in L2 multicast/broadcast frames are not passed to
neigh_event_ns() or neigh_update(), so they can neither create nor
change neighbour entries. Requests for local and proxied addresses are
still answered; neighbours are learned from unicast replies to our own
requests. Gratuitous ARP is broadcast as well, so with the knob set it
no longer updates existing entries; this is documented.

Packets that would have changed the link-layer address of an existing
entry are dropped with SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST. Other
L2 broadcast ARP, e.g. requests for other hosts, is consumed as before
to avoid flooding drop monitors.

Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Star Chang <starchang@google.com>
---
 Documentation/networking/ip-sysctl.rst | 21 +++++++++
 include/linux/inetdevice.h             |  2 +
 include/net/dropreason-core.h          |  3 +-
 include/uapi/linux/ip.h                |  1 +
 net/ipv4/arp.c                         | 59 +++++++++++++++++++++-----
 net/ipv4/devinet.c                     |  4 ++
 6 files changed, 79 insertions(+), 11 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 671011c74..98043b976 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2253,6 +2253,27 @@ arp_evict_nocarrier - BOOLEAN
 
 	Default: 1 (enabled)
 
+arp_no_learn_l2_multicast - BOOLEAN
+	Do not create or update neighbour entries from ARP packets that
+	are received in link-layer multicast or broadcast frames.
+	ARP requests for local and proxied addresses are still answered,
+	and neighbours are learned from unicast ARP replies.
+
+	This protects against ARP cache poisoning on networks where any
+	station can send group-addressed frames, e.g. Wi-Fi networks
+	where all stations share the group key. Note that gratuitous ARP
+	is broadcast too, so it no longer updates existing entries.
+
+	The interface is considered enabled if either
+	conf/{all,interface}/arp_no_learn_l2_multicast is set.
+
+	Possible values:
+
+	- 0 (disabled) - Learn from ARP in multicast/broadcast frames
+	- 1 (enabled)  - Do not learn from ARP in multicast/broadcast frames
+
+	Default: 0 (disabled)
+
 mcast_solicit - INTEGER
 	The maximum number of multicast probes in INCOMPLETE state,
 	when the associated hardware address is unknown.  Defaults
diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
index 6032eea25..4d933e05b 100644
--- a/include/linux/inetdevice.h
+++ b/include/linux/inetdevice.h
@@ -139,6 +139,8 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
 #define IN_DEV_ARP_NOTIFY(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_NOTIFY)
 #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
 							  ARP_EVICT_NOCARRIER)
+#define IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev) \
+	IN_DEV_ORCONF((in_dev), ARP_NO_LEARN_L2_MULTICAST)
 
 struct in_ifaddr {
 	struct hlist_node	addr_lst;
diff --git a/include/net/dropreason-core.h b/include/net/dropreason-core.h
index 8810942ee..6ade34e96 100644
--- a/include/net/dropreason-core.h
+++ b/include/net/dropreason-core.h
@@ -196,7 +196,8 @@ enum skb_drop_reason {
 	SKB_DROP_REASON_IP_RPFILTER,
 	/**
 	 * @SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST: destination address of L2 is
-	 * multicast, but L3 is unicast.
+	 * multicast, but L3 is unicast, or an ARP packet in such a frame tried
+	 * to change a neighbour entry (see arp_no_learn_l2_multicast).
 	 */
 	SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST,
 	/** @SKB_DROP_REASON_XFRM_POLICY: xfrm policy check failed */
diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
index 5bd7ce934..52a44d7aa 100644
--- a/include/uapi/linux/ip.h
+++ b/include/uapi/linux/ip.h
@@ -189,6 +189,7 @@ enum
 	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
 	IPV4_DEVCONF_BC_FORWARDING,
 	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
+	IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST,
 	__IPV4_DEVCONF_MAX
 };
 
diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 3bc8db6cc..e77056468 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -715,6 +715,7 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 	struct neighbour *n;
 	struct arphdr *arp;
 	struct rtable *rt;
+	bool l2_bmc_no_learn;
 	__be32 sip, tip;
 	int addr_type;
 
@@ -802,6 +803,14 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 	if (sip == tip && IN_DEV_ORCONF(in_dev, DROP_GRATUITOUS_ARP))
 		goto out_free_skb;
 
+	/* Any station that can send group-addressed frames (e.g. any
+	 * station that knows the Wi-Fi group key) can forge the sender
+	 * of such ARP packets, so optionally do not learn from them.
+	 */
+	l2_bmc_no_learn = (skb->pkt_type == PACKET_BROADCAST ||
+			   skb->pkt_type == PACKET_MULTICAST) &&
+			  IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev);
+
 /*
  *     Special case: We must set Frame Relay source Q.922 address
  */
@@ -853,14 +862,19 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			if (!dont_send && IN_DEV_ARPFILTER(in_dev))
 				dont_send = arp_filter(sip, tip, dev);
 			if (!dont_send) {
-				n = neigh_event_ns(tbl, sha, &sip, dev);
-				if (n) {
-					arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
-						     sip, dev, tip, sha,
-						     dev->dev_addr, sha,
-						     reply_dst);
-					neigh_release(n);
+				n = NULL;
+				/* Still answer, but do not learn the sender */
+				if (!l2_bmc_no_learn) {
+					n = neigh_event_ns(tbl, sha, &sip, dev);
+					if (!n)
+						goto out_consume_skb;
 				}
+				arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
+					     sip, dev, tip, sha,
+					     dev->dev_addr, sha,
+					     reply_dst);
+				if (n)
+					neigh_release(n);
 			}
 			goto out_consume_skb;
 		} else if (IN_DEV_FORWARD(in_dev)) {
@@ -869,9 +883,11 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			     arp_fwd_pvlan(in_dev, dev, rt, sip, tip) ||
 			     (rt->dst.dev != dev &&
 			      pneigh_lookup(tbl, &tip, dev)))) {
-				n = neigh_event_ns(tbl, sha, &sip, dev);
-				if (n)
-					neigh_release(n);
+				if (!l2_bmc_no_learn) {
+					n = neigh_event_ns(tbl, sha, &sip, dev);
+					if (n)
+						neigh_release(n);
+				}
 
 				if (NEIGH_CB(skb)->flags & LOCALLY_ENQUEUED ||
 				    skb->pkt_type == PACKET_HOST ||
@@ -890,6 +906,24 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 		}
 	}
 
+	if (l2_bmc_no_learn) {
+		unsigned char ha[MAX_ADDR_LEN];
+		bool changed;
+
+		/* Only an attempt to change an existing entry is a drop;
+		 * broadcast requests from other hosts are not.
+		 */
+		n = ipv4_neigh_lookup(dev, &sip);
+		if (!n)
+			goto out_consume_skb;
+		neigh_ha_snapshot(ha, n, dev);
+		changed = memcmp(ha, sha, dev->addr_len) != 0;
+		neigh_release(n);
+		if (!changed)
+			goto out_consume_skb;
+		goto out_drop_l2_bmc;
+	}
+
 	/* Update our ARP tables */
 
 	n = ipv4_neigh_lookup(dev, &sip);
@@ -953,6 +987,11 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 	dst_release(reply_dst);
 	return NET_RX_SUCCESS;
 
+out_drop_l2_bmc:
+	dst_release(reply_dst);
+	kfree_skb_reason(skb, SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST);
+	return NET_RX_DROP;
+
 out_free_skb:
 	kfree_skb(skb);
 	return NET_RX_DROP;
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d98884..bbafe651e 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -2089,6 +2089,8 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
 		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
+	[IPV4_DEVCONF_ARP_NO_LEARN_L2_MULTICAST] =
+		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 };
 
 static int inet_validate_link_af(const struct net_device *dev,
@@ -2690,6 +2692,8 @@ static struct devinet_sysctl_table {
 		DEVINET_SYSCTL_RW_ENTRY(ARP_NOTIFY, "arp_notify"),
 		DEVINET_SYSCTL_RW_ENTRY(ARP_EVICT_NOCARRIER,
 					"arp_evict_nocarrier"),
+		DEVINET_SYSCTL_RW_ENTRY(ARP_NO_LEARN_L2_MULTICAST,
+					"arp_no_learn_l2_multicast"),
 		DEVINET_SYSCTL_RW_ENTRY(PROXY_ARP_PVLAN, "proxy_arp_pvlan"),
 		DEVINET_SYSCTL_RW_ENTRY(FORCE_IGMP_VERSION,
 					"force_igmp_version"),
-- 
2.56.1.987.g2ec0ab4260-goog

