Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848486;
	b=bUfUkBN0gcrGXmrOhnIAD1lyanaSQ1hk1N6wBYM2TsSdHXydF37qq+a3Pb+EyTMFms6Z
	 nDaFyjcqlV90THSsq9yqBOT5P1VzgQXJPv6DrV0wBeixToUGhfS8HNuhnGLizD0NkAzA0
	 m1QOawEd/v5DoA+UHRrze1PdltTJOp0Vwvc6s4T9GpK9sBS5NDRiTO8JL9dNbslGRXjFy
	 jDnyT2nmGocOog+ABlP6KIoItJa6pgXB5d51W9zdmZ9YYGq9CPSZKNhOWml4oJjj6PyN0
	 9dV/oSYYeYVdP/kjGow+O21AvFcSmPZJoH1KEoxp6CcQntO5JAJdFzo7Py2CBo363lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848486;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=5S/dBMl2miqkSa1vBoNyy7rMiKA5EEXn9vYpItJ3EtbzIbe7W222mo8W1IfjbbIx3O5S
	 59NvMo2MARK0E7wCh3f32iCZfTI72qE69AwqFBvSsARKrp04mVnVo7jaLLpQXmRpJX+WK
	 DE+Bx3XqxpkmWS+NwF/DnDBUoKP55JyIEVaV+HoLF6TDTGouSrpB6GFNu3W63EdzqraCT
	 vBbKMs9a0LEd/09COVezSPaJnUeriYvTwea8G/NqfJL+Ozae7uO1FLAFwP/2WYToCMLoi
	 k9c8o93uYP2/35bRFpa2JVgCxJOOJaDsaq1MPzxlH9NPiR2MtA7bBZG6MRDVarVXEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D302606A6BA
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 20:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D302606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f11330e550so9196425ad.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 12:34:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=PXyuAPGf6kCIG/iWsNM/YEHLuOboLaZNJYiO3vaf8VnG4tcBricxLqQaQa/KgqQX3v
         a3PERuVFlEE9kbDsRySFwx8piLFh+NT++na/afsO6bbkwq3PR+ZBfZ3CIja7CZOSHLNs
         0K6a4oNdzfKYJralDzO0V9MbSW0Yts0jhsbyT2Wgm9+Mzrs0SGh+4gcowNHLYk5H1uw/
         ysQEdyWRpNkEzxFudP6YQTytbuV01TLUXwiZkcAh7c3Ehk/3cIGu5GA3715yZCrNH4V7
         6Yvg2LFngbH3xZnW9XNii7M8RnvtHUsJf0w8S+rqjtsm6xVOfa32EN765R5+jDCqMi9g
         mPzQ==
X-Forwarded-Encrypted: i=1; AL+hErEa49xgR4sVVZp8dOCSKWDhuJwxvHpm5rxjVM+2PAPHu66XOiZIWK3/Ns9vMqlepni9N2A6xFX+xI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeSIR5GOEiBljmoVbx5sO7d3s3D8DXo6df8/FKSRGBQw6wf6D3
	q8Qr8AiIgQpBatdWDbaLhAMeqLYz4gEaietPr9HAMWqPXm6cvuROtTNCpU3r4RfBrh+JLUiABPz
	CQMuLOtIchtvKHK0ErFnyzXplNXZukpteM/gMAtLkF5ntGjjYLlox+N+RfMd8WQgWrocIR4MHj/
	WoNdLK9rhTZ9q/xz2278iE/3CZrOotDg7LJrAU96giLK+9wEqcbA09qsdFVLjOHBrkEtzJI9V6x
	LCFRAe4+f2AbJEj1xCt
X-Gm-Gg: AZFdTZckJKn3ne5+diKeu0jgKH+wVOtYn9rr51GQN7VBU36Dn2B236tp0WdsCeVtLoy
	Bk8P2RQxcA9fYoJ+hTkQI3h0k2lBfbeUvGPwAugGhMdon3UuUNa28wcNrePTWoadH7HlpXKigbe
	jalc/qmxq7mVU+f21lOqzYMFEgd4QxygLJR7peHwVGtzXHsC/so6hsRmWewVq1ejjpQ5cTuo72o
	J0aM20oRx3fVi/lW7ZEtREBVS8C16q619BnzJu/VGdBsZIPi7qVdr/Y8bD+hdByL1yfBjpFSC5x
	fUvse7WkOc1SnkQl2GGZZCxii1wEZgIgs4aSWeByCN7YKDY0Rc92JVe26DzwepivhkL/v4/p17T
	unjH0uVwUCj5WSkzm09+S+27yD91C/vA5diMqZFo1PzehWkTc6StcdE+x9OEk6ffe
X-Received: by 2002:a17:90b:4c0f:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b86f312e22mr4487007a91.31.1796848482418;
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d239d4asm280952a91.1.2026.12.09.12.34.41
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so39557846d6.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=TNFd6oK2e2AVEjT1dvhu1TjAXDXENjWngIbHf/Wl4t+w52ox4VXyEytjcz9gUViIqb
         qEycOWol9+7vyyChs71bQd/yRFILRMZQHQsSsDAVPwxiWcjk4gSa6RYv7lg9398kyoxY
         77N6deu+gAzckQjBZ5BCtM33BbdJG+0hHqI/8=
X-Forwarded-Encrypted: i=1; AL+hErFKGfR+Uk5bA21lkZHPp+gsct8Pluq+mpB5RZ1mKjwrZ3W9kiduV9X3FS8rSkoGnGYkJdicL+bM1PQ=@vger.kernel.org
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57654191cf.62.1796848480805;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
 
