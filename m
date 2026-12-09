Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844419;
	b=hKuTkSutCa2g2Fc66rJOotilkReDn0nhPMNNUHr/utnWmn5rvz4uu0FSPmGCTDzicsao
	 v0+yg1jkuWmTVPmavgq0mII/Hi3bvMKEN201wwqDYuyL74e5hdVi71vPyt0ISj0Ufo0Up
	 lFlBBTkL/uXSAN3DbVCbV8uHFbKypEI0wPR0IguDpKUidwAQZ7VPZPA9Lq1EGiSCW4ztS
	 bLcES+TLSL+CSLSyhW79aXDrZKF6DSl7PDIHwHh8qdE0kDjCMPXrI0POYhnANvACHBln9
	 /vVDa7/B1d1MLfaOeNuhvdQZrEd8Kvboetxol9kTO3ErYs/pibWh72hfmdrmoT9ne4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=VMW2GMulY75sxrwzMGe5ByoNBLKX6/l9xymGoyX6/QYmskFwdftw1cdv5NynJS6iBjTB
	 +m24QVzwNpJ3eztdEcMNHeK/e427rmp6POl/xW9BAcPmg0Rm7r/XUsImgFsw0mjsGC1RJ
	 PbkQYrwr34j5UwCWbhQogCidgKcYNgE1eXb9ymLOsDboiC4VFrhDsgh1OyA+fdGUZLZiD
	 UNzNRmIYl8Wii4mIGCZIUDIJQk5+Z6y/W1346R8K8FMXlpQQD+qSdoRVVyMGCc/a87MHk
	 VVdIBXDlApAIGrtUPUmT26s4XhzoiDsPJRc2LlT8QfVUSSIZc+OXxPXHf+YfwnoaTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msJxMsIS;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214A3606A680
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214A3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msJxMsIS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1134151f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 11:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=msJxMsISVdHruxeGNzWWhsYs/8J+nlxPuHictdzKFss+VgBc98ZS6ymFENTZm/cyOJ
         9BJbROzJlXMJcLkhBEiy7vrcnCAT2AT0VKAiVsY3FuOKsMeC1bph4zPiG8/V+ZM0q4S6
         kEj5gruDpfbJlSYDzNK1R6VvIp9h/KU74T0BG8TQ8XmMxVANGVr2b7EhIy7TBnRLp/Gx
         eJnQJx3ww1FeIqADPWjGwnOMbIBsBfPc5RFNz45PoP7Oi0pOempaz4RqmoXMpwgRMkVC
         mk7PYFx8oVN2J0EuwMlrGihVYQ+oZW2ZB+8pmRKz7JJ/HkTT5n90Ibq2DZb0rWuCBQEp
         K/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=m3IO9EAngUNXj8gLZivFEb6E0i6SepDiT02rcoFg2qPeTgUgExrFN3skQgeY5N1jjK
         +w2/vdfVYkqi6hZX+eKOJ7Elm3o+Dp2Mq1FQQK+ioXgXhjD5Upbn+G524TvbukFqXLib
         /NFs45QrKOvCBQdlV997FZeKMWMlXCJbnkSHQEsq3z0avqXa4wt6ndRlAR9OH3J7gPwH
         nG8avP+p5HxZ5VvHtkfb5ESjo6jRWzkWmWA8OtfduCqm9T3OBD/hPXxbGh1rs6RQAq2w
         vfEEFghuyrnHIiz5iMXpjqcUGKjaeG8LlmDWmLucG1CICzvEZdTPXSJzNlJz1Ez2yUtQ
         b56Q==
X-Forwarded-Encrypted: i=1; AL+hErHYMvCRGiLCoFMCnvfT51B2/z4a8trpltTkTwMaO8lSBdpIGJZFAE+R9yNjKs2mChhkuET0jQ8wXvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuTmEVNjDYNqu6oOOaNW4GUsDudxld3A7k5fk1ILS+bkcyHg21
	MHX1B68jSJuO5lg9BgOIu2opO/+is7OMWi+ukvMmnJzTtqK6RGfgT5HI
X-Gm-Gg: AZFdTZckQwq5nu7AEnEEmzH8O3+iDXNzvwqlHpDNLPeO55rn8uLrYw/ovprY/SANk9S
	24BVhjKcnlrcKP25Jdzol/V++9q0SP2K2OUr7wwV6FQDGfMTOcAcyOlqtgnPgXqcW2LHJEChgAX
	zH22kcPIyC88kvxlGUO90CqqOlfuDhACnOz2oMF6iDa5y5m7Hv1ayC6h7oPayq90ieZOHs5Uz5D
	PhuF/zeTpfWipE5HhW07l51LowIML+fPFYRXHgwLmoIxymEb7YwX3wv3QQ0rEpJ2KQ196nNDebm
	E1VlkTOiXwfPSF7hAaI42QweOHB7iMpsRMhH3DJsaeH37HNqPJqtqY0wG5T3WIwXR2YL5fVI8vl
	8jipJdJ7oFw1cHifbexW5zi7vEZIzydXl9t/du/ELOqxOhPEquyhRYNkL5WjjNyOh7M3cxOsBFF
	BlVoW2r2aE7NF6iZsk9q2/Wemw36+edpviu22dZfczGuMEQQ2de+1x5FoUArjKvo/EXCzSutnAm
	b8iVqfilcg/cyzcduvlHwOq6KrDN81C2HWzaRQicJEmKRi3WRXsyCZmDqgzm8wJO5GTnrWmhnbI
	xTRBcuhasat55tGr14Xeu2V475PcyJRIMG09sfE+J9tFp/pDI7EW+R0h/RFsg7PhJUTqRbjTCwQ
	c3RRZhVTwpc09OLCRzdxPMILOByP4/DykrVg=
X-Received: by 2002:a05:6000:3101:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e03fc97ad4mr7661883f8f.4.1796844417469;
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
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
Subject: [PATCH net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Wed,  9 Dec 2026 20:26:25 +0100
Message-ID: <20261209192644.816952-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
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
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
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

