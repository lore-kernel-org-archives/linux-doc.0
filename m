Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737776;
	b=EbqzCuZbWcVQzVdN4F4/aCGj2PRDWyop7ooYGo8OQAIiWR+aSegX0gwPQNyq2qJ5lTvz
	 SolMn62fMknoURmrs6L8Sahou48SAhJwZGtPptvSIacml5gursfAxUavaST3Bh1xCDHkW
	 kqW+1vwtgAUmrYIHKOsFCZiP5iIfuUr8d4c56xSVHN3hp9KRcq1TmintMSvJrlcbAi4Bt
	 j2r+EZN5wAE0gGGDHkl5xsdiS0wsCaKMEUAorVAR3HxRJvB8AuPgBSiP7qvTvhTo0sl8S
	 jpr9tVEd8uRXSteSKw2WuS4OSRbomuelRZv5Ivn+FglRfK2LNOMAJsvuNdBOM5up4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
	b=bmzEIR9Jq6Eo1Qfn3LRIVmbbBUIkV0BrkM2xasFITm3KS8JZsBNGpGEcivxRtdDsNMnc
	 kbT6b3fgzH+szrIAuXAgheZuG/Pqf4Ulh7iNqw833LTOy4JgST1GmGqTERGpiLPjhA0nz
	 qZLiFXvRj/aUNHjLDH5Uiri2+PwtALH1XOtw2CaCzSpba2bOo07WodMNVGFclgxZoT9gm
	 5gATuF2+464rkhWu5xxkn3eXEDBwxOcxGDock9fumreH1ExLhPLv3ucXtDSI0ETx2UCuT
	 0hA0XkcAewyuA0zFvT7FwpiwX6Nljk9Yo7O/Zeg8wSXLMq9cQTiqG+yEjQIB9ac5prA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD625606A686
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD625606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWVuHlk2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so7649665e9.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=uWVuHlk28OCalak0/1Xc76/kc3MVb9itwNUIyBf4df1g8rm+0caVT6tnk0ouAohQoL
         kTGGRUULhQWMnkJrGvRY9R7+qYSLlBRRTsS0/+0CXSUDbgWpi0iVb6fUvipKNFxFNRx+
         KspIufRPvVAUiOSJ/TExEwOHkrQYqHAzdLc7Q2lrY4ZkK7N4SXJZ7gT37zPWxsbpBPDY
         WvsQm2GWMhWKwQeO8kwTiKsUuZCc8h4Xl53RgmpvEp5zNcOuAd/wC68avhkqAimamGdT
         H7CfCKBHgbDPCdBtUDu/F61Bg3CqPaGUwqHUt2v7EBXscEgWpQnF62w/foMJkNJoPnz4
         vPwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=cttL3ntKgGAtvg12DZ1jULRq0q7kR3cnEcILE7qm+27zsKjiu/XCV3rSUb70tA8tm8
         oTlWyA4sCJF7H4YtFyLeNYG3YiRqV3laz3bfqHq9cykoVVMzfqI5tp8mOuJC/vdlovw5
         rg1eS/q5ub82hcXMadB8nlr1iEEIYk0n1M6r3xAYb7xMeQB1tTHdWZGERGhHgLHwX3fc
         wNNFlvirRIAXbuBgmT4p8/gSj4Q2MlRnPYh0T+axJEuWO2Bs4q5m+LPzQtDfQy5oTlVP
         q6pmj1KDaWG4CopHbrVdV7X4MouXuY1+LTT8L9T8lKneZ9ajB1w0lH5ntA6O9GZQbolR
         dsxg==
X-Forwarded-Encrypted: i=1; AL+hErFuCh/TVKNLsGk03Bakk0IM9nq0IuV7bZ3oDTQbGmPuPj0OUXoqjXesMyQp4FL0/V5In6DT0BHk22g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z17lPl0gExrwluC+2MiaN8uMEB7cdQmaNa8KcSQyJxJcUMgRA
	qgzgRdDtYKU0S/kek9nGzs/06vULYmLoTnfoUP1wk148BzkAbJvGDoyf
X-Gm-Gg: AZFdTZfNCwYVGDxg2UD0tMULjHg9sOW7F09fhmmFvylMkmk69Um2atumk8YHSxFzjrf
	P7mISuUIUlxawO7S+7AE2rpElVH1XFv9zirQB/BVWX904fXeBiAUlET8B0lf9tj8RN1wodoXR51
	BYFAG9fGoUQ4Ev1vliDeOtyX3zFIut4SPx9VaJts6vC2nlZqjdr46r7EwSBAaozwN1jddkWq9r6
	ix1g9ep+xp4ckL2+2OoxxCvRE/OZyTZrlW20NE/UNEo/iiHgSNmd1CP5JSC/5hTOPz9MxrI+Ps4
	4EJSTcdzOi0BzTd3KfEsyOROK1HmmlQl6W+8j7X0IvdER4XnJ/HlP9BYbs4CWEMcJlO88ny+TdA
	nRfxJxSNSEpaT5GIj4hnHb4AagnzsI0gDi4GuQvHS2IGhL/4USigz9AI7Qm8KMD9YJuzV3cnT5j
	/jV9vLRPn7aZEzsslBdQ7itqBB4bSZPKjfQlP2WeOv5DQw51br1YobT29QuYK94PkUtnvb1vl3R
	gXraL6axPvymomkS9pRhZBmZ1Hhg74bzLCIfsVmN14D7DWRmX0jlGzg0Heu6mdO4D3c7hXPnEnU
	nYFepHFgscSX7Dn0eQnSNu1efhP+M21h8SzMGuR+l3Yvj6W3KHQ7xze4F6pZqYXaCUxRwinUNrY
	TRIS/nC067mABzG0akA==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..b2cef28367b1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

