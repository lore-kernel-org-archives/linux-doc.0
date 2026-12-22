Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956301;
	b=VfopExzPxwVMKDMkvREea7sjR3VBBAcs2DSzYLUiBFj+tLTkHE6JBSXrFGujJu3rK8Vb
	 d2uZI8HaYnTgw7j2hyvW2JBeKpy3fxfr1Ok9jNg3n1B2cZl8XzSUQqkvS/Tm9yH50N+WR
	 arplZ5ZuMsZBitNYVC2cyFThmMjes99CGtNwszo1RvPDhLKQ6S9QvFM2Cj2mVgFDhTyED
	 vyi6PlghunvmZEYqvHOrtDIaz/ca21d1uG/2suu4dtCeG/Z+bk2MFL2wxoWHUULBtLuoN
	 nEqWCTmhkjv8qD40Jr+f3tZ5jg41n3tLg+N/7zkgqus7O1TZ5axZsGVQ5+ZwHZuoHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=;
	b=AK+omCY52PQ0oXMXhE6lzOXm7p7NF+C03fZIu1Pjxl6ifm9ABb4eToZEIdqs9lVBDZOH
	 nZm9f+/chaKNBGlfRIhwv12DtOyHJ0amF+o5l6oiG5F3ZJDyl50V0pw46bAkKtCuzRLDW
	 hEp0rYTNtWum/1waF1VsWTBJErcAwlrwcoWKinZILcEYHy10u3vrxZDyAetFwsBP1oWOx
	 zQwC/u3tqAkJs58B3pgYWiItOksim6CkjtKYkLN+egkLxuXMTfo8wz5KxIMqq0+9D6pUn
	 LkJwXAnZbVqtkXmt/iTWL62rvK8ap6m843CPJM4AKfsV3oARd58wFL238NuA9ITYFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJHt3Bim;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B81606A68F
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 16:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B81606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJHt3Bim
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so585655f8f.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956299; x=1798561099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=;
        b=qJHt3Bimg0SqP8lGk+15YB4w7I8aQuWpZ3vTtsumrI6Ahn+Zexgye5OuAqgoFYII8R
         JcRauJ2KZrl9cPcKL3tCn1ENaswZPgLnb6XIiRsJev3f//ZYsqWeL+S94HQ4lEUmPfsY
         xPTmk9+07UuDhciTWrVZ/WlMxJb9GTjgf+fT+ODp/aJAMNYaQtlnkJqZc19ZBUtfD/9F
         Ix6TnyVCj6/Re6ylaEwjjFA5dPPpIrEzQCIiOu6k1ZswrRXIPD4QjvGb9fEpsrfqTpTo
         +SuDh1YwzsaVb3yXUy7nx6JLbTc6uBxKufygq9yv/s0CCT+h+cyKGwpZt4CKKT+HDVKd
         PJsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956299; x=1798561099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwmZZAYHf8XStuo3pZ6uTxYyRI8OnyvRnXSTS9dXbGM=;
        b=MSCW5CZ1ve5vcYV70qJkIgpmX0cNooeH869LzBfkOVXOe0U7/ABJ0ITCDDlYZvwYYP
         G4nmOs+oThpbx9SB+O9xRWe9zReyDCbK9vtkIZj35nZO/TizCs/dwIEP+Wi/FUnyYWPC
         MGE9GxRCn9EMpZEpPTuXRpePP7SRBeNYhjBebVEAje11wK6gzJwSLYf4Ym80gcVNyeHi
         uzmYN0ZEuidwjfcIaQTyNB6jDONQByjSbEvHS+OENI1ROt0WA4f9NsA5XtpstDn8r+R9
         r+/aw6uWX/7uhySuwdHS1CL2OlofiFhZnFC75CHQWsgRxxJMYpGzEAdxMveJBHuuJGX3
         db+Q==
X-Forwarded-Encrypted: i=1; AL+hErHMiNPmZNGvcMpqSj6UkzsrrXDe25kHKhmvx09oHVPfzTBOZs2RA/kLkl7IQhEXiE5RkIFtZ8CSHxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHabsV0135J2FKe65hDkMGz18fHOYEbTyV6UMcxpZqMmCiaD6Qa
	yywiSMsThS+bO2umWpw7YZKXXENe3Zdyq5wMuk4Z1UPQVR/aBZPoskCO
X-Gm-Gg: AZFdTZfmdm0qKlOovRHMtdb4tR43Cy/cG35Lv4gNa57PiKky5UNHBMQRxls9KfM9Sm9
	rqTaYXT1YClbqVRiEhn/jdfbvX4OAD/kVgMPiZEAocbCRBm0Wa+cKw/jFi2/MSIE2TZrSgtC9BG
	BjokiCqELVGAOiH6EQQmjdxQ2Y4B8ZMxfsusE8aOWTkhQRriC63UUZlG3p90Nx4w3NN1froch/3
	BSyu/cNoaGXa/iSjihunv5cqKWtExU2sgw0xaWuTOYL0AN/NksQ7fYIhRN1VEhNVmr66n1DAHTB
	tHK1NaWHQjQWWyEy9tLn9Ci5fVkxKbpivln25pvTXN7wQItVvzNrBTZuF0gx5Q28HlTck4gbmJv
	VnsglKfczL1IRppIt/a1riDYPMFNsJQiR6bi0rhhRXpJOFJeIqtPDAQG80PdDbAE+eM18AZCA+e
	nlTNDDGfLxKta5dWvkc7PSNXLOTQ9BpQljqo6XRNIKtXQ6q4xMo4HpnoKeg3unjKzjM92Mg//gu
	4FSyvnz00XCn6JhmU470U+Y/1/Sya+nJkxr/rwFGb0Vuj2ATfqkUimvuQx7NmQXkZvV6q0Cl5aJ
	L24ntB/ihKoCRWRSK5pYSTf9N3wmXOYlJ4ssgJDELoTieP+O8BWHABoh1KBfoQKcYLDHmmO3jNm
	t+X/sIbvMmnOYrCzIr0nt58iv
X-Received: by 2002:a05:6000:2c0b:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4effbcc8808mr5245245f8f.31.1797956299345;
        Tue, 22 Dec 2026 08:18:19 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:19 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:17:57 +0100
Subject: [PATCH net-next v27 01/15] net: phylink: make PCS phylink instance
 access RCU protected
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-1-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5548; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=8K0gDbPeNhbY/zxY5eorge6m98LDYFWaIvanuJka6UU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqK/RU9UdYr4OZb8h11x1/wye6lqXkP2/VnEN
 xCWchEFGBmJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqivwAKCRCsAB0Jrb/q
 1+W6B/0V4ni3R15Pj1yavyHubzqI9rnBHbTzuX5a2vzxXltduhGBYJuNCZcp1qs7xk442di9fQS
 Mgq+wseaA6JKPxKAgCXCWDILXtAKO9SNq2Meds6lqC3rtxfsEcKSTm3HE4fhJwvbo24PO0uVzvb
 A52XvL+2pFnlneakIBAJNRrP8cHa302wSc6KEGz5atmi0xGMq3OPfaS85ImVvfgfYwBILjeIvfK
 221q5wDz40+NGIY4bBzG8ojfAK2AuxvMT8GObspdGdLnNsN9G4hcHlnFy6/BZ7XsTaT6BRiHjLZ
 WZIy/MUWgys+1y3u2q62sdtW24tCLJA52Itb+WWXAqDa4Tk/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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

Disable resolve work in phylink_destroy() to prevent the PCS association
from being restored during destruction. Clear the association and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls.

To avoid introducing an RCU grace period wait for each port during
multi-port device teardown, also clear the association in phylink_stop()
and restore it in phylink_start(). This allows grace periods occurring
during netdev unregistration to satisfy the synchronization required by
phylink_destroy().

As a result, PCS link change notifications received while phylink is
stopped are ignored. This is safe as the link has already been brought
down and link resolution is triggered again in phylink_start().

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 47 ++++++++++++++++++++++++++++++++++++++++++-----
 include/linux/phylink.h   |  2 +-
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 23a7479e37cc..cd23743c71b3 100644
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
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,20 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	if (!pcs)
+		return;
+
+	/* Ignore just detached PCS */
+	if (!rcu_access_pointer(pcs->phylink))
+		return;
+
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1294,11 +1312,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
-		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+		phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2072,6 +2089,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2159,7 +2177,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
-	cancel_work_sync(&pl->resolve);
+	disable_work_sync(&pl->resolve);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	kfree(pl);
 }
 EXPORT_SYMBOL_GPL(phylink_destroy);
@@ -2623,10 +2650,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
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
 
@@ -2663,6 +2695,9 @@ void phylink_start(struct phylink *pl)
 
 	pl->pcs_state = PCS_STATE_STARTING;
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, pl);
+
 	/* Apply the link configuration to the MAC when starting. This allows
 	 * a fixed-link to start with the correct parameters, and also
 	 * ensures that we set the appropriate advertisement for Serdes links.
@@ -2742,6 +2777,8 @@ void phylink_stop(struct phylink *pl)
 	pl->pcs_state = PCS_STATE_DOWN;
 
 	phylink_pcs_disable(pl->pcs);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
 }
 EXPORT_SYMBOL_GPL(phylink_stop);
 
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

