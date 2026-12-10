Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911483;
	b=J5eklhgxZsd+LTnbCZdBs1JUZa8tJKZ3GaPWOX54RVUlMZKPTqQtD1k6r8+zhvjj4hWk
	 26J5sSWEslzGscg9vF88BJ+YdrSkoIyWxnfkpfTtcQbJqCia2FON5ZLtn040uWKuSKZ78
	 rTicEHtUpPjb4FGR/Axx2CMUjkgW+7Q+s90ISyg9oLk17ERox4PCSpsXa4iYQzMpyHsRo
	 +TJ17lSrOLzwB8n4C182w0frCm/hpO6ipnu/PnA1xrrDs2jpWyDlch5ZJXHSzC1+c3FwX
	 C3TPgjQZbuRKVycDSrvQR0RfsSx+3JOnfADhIWUsE25ullTv1D/5nm92fFR/ddrcVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
	b=FoFM4J3oBPANsZexCUj5P4ZnG68BsFSLk5z1MLp4VumCVJ+y5tvgGHcQP47tbbdPwetp
	 5shXhJNmET2rx+Ua2S3Tyu1QPwXFruw06PW5gRNwJLyTOj7JzkxeX3RwFF7tkAuuci3WK
	 H4tAtqWkjhLBOGeTlsAxcZNCPAs1Pn9Q7fQTC+eAPNJMJrDJHpbxjj8ANjHEC0maiHdD+
	 Yk67X+foZ9B/TgIhNZCdCVauYOf0U9J+hl//j0FzqEcWkwOLxNGQ+pyr3aYSSGT1PcuiP
	 6h3hKZVlZtlZTSQTBawJ1hiLYGSpST3r8Dy//aB5vVaOvnu0oTYipK8gdcBRZkj91Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T5KX0WV/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDB7606A6A1
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDB7606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5KX0WV/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18986205e9.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911481; x=1797516281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=T5KX0WV/E7S0SohL5KhdXwVGmW4Y9gDcFDmyqoEiSU6R9zM3ZbCip39mwvvN2jlaog
         eac9fIfJCV3QbiSqO038coup/FkNevJtZt5YjnruRWfAfbwp4jY7aO3qhXfVACj45mtN
         EEcxT766+tZFZQlEWWQpv+Bh5/vA4mEJwWbguE0iiSz5gP0ao5NjFwwdc9tSd5tCVoTN
         B2Whf8zHAz2NQfAn7Z+GV3UbDnaFjvj07rEjGv7vq45w93x5d6r8GQlAVkvKMy/SgW+m
         nJSeQ3xBF9BmtkVPtlQ3WqhvwZ9ugDgVkWoNygcDT6xzb4bC17XWc9+itMb3OBeUuGG7
         2Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911481; x=1797516281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=A8ts2skU3Fpoa4rquq12S+Yd0f2W3ErpxJkzMJC6EI2R3YSEclyX6ZBfSCuphTMcJd
         sGVWttyNv0lxvnv4Q6pCLoA2r5OmzL6uPPAY5PltLFLxFs7SVJwxT1Ev71Cta38e0Ij+
         vSlHU2OqClPtlDSjUajF+ijoBhj6rQkpH3nMh/WSAF+PHVelVC77AvH53HxCRoLM4uJV
         9aDPiISfFkK7jE7a+LSJLyI3Jbfko25Nrgm0cWER3SLz1gj2fTF/N7fe3S2lnRGSRIl0
         2JruRWwkkU4LEpIsKZ7Ay2mM3M1K1uIMpU0YZ+GsCevNToHQbR6un9X5aA6Lt0D1JYqb
         xhEQ==
X-Forwarded-Encrypted: i=1; AL+hErFLuy4wpDp1vhfapqnL4i5oVX2nW67UGsN3x4hQ7lIWjMXgKF1GFsLfNf2gYgb/ALvJ5yun0IrUqJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z08zKEHc4YI+V/+S1VbMUFsUIeJ3EFeIWQsTEqpq9I7Xhkw7K
	wlmT4Wiwtie4/8O9qz/HCGEl9lSut0z/kpAeDO4hOKZv3RZOK7TH9+7L
X-Gm-Gg: AZFdTZcl96tzyAzlBKIH89icP4ZCX5UA0nrZi4TX7rGhyKKXseoetcch+mVhfW66waY
	ahKBcf9rmd37DV3WLmEuAQzMM61XzhQN3zh+ihDGxbmaPh5D1Zw9N+xXoOC8dNydMO50k8hDa4j
	xcdvZ7awUnuz3MdJ/sSYPFcEvG80MLlO+Tz8cEL+aVpwhJiOsZzJjDqdM8wbjxYvWCei/3kXWre
	mYHVavMoOJfpaV8Ig1jFXXoIueKL24t0p+JGwsy1LUexkxE3i9djRD3YJi/RBVDocW1phwPYLaa
	SW/lFP3dmaIUQLWxQRxCOmuO6BvcFW3/sXC9pJ5KE3KwpyzrkhcoGJGvU3JUWpiUKVPLsviIRnv
	wvTtF+pqd7i9jeVbkg4N5K6GZPmZ1BU9RvWaQemWdyvDflLgayx04b29Yd1yqzzTMV/NImAWUU6
	51D3TpcKQJ9PHKGVgohyYYEIEImB6eFUjSDwU06yQcAlexO3FfvMOn3J6HdLPSK2eMyIY97qhF0
	9iYfAJHUq46i93KNEP4dvJ+Zj0Ap3hnvA2qe59SwxpwFxH31NN/osVSm+v0S/rs39ZRqyQXhYxs
	8lQjWdPuidctEmFnR9S/jd4d2BZFBNjBguFTACTJejr1BVq7YT1Fy5YghlqK8CruRuKG44DJBxB
	u9oVKGmnj0E5nUhk8b/RjQaqSJ5w5Ab2cUQ==
X-Received: by 2002:a05:600c:506:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc0ecc49a4mr72952125e9.4.1796911481409;
        Thu, 10 Dec 2026 06:04:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:19 +0100
Subject: [PATCH net-next v26 02/15] net: phylink: keep and use MAC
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
Message-Id: <20261210-phylink-generic-pcs-v26-2-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=Yxl0+Ae8EqqsJLfoutzVvEYQc3zTbGLx8bAXEv1rrAU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvD+O/Ge9uBvI9SENL+52tysSio1LP8zq0d
 4gTX+h3cB2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 1yIfCACnukwEWUzpoOHWe0QdTea0apyLQvvkajyNR0vj0Nj9GTIUxzkzYlkWvdkHmz3RcryS9Rj
 yEHlk8FHaPXF8d++R4BZUFJiKTtZsREEdiZX+x+7PEOAu/2T2b6XriRzk9NPJbC97WASi4BAAWk
 QzcFRuSY5LdzmUfjhpO6E6CRdX0I9xj1HlqOfpt58r2MH/cootjY4IFe1EUJqjFZRyQX+RRqXAh
 jekpPVha1bQr7Wrcbsuz8AHP99nf2En/xytoJAWvfzsgY4RoFMVXiS979L5nvDVeGsGa8wQBn2U
 FQE6QiiGfdlvJyY+mj64G9RYjrNhoqaZbruqH2xbiqnW1l9B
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
index d53b60ef4b1f..a4368925f434 100644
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
@@ -3078,12 +3087,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3962,14 +3971,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4207,7 +4216,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0

