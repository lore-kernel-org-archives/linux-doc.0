Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956305;
	b=pnyYYj/k4KV3OzBULebVuCRwMDyyVkaX1Ign5IBj/MRMcBTATuHQnSiFMcIAvMaiUt/H
	 ROCeIioLXYUywXQqUGFq2qBOkW0BVdnDUsQAyx4GMLUDG7rcrlCJ3esHirBJ65hIzH24I
	 zHbm8JRFdKvjYoi3CvQWzuFqC4M/GSvtP/OtbiE929ct9GydnLPS/bhWmXYqZdSGNNqcG
	 v/oc7SDIZy23IsFN/yONOzsUrRz5uXiQ750HmhkMVZGjldVnZkGBc2E1XWkM7mMH+cYES
	 xBQ9cbAiQGgjFM7MDnZMtnCvha0By+eAQUUUFB9cQcI9SH92m1n4DmockqrsvulqwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=;
	b=1KdKzWCjkNxZGI09z4pNftAgDeMwldkK8MvO38UrJS3XLEO/Xjmd2vLgVit23WqqdkNS
	 Z2E8nX7ssI1omG09L5hoCT+NNw0EtE4CLEFie0CvG9qUyPiiiino5FDURubavX8BUs1bC
	 ijFUEySQInZ7V/Lz0a/6KJwe4kkZsBzLSkjndkjVidubM7Pz4CTEoKUYP0Rb/hR+qCjix
	 Clq//9/br+kdwtbTF5A7gLX+nM7hMLoPG/tnr6EA/8LDVkfYquttTqWts1XaRf98VzHub
	 47gVtb0yNjTagihpJ9mQm4wED1ELzWThjXUTyJKaBasoxfWTnety2EFfdVR25LAsYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OvoL/dRb";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72931606A33C
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 16:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72931606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvoL/dRb
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so746126f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956303; x=1798561103; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=;
        b=OvoL/dRbhIyhflTtmGDIonqk7guN9mmonSPg8CnYaZh4eZpVDYFyAuOEr4iaV/nJ48
         eqCdt27vBJL79XqiSgLMneTz6KiwkwSuB+hpe2iaRSBTdGBeQDsjwcadPG+U59s67HNB
         oUDVDxhY3syWwPOAa8+xvDzn23NF6Y1499kicgxPyoJcZSAONnckjKPTo7IWq0EY1wJK
         FlXbmPm+zmZ+fWjxE1VKVJ9HwIXDWc2P/5YzI5tAQ0F3ziIWKV3/D5HttbhsJh8JqE7Y
         OUuLAHomEzUu28XLRYmvLzDpQpD6D2unf+FkUtfj6sEXkT3yPd4SpwrQuIYYke2eDaNJ
         28gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956303; x=1798561103;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=;
        b=y9pgaTcsRLccXsvL276M+hFCFFxHfXiMlDNzIqOfY/em18XR0CywQsl0OwJCUds0j3
         t9c7Vzk4tLG4XVFV8yrEaNsNgOoOzSlHo8BYMvfSVHXQkKwJRtiP1xZCDillKYRZoSTy
         RY+FliCtm1Xf2S8OZCTbag9bKJAXfY7QinlDk+NX29ThQJDFyrQtILoRyj20ur+VB5ZD
         +8GCHQM5AlneLonHAp6vhzH8tj/mtl3+th7yINNHIwOWvaz/o0+w52BQMkp8jLMijv0a
         oX+NR7HjppReTKzxhV3T5OnCRvXXpImDac6hf91nYq9rnjaUYsKu4z06iPn7HqXjLY7C
         2l6w==
X-Forwarded-Encrypted: i=1; AL+hErGbLHgfGrS3vncJFK6roaiB4CwGbHHXl3b/Lwn/McwmoanLEzQMBP+TzI8Kdi98wMXTH8YsNuCV3Rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQpWSukRNU4G8S97TMEsWBRGyCan6rt52DXBhQwQZ9v5+Q9Dgd
	rF6QhhDyPRCenSRHhNXA/HEeY/ciACw/Y8G3retpG6glR7fQI+1Hy2Ce
X-Gm-Gg: AZFdTZcLki4uSs6TsplMrOJjggCKQvDiw2UyJDrJsHsWFJSscvKuuun5D99B0EueWsR
	8G2rhigZC9uE2CbSbgZ3wUJmIZDA1iuieZgYJAlsf01WzwrU0AdzgDPzycZcXsXspoBwPESkPlv
	LNmwvDUsjCEcwV5ZbV8CBG8gth7hFPZ2fhMk8enX5oDfbqf+4OOfz3MlP5om9XVdbi+UlKFzcZS
	AEy/qG0l4lFVnoAteDEDZ0yvjiVd22P65wzoxG7fB1mdyFywT4Pe9ElZQGj8mYVBkdT0tav989i
	EV4p3RRp9syL40VUGnN8CZJB1cjtvCrpOeKpFIS1lV/mVfScnKX/qvh/x5ufPeiyMuY7WmqCYOU
	J45LAhQyKiDIwwC899hsO43IcIRBV4dvmDBJYMK+mFgLUjHpE1PBrSDzmK3vu2Do+aYDJ+KSagR
	xyQCtzLifpc7VnKh6uFmJl7sFDeSyxh0qw5OwtJZkPEb69/XUQBBAKRqOh4LirPNirKEYvBSZoe
	LHZBBzdl0SdU4pU2AOsGXFNCbhROb6Ntzt3Y6ZMU1ceYa7lE98mcZ0FPzvJ9vJ6hWg8ym9nbro9
	uhoYfOzQHb31cjEMS0it2fbMoHuxCyBoamn0d0x6e6LP7+s6o7ZuuRvpIBXsIMMU/bUcfyMpHQr
	7P1qD3cDtky0teqeDshGi3BN9
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr3487546f8f.11.1797956302740;
        Tue, 22 Dec 2026 08:18:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:17:58 +0100
Subject: [PATCH net-next v27 02/15] net: phylink: keep and use MAC
 supported_interfaces in phylink struct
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
Message-Id: <20261222-phylink-generic-pcs-v27-2-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4584; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=+LJ+IaX64SC9D6muxcu3ivTzWlJ9OwJ0w/6OFGd5MsY=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqK/CUJTRgrnC61Zc+P4WJkxRlgJJ1N42EV+z
 6mjApyY/OiJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqivwAKCRCsAB0Jrb/q
 14IIB/49CrYgB18An94b6a6OK7fZldJdqUXwOvD8PDfB61cekIYAUlFd5mV4XA8qEluzfGqk/Qi
 vBx9U3CkqkvjI5uRQCAukBlfO7Jgz4CBd1sQVtMgjm9pmAU4IC0VocYz90zXoasOPxDJ4CPKq4j
 vX6g/xHWex/dZcbNUX/cDH5fM7lKZGW7D4n5HaOw+XtNNZ7m2qDMFbcAvECdq2VaAB3N7NRO+bb
 zx2tRgA3bx+LaWbiazuiLX1GvaI1Y9HI6EuQh0R4HNMuRthULigNuNgivgv40qfIAZTBi8YOHhB
 qJJJtAPi0jBz+CkqfhVignacw69b48alk7/MOxgnjlnOFBMP
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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
index cd23743c71b3..1649b6491099 100644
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
@@ -1826,7 +1832,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2130,6 +2136,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2261,7 +2270,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3094,12 +3103,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3978,14 +3987,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4223,7 +4232,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0

