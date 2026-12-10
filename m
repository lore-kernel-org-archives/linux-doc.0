Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911504;
	b=Gr2hb4ZP1rnNPEpLK1KB+JLvdCggoIN8YsiwnSuFLxkZa0XPpGRnMpmcug9RobVKyhEA
	 k65NjTUQNlCfB6lcTtB4QQOf3ex4RoxnT5fh9RRthaU79MOfp8uprPrghuU7pRcX9I0Pa
	 r9u6hZ07++B/3t2cZ5Y6S5/X5BRMvVz/ZAUpbCvahE5UwUay9e5RFZ2AaDZo0FjNVXQFE
	 y7Othp7pTORsTD+OoUwxvTxCOcwYKSKlrNZxyTrnrXtw7PzlZkRQHwmSpQPm0zToE3nQl
	 fuh6sQJmefRvPw9EtUj2IxtELdzUitCvoHePA3Cx+8kcN0xBdQUfAn+SIyh57OzJNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
	b=IApTJPgJI5/GLZbKb+cnnbHvntOiTeSIT0+3A9f2Jd+C0c9WBjfc+8BfaJoNxKoNQ4fW
	 bDd/M4jhvCOFN6g2ceqz20dCpnpaolhkay4QYSMBWcEwE6SUMwCygsNmYYjtlxgW2y9DJ
	 UYcejL5cqCUCJWkBOLAK5sOifS1yjc2oSIzOCpt/j9fRZsUIQwIC07xBtC08JBKNAwQA1
	 sx2C2aUDwi76CMiFy5I7DyD+mAXcJE/RVLNQKMFvh9QSArcrlb++l2L1uBpgvMUV49zYq
	 cdLfS0n+3oC5KAvX8bR5leRpoL/YEWi7nSiSnW9g8Mw+1sUKWu7Yb3tvpCeu/oEVRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24723606C291
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24723606C291
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so4281775e9.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911501; x=1797516301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=HvRO0+shoOw3V/9Zx7i5TJnC6ZQ917B9M9jEcJLD6H6IDI0iyL6HQ9KYNujvR39S0m
         XbtXrJREeaEc1eR7pYLMMCdk09OKYYd0L9QEiFEWPsEbyxa16qvCq3cik3MKjYyrHMI5
         na9JuEI7Ei13uRAcLorefPp5yfD5WuhEj7TPXCH/HZ32REIKBWhHFiq0Yf+EnsHKzLQd
         8CULKBZ8iL4zSGerPDbEjqyCGI0GdYh59IGAbuy/bisZ0CLQn3dQNcNZO4SSasjByGrc
         DpEju4Rl2Iv124573XUtVL/Y4AhSTcQ9cibBmaUnsnjZrp+lQZAVJiJbflonzbx0LLiv
         CvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911501; x=1797516301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=Y1HDqJmHegjvi83iyVRAqKgDEn9iFzJnmT13KP0hoMnY6l4Vq5tE3lJo8AWij6YAhL
         SyQC0HM/1COb/5kPKs/IYpSksExFNPsjlT0dANumCjHk2PRbv3VjBnmfZlyGgRQJDxMD
         oNetGhCk28kgbftT4a1O/skaRmassUU3SfPADMIqIpac8z6gxVBYVtUKqi+33rEApkUA
         dZYzHs9hh8zIyho7wegefBS3sS7M/rsuDayeqXiLCX8x0l+WbY49VRVaS4UD0eYBJlmK
         s0Ztl8a4JDrl6B0NWaJJkYxNnUzFfGXvBRnZZz38O6nqCWjYM+7W7vaDvM+BpOPkrxmD
         Gesg==
X-Forwarded-Encrypted: i=1; AL+hErFp0omCOAw3C5Jus6veM0vW/99YIjjfmolKMdt7Q8xXuSo8y2+EZjr0wF0YISOKjjW2/RBspd0DJHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XEZlXbfiIzh2DEPv3agLMp4OZec2vRc/RurW7s1R65GXq/raN
	+RxdG0x6aq5NKo30/BlAp+3hFPCHDWNNBbWQfP8IQziANM7gphc7cM6K
X-Gm-Gg: AZFdTZe65k1p67JxbJVUtDZ3FeHQ2ToTwHaj/vFD01IsB0tkBfNFMV3vJ31BKiseFAC
	Zn/7Cke14f0p0pe6EFIVii6Evi3uvanz9TnVd12L2Hxz9BjS1W+ZNJgZhqW8aVElHkty200VDy1
	Ctd4UzuNMas1IZmu7YXwrIPbcTAYcPod7kQKS1omo5qbeP4eKtU/xKEMPohAD7pXZC8cvcpZP+U
	CRqIbjrrYu1WaaheET7OHnQjENcCAq35hndS6T2bCMn+RUUH/UUBVAnIsIZXWUQpZg1vAiZdOxI
	mOangzQeIwxNL07pG0Dknq1sltMlBnfAOt044+SHK1sDwoGLMYce9z7tbyH8stK/JdkTHSBwtax
	t2ygWO1YJACVOoM7odrpZUcXADLdjwbjwLRLTdfq+/bksN+jawXWIqDwT5QkLK9OxnPji8B7Q3N
	OC3lgK/4m/7V9pXWugXKkPtvVIMurcHSg6go4FOnk3YhObC/tKAb94gmLk+nBgMVu/geDs/xPm0
	W9HzBcmhg7GC/7615RyKM0aUJQdBNRdgLqz2z+/nTc1wp/9w7HdA4Quw6KzdPN0ClcnLVHFYMX1
	0Oq8SPhOZipFwMd9ABJNe9PGvi94D4XTuulIRbKvpbPS76M0FYjnxmXMd/3Pv6sj6+U/bGhqJEp
	uJvH7jx2tpPEV3Z6HNRjBAS6VMDP3jKmrhg==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr24538095e9.20.1796911501358;
        Thu, 10 Dec 2026 06:05:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:29 +0100
Subject: [PATCH net-next v26 12/15] net: phylink: add .pcs_link_down PCS OP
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
Message-Id: <20261210-phylink-generic-pcs-v26-12-5d6de3c16e33@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=aQeZO4TWGLmraFx5Q2cjd99vVZoOzEiMTNsUI0vlsa4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxmefNyzOP3fziI3+oBSoi8LzQz4iLYysSl
 m/IpjuOE8qJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 12d8B/9n0Ik6asbvbO4Q8N6R2Ip8qUwE3aI62v6XrENavgbkBq4lSxMrqMv9LshgWXLcF3sIT/W
 x6X90IhXonM1G2Jz5fVVQxXwmudcqFpzc/b/WweaMqqk6QWtrNM2JdXwWzYrYEzH+0xz/Ex4SDk
 Bn95OlZQqPTIYJUoOrJ6Py/Qgv/vDvYE48xOwf1irD5dLmIOy0pRu8S4gQIfK779+1F9Tw0kYtN
 C9j8Wdegvy6jkuTerFQGffZepjHhITFodT5tLEE9mSWJ1mGjy0zNNZI8l11D7AeWSsPos68tTrl
 JdjSmHb8d/8S5PUxsFMb6pLCVJ+nsl1h4xIeqJxGkBfkceBv
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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
index 0991f0f718c7..d17e41b06b78 100644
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

