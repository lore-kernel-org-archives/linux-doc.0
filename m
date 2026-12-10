Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906119;
	b=OPV52a+aLi5tay8oyn8tZTL4d8GqTgKyZgZtLL1lAJC5CFRnlhb5FxX+uuMUTI9T0Ell
	 Qq4GuTcXH54V+Fam/PfDPVLgsSJheLFYh2ccHav4AUhi5qp2Ttu9MjmE0tXs44GACYeCB
	 kGrsh4wqdXA23+njWVdcTbs8cG+LW6zZ2P61dd/JPYk1C8oBuoCSizqjOGwHHM5DbDN+d
	 Cfys9dc7deIToGxpI8dkFHWdFKbWLC2WuBDHSz2PZUNclYPTjvXQQzXCmAyW1jm3gbFFp
	 2iOk7L+mOhAhm1z6eHCzjUnOm+RjrjhjfhjbFYeN9UpcWC5FmDcmRwd2hnB17stD1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=HdDuqY701kfOK3WcrpCbizwGqAguf8kk0esJP9h8O3ZqIb+TyOf5I/jA5n60NuNCeP9/
	 iTFq/a+JWIxYDMj1VgdIjF18RW/QcUDlMzdddQLgYB3iK3v/19wicKRvilMMxTPc5JTf/
	 zUZiVZ2k4k3bHVmJrRmGkB8IO4onWoXZBASmlcYie+KcnruyA9GEorWvY8a3iN7kpC2LU
	 nJGcyrmQ2QWFy+OHk8Ba1PuWgFwX8GiCLAHjlnltxppGRLRndXvh0ZvnneUS3hsyxhsqP
	 sfx31RXxF3k+AMsHTXJEoN3SHPUTkBgqXrhjc5dQJP+OK1bU2mwMZrg+v4qVbXod7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C38460A2639
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C38460A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so15390575e9.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=mprLPGNz9wo5ZV21x9VFUUPdCrIA99VFmtUc5b4xqFUKlSfRmNAQhGmJGeHosa5LdE
         887jluXnEw5JHy6fouP/7pB35v9UPHxMc50tQv+ENYd1kyMui8HYPbkZ6MyUh4rI1gPT
         F0BQc0Z7tkIqfblGnTcfzbwt6RWSS0wzghM4cfCb76L6EXQStzyjTa8ugJP8BdllRIp6
         TyBD7Kv2aIytEEIjoNQtrnMwqbkK8YbodDgbTgrDJOYoVA1Crn3b9q10wlTcUNUmIB3f
         DImn1l7J5pSZH4bx4oRd6Uo6/WDJr7RoVVncBtqa9pwUlRjer3E7H9zUAGhawPFMXKJh
         Q5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=rkzcgpNphImjV1lu87vzBx82zYMhijgL9zQ7QCxJHuY7QyYHtiWukb6vKRkQe5rUVW
         5+RgrAwftIfWCB3d65SVCNoSWSBgJPEisbw4oXRYBG/A0W91Hg+Ue3Oe6UPqZi/Yd+x5
         j/hvqTirTPoVRsyup+kLJ7Ssa/vgCDbUCYzvEveShyX7MN8a9mkfd117+PJTLsEt4Dep
         UGo3+I//sVkgz0lN6bmDl3sndspCQJDCtg0xdgqYXk6YtCMn4Kc+ISR1sj6X76qtbUfL
         QFHjNFvwEnZPaNV1eUHQ0ZZqsMClG0z55ppRxLJesYoBUEtrR3nVFVMXSQckWnTXCa0M
         2btg==
X-Forwarded-Encrypted: i=1; AL+hErGY718t8Zdv2iVwry/0F693M439Rh0PLpnYHjYb4OB9EWsrxn1TJ3DmJaS3glCwpx5KiWGdxw9v0zY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PUI4Blxu2JTSjtEL7ZoMrUY6E9xmWur+mZUpmEhCXc29ITKew
	tULOKpMG5/Io4fW3dkTpeyfQgploT6/KETTkj2UGvwruzMeKY6N6Lelr
X-Gm-Gg: AZFdTZc03UDzLDSDGo+sR/769b2Oa0/+deQZukcpot45Rue2Nx4ln8KNae7Kc3d1FbS
	y14Ac9qrmMK+YqCaXGq9qHTiBzXYz8qXQv1/IwBCzxCk6O/8xaERCiTpuKYdr7x5gZgPSWTM/bV
	mn2zlR7g+gz6eUc9/0rmxCwTOiyAuPIooCfD/lo2YzE8ijfq+7a4DRQHZ90epB6JhjjSsPrwYCN
	PCaYhoPABbjCKX2vKiUG4Ge8VJfHwIVY1Na8M/eH9fbHGqSsgDuJKd3ypTnSNDNVoI6Lv/mKsK8
	pFkUhtl438BZ2ccsIJ6EMLuIE8BKKB0yAM5rSWIEY6tjYzLa7oPBcqFePrbxWAyOkkm1/ZXFZQq
	pFeIwo3eZDovS0Mdv9DaRx3Zxl5dgLJ/CmdkC66Wu2YD018KCrzEKYAK0RmeMYWXVPxjeapESKO
	SPPu002mYW9eg3w8ZR+qfBXnQIm9ceWqlV+YRBorBBUf58I7/01Q1aSAfXMxDEvlV9LlcEUzCiM
	W9tQ7r/ehJH/Oi3F40644p/lA3ukO4BmGc5HbtSbqTeRH6TyA0IvQ3vPd+NUJsK7+38qz1zgslv
	/xsP9I9NMaIw4nLocMrD4ovnOU6a/U215H80u8w2//u8ilEUo3Jal/gIHFPLiGKr6s8PsWFXdc8
	hsq9bswb2I58heqF4JxIrWV8OLnFb3zSr/g==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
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

