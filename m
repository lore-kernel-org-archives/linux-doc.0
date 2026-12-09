Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844438;
	b=Ips/KBfsvthbclh01Ic6QI+rrmo7sJhfNK0WcaDu9sc27+LFdtqWGZSsznFQuH6bLRSr
	 Ax1LthlDg8EXuylUgEXmH6c6LUEh5qvoMNE28QvRe0hIcnP0latd3CqsX4+Ckx5+nOiKe
	 ZV7pTyPV34uJpCLaJb2T3xL4pWVqEwdHoqfIZil4CS502KipQOJ7s0BkT89aU2J+cAQ6T
	 DJT2pIufoi9sPQA1COai4g8qT81zSjyxi2IZJPVjwTNINahbOa69LTd13PXec0lVJvi7A
	 iv6pjAjaq3mVApjQsFmDxBiCfzZ0MbhHg2VJ1GkI67WODCtA+tiMm9Xg6D0oRomrEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=MOwodwioSRlVWj8oOGt8LhrVTBgznwU0avZwLgTieNJLl0TJNXTh/5XJu28v5oy1yRTF
	 usoQQuXUWsJjOB5kLuGSsCPfczpZomFhLUhVzAywu9ULU9n/D4KM7ARotaos8nESOemIW
	 6GxrfKvEFxVX+Z9/dXxfC3UJLICqnJijelxFv3Q8o6x6ZEZe86JKd8GGBElbm9G8kvT/B
	 4xFUQKhoeMEwMfPqgRvuN4/sTnnAe+X8w8StllG5Rolnb04s/IXaUOYWqg7mmSoZOEkk6
	 bSQ2uB736+EP5pB43BgNLu9ilt3cT79gV1xZtAeqNtDpi8nZnDV5pX4WRLBWONgfhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C4F60A262F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 19:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C4F60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb61185057so8790685e9.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 11:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844437; x=1797449237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=He7nh3iGMO1c7o+htKYOrtTCcUn3jg6nnArp5QY4LNgyx8ZdhPQbuX32kCowIOX6Gt
         DzFFADXM8WGsvTv3hRR3kIm8k1HfsMRElYk0+IYz/lFsZy+7Y1BY5Mz4cwuIcFpACgTG
         0yHdjvqJiiQ5jXJLPFgV0njDfkTOEZJ4sgauUXI72/eQ6zgJaxKUgP7zOUu9H7rQa1HB
         w6Q7aYHdCEFAmookhPHkDnGhARVKiSFxOlhzeO80nr2trsnx7rc0nW/r6gUKCzVXoJwb
         4A/Q979zVve6YPtXhofIgaCxFM9V+8dbH+xXoHeFs8Af2p/bBpeHVJesCERbPOHzcgzT
         kR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844437; x=1797449237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=l+KckYoVKvq/Ltn+W+60ESgO7r5tQeC7eoyhoRsnaGfqRSwl0+a92LkwCZLiCiMGFY
         /Je+FEwrjvKZl2hsSuOhlHDu+gJJt+WJmJpJ9I++qJo4OTRUOQ5CQgVie94VTemf+NRo
         oRD7Y7qU3EgLehrbeSs4mxGgkvevjha4RgjxkxrDcrgPF029Yi6VWG824tIIaHiNx9IV
         CkfOvLgV5h5whrlaXgwdxmn2/Eq3A+aiXyGyBNRpbZzL/CEKYosaOn2gRF8V/hkgI35H
         ZtyW6EX2DTdibeNHNusgBVaBUcyw2BiB8RlCosGc758ye8o5XZ64sZ+WRWGTVklUx8Bf
         k/vQ==
X-Forwarded-Encrypted: i=1; AL+hErENZZwcxeq4oW9XhJv51fn5LcxPDAuk+6KZ8sryqzdA2/WD7Z27IjYjCVXCy1ZU3BPLnJbgJrh0JOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z82TnaNNE5liASXQU/4FlDI/kWKiDKDuXCFh3glJIfUxHyO4sST
	FXjUQnEkU7oVRyKY8A0ImhZ+VhdlO08QnO8h76QGM/+YmhgQRC+EH1XP
X-Gm-Gg: AZFdTZc6MJY9DoNC+XXrf12WvdoiT2CjfH9x3UAhIUXAXbfmvoqpY1vpxleTYuRBTO5
	BgsjhSnDLK7mcNKoHFEAk65Rl5gMaqqrKsYLiufkXpKcWkEuS2Lub+PsXXADCZKuxvuHOGC3sfS
	+9RW86Ns4/AehmwuXDyLOiVnx/0vUGMje3UGE1WtpO3sKdKzMBxRlCx8M3rjoTu1L3vvgWEb8xa
	XCIMryAyZCFfWKY5U3mhq5dSt6pgA+66fdRC+csQwN4K1Guwxea8O+m4/vA00ueq8e5fdWLT08Q
	uIvMgqfdFWSwr5cUKKckcUM/zQcPNtVzy/a40SqTXAdzKa3O+1LiFD+0FJcDlMMBdQNPOeqt084
	4pV4g32MH0u7+LE4ynAd1uWjT0vgS+Lom4jjDwUC6sKTlQQ1KgTHmqThpSJ/TSi8qORQRyHtp3D
	5BsgLmCU5qLGaRNzbC+NAqcW/65LF6Zoyr5aUXGzXcV8GI8Tq3MBT9qenSiffSjQGH4dXP7gqcK
	FWtj2qtCouilxFBg8KJ+cVQ6DVcsvNpVux+Cu4cfoSQoayjhzc0otVSpz3fGpVzFGyr7vC3S2ml
	0XjGwTJgf3x49x8lYvBaUalWoxL/nOTsbLttp5tkuGK2OI26c2ejAn0IAoGuU/ehChzN7mEsZa9
	CvUjD02auJGXmnhpa2TXEaZir05UFIf1/JxnhGlXXh5ADGea98OsZkGA=
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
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
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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

