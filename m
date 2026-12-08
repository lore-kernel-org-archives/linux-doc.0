Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737796;
	b=WOHpcRSzfcISOGo/P1qMyC0eSITRgLTESTogIDhC0nfdEEROeME5sgNZ0dljw3seo7+I
	 cOgvZv9bgHaoUF850AQy3yY2wSpZKCILo3+fj0N5rbDpWMlPs05jN5QGgVuaut9P1L8gR
	 Ctq/S2aN9mELujqe/lDZ3DR6FQg+1vVbvQb/fp3CCwmed9O578q3MFBkFUP8z8sZR8voL
	 zHODSKPa0gnxhzg9WyJ9SLBhMq4YMv3Lo52UuStu77NbbgSQkXQj4NLEzWA8V4AWMXQXD
	 15GVC2WOHmlmbXWH6al1OpYoufkuO7g6983/4KqX4L+RTB/c6NjqC4KT9kMEZg6o7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
	b=TPbS1pxLQvmcEea1jgLonTOwZZcQm21cTqCmvKmzZmCrlq1zp4MbWiU4VIQTExLpbxIp
	 BJIr9KRqc7JjPkzByv0UsRb+XmOeTUDQVjgDNvqV7uSOdPK498WzB1UYcsfJfPOIeWNmK
	 8GIARr5d40FVTvPBVxnqRkvtW9CmFwdqei2iK1wP7E4xAoPLekXQcqv+fmxDit577N3Pv
	 04SM5zMw4wa9/rYdagJcb8lVGgLodo0m3AWpe/fu5Hr03J+wF/BY7PHTB+teVhxMXTfXa
	 01S+I+n5jvCc8F9tflG9bMTthunRzRonnmPwlpV1elo8etgrGw06EmxizgPpg+/pTjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16FF60A5BC1
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16FF60A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so35378765e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=suxqIcqeUNg33QDmfa/S6k9t3IS7h5Na5A7ZtdF892E+/pdSntDkb+05GVZwwoT71q
         FDpaGumlPoFaDkUvhlPM+4hUAPKfE73oJurLq2p6jHfPeRMtWZGZ+wIrTnnBUAQOsxIR
         kiIgRB35tK6URWRso0j9ZN6KZ5HB+5GwcBAKM9mOD8PkpsHyUlhs2+MozMPodrxKaCIz
         3BMwl8qXcc2HPCnuT+iVNHTqaFKaPFj1ikmguhilLPansDq3u5+k79opPw/PDCIuct6S
         Ac/Tj2BLqM8VPzHtP9FKe9T6fd3RsY7eQ9udKyBo+kPZO0/jSUlOgnOvmnFOYa/X5eDy
         KmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=hXWAyB2I2DBEJFxwnTNapSnGN1fgQMFnYZg26bBvG6JHdL0QuIya3Mm9HPu+YCYiaR
         syi/bXPvJ/S2eGwmrHXl+gJ0mVxF0rXqoXUwllBSxpwbPfHW+Yr7lxiDXZoNov9QbdEj
         PcO5iqeC5TXIJLUwQgARJZB5lxSc2oOAR7N/f1w9kIjjZ06IpIi5A6u92CfG30pSiEpb
         N+WfP6qaROcLYrdPhi7/MbuMXzWHOWr9DJTmKDqgrvX/Tm/dHv/UDvjkpWvkreMN5Naa
         DF9m2g85MvtzzkQteCko8WZIcvp/9m8cQMia7YGRQ5kbXBlt9JsulahwRihQvb+QAiG2
         i8fQ==
X-Forwarded-Encrypted: i=1; AL+hErG9kUTFSGAhnXcYyNwTXoNVJ4i2kZ23bZG14fSm4f6LwHn4Ll2bcIr6oBVNEEin4K9xwrEbD90HE6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RfHp+VIcO6FaVVZrwnYlKhW/LCrkSJ9R0ZuC0HkttxfiUAp7K
	stJSq0ZpJDpgMzZEmuMJ4B36uZsCWj065Pj6HUKed44jJensPbhKbi2V
X-Gm-Gg: AZFdTZdOnAZZTocOG1T5i/w4EUO8OozPUlv3fRSKBljr1DbaXDXKZlYnvMRZMyOrVYP
	6zs5FX/ig6u/Bx3bWvYMTtf7QrtvxZBhaFTMMlfoeut9DEUZbG6YANbJAoUmVEB3qqkTgPOs/qR
	FNBLecc5cHVVyR/ubIkIYdNQODUqM/YGr5dTCKgShHG+K6/X5/Uqi7sjp3oNxPfxFQoGzX8eX8P
	okftbtOoAT/1mSMpJa8N6kocT5+te4Sq2s77X4R+8nPuRCloig0VJ64uh4drXT06tNHvUCy+sR4
	tG7T73fbYPATzqqTLHsPy/W+LSGhm2HZcD1g2kzuXnGP3O9KQH8ygyMe8kGZWzPwj4GIxKtvX+H
	UTuLQVmDSMTsuiuXSB9tkqXoNY590Ch3K7x5GD9BXNeF4ojhpf6hKLF7M7Pvzte35xaC2goirO8
	biT/D4tBvrK5hhg6c39uz5SAwaRg1a/9UsJu+yOuBDmY8ex4jvEQmo62TbYpmeAqkLCaZEwZxTJ
	4rJfIBg4eYvn+woIk5bxDc1zyVjO5Xsk53F2c9P/JmMzf758t4XEtvT7sxR4mdjmmzbabtrptoJ
	eptjfnfivIkn5Swq8+km0Ck4PbeU8rbNfsg+17Mtdu37Y38M0Ly8XP+9EZNt7qyU7wUqHFH50u6
	BN6xTUhcGE2QcPYb4QCU=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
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
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

