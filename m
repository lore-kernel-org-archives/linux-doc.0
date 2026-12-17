Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535534;
	b=iREkEemIOjjkbV0Fwi2bzlMup3cIAEYVJGrHikdBF9WeCQs1N3xqHUt/34C3B9+EF8M6
	 A5tmYhMZdapR6CTDlVpy4rFIlUgFxxGh+XhjbeVebqdzrMBfhIoJORs5BMGQjOV7LEctk
	 hWzmwz7da/7QM2mDTKhTg40tf46ThFhApihd1EI9WcchMByPln8u16rH46JV78JEQTHNx
	 uoUecLkleS2IzRR9uHSuCIy5XUpew24rW3AT7JNMFxF7m9yGFnM/wquvI8wAHA5Jmu6cY
	 6U67i8TozkiFT5ddLMTkwZddYO9vcfMIR46oBx1VR6eSwvlultpln9N5USiOC2X+imA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=s2b4YFCTMoJr/qmiHZiqWq1FQNR/dj/mprCAfbI1Y0db3W/i+LKBkqP/VZh8ZrinFRe+
	 SH4nsmZLZDzyjLVn6m/M6mGHrWx3uRo/dBGzY3w0qatxqSXZ5x0527Ch088jkJCr7/g+G
	 yBtULrgw5lEHDQfWZFFRb8tB3+LRH+5/DXzXbz8DpsSlYZOdr0m7fFTuOHfNoVPnl7s5V
	 2vkxCKkNSqeXWA72CoFWpYHaIYgbrD+LuzqFm5gZp3sD5s+qBdiNPU2xzte2AkhMvVaXA
	 WH0KivfEY2Ta9kqTQ7BnyJCh8tJgIo6j2D1oRaOo95HdwwJjG6fpNFzMWkStP4wM/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0C4606A6B1
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0C4606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f55f911e36so3175255ad.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535534; x=1798140334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=e+CN7rQLkeASt+C6z5ZGMp/hdCmBmWZpYWU8tn+jzNL6CSWHAGUBn1ZFDSy+iBL8P8
         xwHKdKvAbADRbYlkdQB06pvHSZNTDuX6UP58uljjmNl+ANF9d/JSqWPXN0l888sBWLH1
         FlHZm6u1GD3J8EEecpCCwkxx1VVOVXscKlAzUe9OT7JntttG5Qk42088+5LutJQtLroX
         qufZ7xkg/AbQg+65WUV1z40Z7uN5oXmz0lDr8CkAXwEvd9ELwKSZJ3HMT43W1tRa027i
         KdibVRno47j8037YjE3R5U1R5/Q6yWDNLYQhsFFIpCDljFfqKk7G6GdIy2TitAeJrU1y
         1tdQ==
X-Forwarded-Encrypted: i=1; AL+hErHfbuf4+T9YDH8v2aV3X5tpPNffjvly81qTrqQnpE94SmjUQeh5SNe6CFx9qULsnmahfQ/aY0lYpSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6zKGDnYxnO2uEn9sURvLb7/1sasxBCCNtRve+nPD3D1fe+1TK
	0tI5l03ezQOl0tcSO5M+3LBoko4sOmyiOeLtXZFE05ZEpvqvSJFXyuNphYsbiRdKlCLW4gwP9kO
	D+SAF6eQyua/xwFR9ofZMSKf32M/tjeW4rbHZYfSbL66WmYhC2NsOJ+30vO5uoNrrPCT2mK3bco
	HCdur1S+Xoe+yDk1Ge7ITpNJqmBTkxJK9A3vQKi3fCXw2fIVhaonb2+lpqMjkoA5aZKfxEB0AcC
	29ovU1t5Lr9rkDs8mMy
X-Gm-Gg: AZFdTZc8b4T4dsLdlQeRib550/rIIB1UdOjuFsQAYT6TGufNdqLC9oZDzfwyeYmbNqq
	hOdCJffiEFxRMqE5yeDBVpsIeT0StcOgCtwa1gGtDBuheltnVaY+ZUObw+IKQJSnIpeTm79WaGI
	jV0wRY/ubVAr8XEPSArj9BCaNehKyZwF73WG01c1MUtFzMvY88P7km9iaoxHMDFtPbGsGED1XGk
	WVvSZbFml6igWHOTlbv89JcLQabo1lxGXQhH/3WpzBF5MORejWofj7dKZ/aTw7nSVuOnnG45n+7
	wA48a6HS1g/AvHes6P35JpN+ks6kf+Iwu45kFgUvIJw8HVO3wLdNPe4/NXWavW/xVjZB+/rIXVN
	i0Xl5kS1ABndHGgZcbuqf7f3gz1uakQEk0oF/UtOOc66YRiqnK4/ZwS2QD2TQ+WceUOyRQUWwUw
	XZspbcI07las+aq/f2MUKwbonQvy45n5DQicP8zwhyEd+hwHoI
X-Received: by 2002:a17:903:2b0b:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f53b43805cmr26578425ad.13.1797535533801;
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f5474fd8cbsm1205685ad.28.2026.12.17.11.25.33
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso261175085a.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ONaFETyD7SMkdSYDlspYwIZKikTwMMOUuGhbe70vM8XwGEoAgURQThaYsUCeF/vxo7
         KZlgfA1B4RlcmmZ9eHZH3j4kJXzQhloZLO56X7vhaA3Ar2c8PznurRsIwVLrIQtq8Nue
         HSu42MGbUtKWU6v53coJwKV5duCD9AnIgv3RI=
X-Forwarded-Encrypted: i=1; AL+hErFVdZDv2zgOJ2/4YnEH4ggOcu3qHdHeWsfCnRfalgty8opScoLeWrQ+oOSjI2vcsbvgCHRTmyozO3M=@vger.kernel.org
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837186585a.23.1797535531843;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
