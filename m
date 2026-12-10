Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906099;
	b=RFhsR+C72k2PVR+hoOqDBgehwp/aOihuULRunHfMb2C2bn1RDdP3lszIj9UCrtLhRj+h
	 hVThYLnXK/w8ahmebyzO224wnQv9hmuxfSNYQQtrAomEW8MU0e5P7s239jiNosQdwXrVC
	 NvEv/lZbN9UZWLFFnZUSWRRdv3+YtCEcagahKXS9uCXDgto6Vs9adLUb4774HPu7yx01/
	 joCRrtO9PN2sBIxC335EIFDXwv/AJc+pJGsn7RIbpQSvs5sktlAqwY8jb+cpHlZrzqDiP
	 YMcxaAo62XHhRUeYw+PzrbB9vbKl88WFximBzcjEuaVw/FAGdnSwMDNQy4gSXqEzOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
	b=o7JWHHn7RTcduhGc433WWK9I5WZBU4YEdIrFkb68rMArDzdDsQKoCvyd36vHGD+RbyTq
	 wIFX6u2S1LPoUUtQ5wraQyHAxatKM1gNNvbbT5qObP1+/YWvzcmm00HkcB+VP9R0uOzKA
	 MHyHjaJHh5tZWKz1zsnCt0mSGyoehHCy6i0b9jHFQkfX2fsDCURlecp2HGcwAJ832rSmC
	 qgtZcHfdRm9fHyBwbuB3moT5lM2zZrgWG2emaccnvLAJrq9j9UdwSRWQSk4SjkSvfLLkk
	 +z2pyIk4QTOwRPboe0UsiPJLxZWl4AWq9pd71plmf7xiwpDoAx8t5mhWXasG3j6tkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPMfmE+4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45043606A69F
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45043606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPMfmE+4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so398566f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906097; x=1797510897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=DPMfmE+4I+EprAlG70oDLi5Ydo5NUze34r2nDrKP/4vKEjfODSTFFPaBgY05aIf2Zu
         hbELj8E8bw5lgV0mo4kGk2Y3O5nIVWklY89qzUspeqeobZOXOZPJQfg0ZSd+rM2OrGTS
         jBsx6bLxrHIAZXJ7NukMqw/mP6umeu1SYtpH0S1MGcKJqGxyuNG2pkc9G3uU/TRnU19g
         6UFGQfbwA6zndLXcrr/myv4KUzUTeaCrI26AYUGZ6tv88aWXOAX3pqpRNyKVJrUQkNSP
         Bbx0cRPnN1QGerw1MMlxolhioQOSYdeDNMdlCGCb6KeSYHbqvkkv5KIgxoie7szGnrQN
         101A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906097; x=1797510897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=q8L+lQopHi2hpDEd8/2tjvLMuQfaZP4/UHifvEt9lSEhhLAGWno59sSoxh+dcaQDOs
         I+ar4FuuwkTeEpUFpPR0tUr5N7Jin0DilrNn3QcRWEwJTZPO149FIVAFo4V7vbTOW95e
         fUDlzxMzRHUGwpplN3MbDJPS/qB8Ijm1sNpeZ3oQYcTRfC81mddXMySigZXydemr1u1t
         LpSnLsBpTAmUGwU0H5dKfT8U20MhLnp7JXBtxLGioKF/CQX6WpKEhOPBKIZHWCkN/IXO
         vEIJ31jZk8yNR2FRAJMyA+bCgky+BUdFSmJv20fC//eW/8pq1f5jUsxTKEbTHSfBvMxZ
         F4GQ==
X-Forwarded-Encrypted: i=1; AL+hErEspr+kdjWf2xNNyjxVKlMDZiNMLNnyEPte/ZOAU4VFwDCbx18/TicVscpxDCeQomWcW8vIzjNfOaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdmo8U2Sxu6E9+SqRe43msMt4DrqHuTuRq+wmAcd3iE4vXOZvi
	CveKBPXkvgch+k87cw4In9aFiOG6RU4B4xWIoBURImMnjZYjdMRC+Xix
X-Gm-Gg: AZFdTZf6hA0IbrpC0dDwVPjN/vxdzKl5xoAiaNZl2ID8OkoC1Tn3U8t4FcefVycy8BF
	XAUDuWHpMAlKidNEgikPDHlTrlkN1cb1XfFPvkqqRn9M7x8tW717mOeJCJf55raKKS+2dVYSQV+
	ORR2LloFYvWJI1fkLRQD/s9hYjvyL6GUmXMaba/Fy8aJjmyhmtkiDBbCfOIC9D2jaMKZq+DckVs
	lX30FXsZ7RCt8fPN5S0EsMXRwNZrcFxJjmgD+PnNXZnkc97V9+3FaLi5uAeydKWpbcUYrCXmW1a
	ZZ3vRZxA/fKhgWm0TxM5A7YnTSRFEUl4P0mR3sJ7Cji9frJfXquSM6sTrybytPVx77kYy4Hc/FN
	eXwQPL1b/lXoDLrGUoddkFY2TNvzFF1i7He0tR597UAb5l/lNMIK8YEA+pPY3I20u5sS9c9C8J2
	fIYzEfHNo3hPue2VKPF6PdpbMLETGg2u1oBgeoR6wRsPMFF3lnauLmc3CUmfoZx20d0060Q6Ina
	jdEQHJZM/BGSe8jHpeLRw1jnsZ/XLmOSWPFB+WganJwPwdvpiUIjZHgskkcxJKRBBfknsObvhNS
	sC+FnV9HAlaHMYWvohndYIjtA/dWVJ9HzWruI7V1/cK2wA6rqzwmNjSzbtiqNuLWckW3gZDs0Nz
	iWGI31sOGyLVV6nmWLlGrwwc76TDCdxZhwg==
X-Received: by 2002:a05:6000:1849:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4e04737d854mr10512510f8f.17.1796906096649;
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Thu, 10 Dec 2026 13:34:29 +0100
Message-ID: <20261210123444.1105789-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

