Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737777;
	b=H0BMBTnX14HUKxXD+c4AHRBB0IgqYQt26FCe/tL0l4bbpKjQ4WeM8vLk/FDiLiMF3VOW
	 nh+HXAHDHaKqUuMk9gkfSGrypiaDNSm3nfpyKNq1rIPykznsWqwj4jIP/BC93haOlBpPU
	 fIHzXI8NDIsQIFG549O16y3UxWtc9OdPmkfu9fbhNelajyH8EUodj8NHX/IMsyS2iCuxz
	 jN6JjdifTy/uxZ3lmT0E/guwYopn+YIvpq56FhRT4CK/yLvbeD0ICo1YmbRBg6HaLporp
	 rIMkW0FghEO2owedS/zLgqrTb7TndRCjMI5y8LMWdr3lYKsZLnGc4GLBUL8NyABBJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
	b=KQFB0KN8VCWBVN6+hBn+R8cRnzOju42hBskP3benqV+WQqhr7Gi+MVjYIR8iMli9QFtK
	 pqFGf5hPzfxLVksps6c/C2CiWNQf1e4uHJauRQZoORGLfXiP23R2+xh+10QrJ1SnC2o+G
	 Q5STi+aCJ+9bm4YUTd9fSrOn9fgHHbjga1S71TNdvdD7iFwcJIo7jMLyWLBOLzY1JWg0G
	 oYhCI6SwTin14RhkOYP60zRMOFJ4SJQkwhFylCh4H2UZcXkNyDSU0px+eVxBgMFVFGRUE
	 R4dif4Ei2mvyPJX9fh/SGGePOew+yXCJ9j3ug+XtV+4y3LYXxULk/yvgcXJQ6ebVqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drupXL0p;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4C8606A6A5
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4C8606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drupXL0p
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso43514535e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737776; x=1797342576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
        b=drupXL0p7AXHQYPeRGBfMe0MQ8LeQpSE79UDfq2WnYFevcIgQMjGz/mo0qHjQ2zC+h
         E1Qd1CqcKTIbQ0kyNmkJN9f2XlIJM44IVDSSL6I1MhjDLzoMlgA6BINDfPkh7vjf2KCa
         pTswqp9M/5paUUzEez65piF6s52qpJhX3UexmnzkA+E2EAvyIiTjhQgdoByyEvTmv8Jl
         NWUuy3hA4Vm1HRjH9/hEyYXf3pscu9vhblPxtjtzVMqd9n8GSDtuC2knkiSxrg0zY5cu
         Aa/tIT8tmU910gLQkTyTFbsWb9MPL5Uj68fozp6u0kZfu6Ey5h8nGuvnU3N5HFdov3oO
         6pNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737776; x=1797342576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
        b=wva9GUiCbX/gbvi+WQmh06Rza2LdcXhmx3b/Myea2ZAYS7RZQLSo7CBklgItaoMUqH
         g7XAipwyoWiAgvaJ+J8B5Yx9v4wI8I/P+pc9A7m9hMwP19WNEjiMjlg9MdCVdETfL0fb
         8f4XLVPgWcJ6nh52BaS5LPDdO+jgds7el/iIPuNwjIu/pb3PCxF3O7lwm/I0jz8q/iiE
         6lYQUWxrjaC5nuDP5v6gwK8BEs8m0M+DdxRliYa5nZ+f5FAhrQIkU+q7fIk6CjWC8WlM
         VjieJ1/AFXVIyhN1Nmuj9p6WmuH2Oc41i4xZ/V0EYOmhBUhXMpJJgtrE+RU5sgNNafbw
         xy5w==
X-Forwarded-Encrypted: i=1; AL+hErHv6tSdAVetIDiBowBuTg7zwDLtdi1m2b2lVsptVWtaaRCXtu7MDoytQN9s2f0w/5UzIMGpZi4dUoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qcg9e+XR4GZTqbGbptH2JqF7qjdUPgYZMc224BuN+8O7zYp2u
	v8Ho/ClAor22YP7g+J6JUpNio/sI9iXkhKnoTDkWI3Q/SUmOgTtC6JVc
X-Gm-Gg: AZFdTZeFhMlV2aK0+VSypqlKK4DEDYEyA5/4I2/drI5cj61N/dnkzb2JITvuN3SMBuz
	uiShqSoTJG9P+IRZdWf2323OyniV2pwsLuL6FWfaWoaSAoJ6V6b8RBczLb5vGP656nZMK717EtV
	QwuF9XENTF/AhQMz4Aa0bnh5qWysCYo6wboxSHgvpfekkeAZd7CgWuXq2Ar4WkF3dXC3JQ0LnQ3
	xJ8/LJMxyDLQvA/+HEnatSN295mJCG60KYFChYWy5VqfzNE6K8NFgQEiAHl+jkp7KMPTBUsELeM
	rZRjzFiRWmlcbZQBTHVgY3G2QXYPP6uMWHW/QEW0HJn8vo2bQBCypEkpidU6QhuHqYKAep5jjr5
	0ZvD6bQcaCxB/MWHYAzLqDD/lO6rcFo8fpEsLLK9Hw481tTeHkfpOEjtZbTYXyRd7AFrmuUjtEZ
	jZDA+50KBZnMTcKhgTX+E0U+TABOmEdkUag+Nq4wltIs6ov9qUtbjXehK+CCKkui6apU456eHnu
	yjbijDhdClSoDbb0VOLIQXxDotFf+kfe2+ePy0jTl9c44Cy8ELO24yzYJxTluFgc2FGJJ1kRrAY
	eSPOiWlo0IFbECqnxcyACmnkB2FKCyhafQg8kAoXc3pQ2H+9/vC6SC/ZLDfGdFdhA5cgVPeoX8w
	bCA3y6XH8X86OvFwtDQ==
X-Received: by 2002:a05:600c:3548:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc0696ef39mr67346235e9.23.1796737775809;
        Tue, 08 Dec 2026 05:49:35 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:35 -0800 (PST)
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
Subject: [PATCH net-next v24 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Tue,  8 Dec 2026 14:48:56 +0100
Message-ID: <20261208134922.236684-3-ansuelsmth@gmail.com>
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
index b2cef28367b1..213e925d41df 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -63,6 +63,12 @@ struct phylink {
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
 
@@ -633,7 +639,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1808,7 +1814,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2111,6 +2117,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2243,7 +2252,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3067,12 +3076,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3951,14 +3960,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4196,7 +4205,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0

