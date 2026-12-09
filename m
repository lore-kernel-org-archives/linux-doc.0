Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844421;
	b=j46XD0iJFImu/cekUAB0RoMXyGXy1JC3MEnhmBeqQJYbSRTzJ14zyS4uf2E5bR3o9lb5
	 a0tZEEZ9K8dVRoqVuflSBK8D4HrCfg8bBJz4VLMzEElbR4lb0GZqFmsoD+pfoqIaSGHHd
	 6soUb62zdiu/fIchCiqRpb6L1uQpzp2kqskiNg4umM0R7ztTdTjdES1+aBbg5ekoUrIkB
	 4Ta8ThV3/gDJzX+LwO8+cFdDum9kRxESak/grkJMugmvvzF2f/kU87ceRbGkrbKnYuH1Z
	 hHWrJQPSwRfoedm/+lDw601/D5jhhwlAEG09w8YUwiluEhrt34ZPYKpox8OOS7uwcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
	b=x61K4x35jPBSX7GlSNrwkM97sYPgoqhH0cRtn5QdbkT4+Oxuf4wffuJVv2JKzOC6wvp9
	 FvXvq26UyaIqzIIHWLNjTvx/yi4PGbncfNRJv0q07R0AaUD1JmUhXufDDHlSsp8it4dcy
	 CWc2aLeo6W3iIXa+eTuNee1zY5i0ognb4vbRxjaMiCaYd1ulFhQYKDpFrIDlPPokF83DG
	 iHPchkIhWBx7s9+4cAb4GzGfT8GJBkJm71jurVZ0vPvCtQDRjpafmah9RKTg4Efnxyf2m
	 8L79gDnTX6gwNnF3j0pdntFJsKt7pDQXo/VL00cRg4Q7E+5ISTSOpQ8dE5POiAUJbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/YfvOu/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEE4606A6A0
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 19:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEE4606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/YfvOu/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso762412f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 11:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844419; x=1797449219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=d/YfvOu/rBxojRujoufZl3bHZ6cgpdp5iHl7j/PFBYO6oQ1a7tJb1DfL7JBm5nx8+I
         s7+Al0j0zeeqHgcvR3D1DmPnO3CA5DECaXX46RPYh/iA7Hg+gGMHY4S2KTWAn5AJm/5S
         em/nzzKLwFoLTFucYuaCclFf00tb8wAM3ANoztALNQ/xZOsLMoNkF3IorQZqiU0FPkKt
         xofUtBNxMoTUrd6IIz7y+5GleAuGm7BAc52Y5MNz72oqlz0sxrq7GKYXNbI/0fINLu9L
         fKIl2r29xNcrddTU8NHSkELxYKYgpRu+g+1n0x/0jvhnCX5bWm3jkNDBwtElysBt54Gq
         I2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844419; x=1797449219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=icuCbocdbJOHp48OC+r5kiLAaJMcw1J7PRz3li85CnJyg1WGz0A5KVNfBFdJWuJg8T
         Yuh+pF5XATlnynOCtPfx/3mfsD2YpXS2VqgbDpT9FZTV+SwUrkoyPLYTDzW8AnJtDLon
         eQnj3SgI1Cg1COO0l5vQ6Behh611TdjaoiPDz+OWGLCdE9Lordb3J03vPtFOveqtPA8k
         FJi4Z6yOzRpDhIItdHBq5LQaGDwFpBYiNSHMJetWxziKqF0HKDHO9c5fG0YYHbRV8cxi
         IiXSEDOXqJjysV2Cah2oU8JGx6Pt04CaKt7DMV4H4aejXvoN3wN5/l/d0e4nbWhtcr7C
         CH6w==
X-Forwarded-Encrypted: i=1; AL+hErEIIjpimRbM8+WfRtoprujVVoi7Icb/AJhb0/NgG6SDu2GgLsD9Xu8Tk+p2jFO1S3Bu/DHHFCjhxCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE/oXFPqhQUNjSBblPvbkVZiUbn8MdV6RRfMJX4INO8llkYl4r
	NgCKZeeqDaNrRTp/g+bmIfX9skyNKQc0a4xjTFPdvFPKMdvBuILmPM04
X-Gm-Gg: AZFdTZfw9stCfvD5W3efsERm2hhkdM62VOotRBS02RptWmOOBOg6GiKdme4plXnb4bX
	Vot2KUEL6cF6qJ8zsjgAFo/odrZUGrMQuOTQDX9huRLL6pZhPz+7cTnnf6N1PJku8jtyPysu3CH
	eNN3nkavE+WSDX/adeGzXjMfsJiMPm/bCaWrnllWvv8Njj7OhmdxIeRvz02/hSVaXMHvkWzgTT5
	UCOIqLgAhweIKQcmp/waA31ADUmH9iDe/IzGJiC/zVFeIixptjxfCa2HbWCK9dMYFnhLJeEFvuH
	6j40F146MJ3S2TZuyxXubqHqM45yH9s+UA8Mh2EQatbmABt1+sED2IVFVqO3tGapLKuK/usxAaw
	wFWmJkWXnJIntMhHLegwJquvRYRR45W+O0O8ydpBx1VS8lYOhLESz1hpzOeqoaz5LTlfqLTF12C
	t21vzFKyK111wb0nsGUlSmrQ5G5anGqyrl+x1UP22OI66fJzHoc2dx1/XN7suXARUyimX2bx9FE
	1a3AWUhU7R56vot2c8VFfc+4O4srFk4CdAeA0cjA9Jr4c+7eJOup1lTUynkYvNsgJACWlkRliPO
	x5cv/i8vRPdzZRBJClC37bl+0awi8hNGTyq+IUN94cjriu2y7XwxpWy8CbYgqWYxarBrculZVLf
	f8W9ykPaQs48rMhE76W0QU33cSM0WYyIlw5zIEOm3F+Sh1f5TCtPD/qg=
X-Received: by 2002:a05:6000:238a:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4e04dec2f72mr6896406f8f.57.1796844419189;
        Wed, 09 Dec 2026 11:26:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:58 -0800 (PST)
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
Subject: [PATCH net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Wed,  9 Dec 2026 20:26:26 +0100
Message-ID: <20261209192644.816952-3-ansuelsmth@gmail.com>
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

Add in phylink struct a copy of supported_interfaces from phylink_config
and make use of that instead of relying on phylink_config value.

This in preparation for support of PCS handling internally to phylink
where a PCS can be removed or added after the phylink is created and we
need both a reference of the supported_interfaces value from
phylink_config and an internal value that can be updated with the new
PCS info.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 479ae87d2daa..d45fad53dc19 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -66,6 +66,12 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/*
+	 * What interface are supported by the current link.
+	 * Can change on removal or addition of new PCS.
+	 */
+	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+
 	/* The current settings */
 	phy_interface_t cur_interface;
 
@@ -636,7 +642,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1818,7 +1824,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2122,6 +2128,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2253,7 +2262,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3077,12 +3086,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
 		return interface;
 	}
 
-	if (!test_bit(interface, pl->config->supported_interfaces)) {
+	if (!test_bit(interface, pl->supported_interfaces)) {
 		phylink_err(pl,
 			    "selection of interface failed, SFP selected %s (%u) but MAC supports %*pbl\n",
 			    phy_modes(interface), interface,
 			    (int)PHY_INTERFACE_MODE_MAX,
-			    pl->config->supported_interfaces);
+			    pl->supported_interfaces);
 		return PHY_INTERFACE_MODE_NA;
 	}
 
@@ -3961,14 +3970,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->config->supported_interfaces,
+		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->sfp_interfaces);
 
 	/* Find the union of the supported interfaces by the PCS/MAC and
 	 * the SFP module.
 	 */
-	phy_interface_and(pl->sfp_interfaces, pl->config->supported_interfaces,
+	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
 			  pl->sfp_interfaces);
 	if (phy_interface_empty(pl->sfp_interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
@@ -4206,7 +4215,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0

