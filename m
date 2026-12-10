Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906117;
	b=HCSJP94P4YzeDWClnug5lwgVQSjjuVgrY2sE3DhSCH5D57UlR/DGjL6txlfKDQhgSw9h
	 Hz43D4Vb7tBwOqgXrZjxbfduAA3yBCdPnPx2uFs2PwWQZ3kvGR4ZtN+OiWZqUW7VU2o8b
	 KJkKIzWu3xiy6+OYFcDPklIdThFeqCsdIFJgu+QBlpE7WBQweKOBUcuk15BvWnfUHm6Fg
	 0iiv5Xi6Ja2BigGUjkgc4iPvJZfJeQyqSDbmjLG4VeBn5P0x1TDEF4/FWAnr66s8xcGSv
	 0msj3gmCbqx4SbfwBr1ETdtEAuhpWae+HOanDJepOBO9ADWWIpAe11J9uN2rPKljjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
	b=LG7xrAQIYXKdkAt6cFPwJsMlDoD14c9+KU1SsiHbsZ28xVlhDDpDKVSGfHZSi1CxuslV
	 DuoxGU4KsRS0qgv6Of2BRb720Sn+uUYyNH1nEmS25lk++4hjkATTuLHFSCmd7+ooSdGI7
	 ISzYT5MHQFDrheWA74+blE2/6DVPf1F1X8FNzEm96uuXhTj2nyFo1hiQaTJZ2q0lxfV40
	 VgTHlnEJdN4I98RGW1cL9EZnxUhtCUEATxwTUylwsR5dKg4fve0d1bNaM8FQrAnb1FtF9
	 6HyMLhbfYAN5Ks4LA/jR/x0YsQnQmHfCR8DtU4ih4qUycw13JwzqGFbYfBYV4h8eeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FE960A260B
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FE960A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1794644f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=TycuAUg5Zc/RPMJJa3OntZzeQRzTtmcqMxqgM1cJ6LCBjEPQohTW8hvNEnloi/hFs8
         XIRC0jasjdqQ8j4cOe3g4FUo/B8mat4+VAYMfQWd0M77Qk+xxUu90ly6C1gAmjoIu73k
         FjCQMd5P8PAcDy4NywWHxuwgzDxa2vR9hWJ89BDlryrfjk7Asu841aHMMbh1Ho6D4EiT
         MKmxZYXITEgqh5l7i4CD5Iki4YgutJKIM5HV9NnrhAHI5hsHI3hxIt+KPTdCzWr0YMBr
         Ad35T0coOnIlzvCyVOuNdMPaqeWNpql8EHKwrxdeYm16FW5sCynVdNLlkFQ2OQKVEXS7
         leZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=AMy8lz9ok8aPo9sr1LolRd3+dylZ/INIVDlE+DawdKseAJDukoBUYJbQ0UfNQtuvHa
         PsAUP/++OGgZMbVTG8JVidyjQkk4aRW18G9CuSD82ZMo+b8VdY3pFyFCwixV6jDeMgA3
         9W49PUU+D2dS6K/bEZmDrWPbw4wVa94RXhtMSBe8L/5PKsvEO7EGft5Y39VtFk6e//U1
         g0AA+CGO4tVski7gtn+2tfZqZuaZqK1NeSb0DAf/xmLu4u8bGqO8Rv6iQeis6IyXF8I0
         oUqHVvEq8XXA0t6Bi9GjCuRpl0Cfb99D/mcFUxBm+X3Pp+FdECnef2PaN+PB45wYsEi8
         bolQ==
X-Forwarded-Encrypted: i=1; AL+hErGLM3y4bKRiKtz22A3/dTcNdHt/7IteDWATXtSBEHxeca5h5huzdSeuUnl6j++Q8FQcIOjdS7LBnM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFThtS0q5nxJCNHMxgBqBa60OM+0vVIvuvBECk36rkv2zLP72lC
	svwtcb8HMU3TepO6W1zosN61nFSfEwnzGXzwWd/DG0vcGDQFXE7Fy8XF
X-Gm-Gg: AZFdTZdeIu/pEkAbuXksVQnaMnDnmNeV1vqP6SiVM76JSUH6wO/43oHybma45Y5JA8V
	w9F+pljSQSwXvLaFFEl2dvRgXakSMbh5nb7Kd6MavGrBsNS+xHiteP4FfmIioIzjkGZsEBRk9HI
	RGqM3hCl3NpUqDVlHUmBr28wg2zcR/Yq+VIM//qNxpXvOEPaaW7+bYpQeKRm94jH6QYbiQYH+am
	jyKa20MEz29/hGc4QDufeq4iyyirlK2fmlCIA4zh+VtIKjz1IaYqmMvGvwcNoVWxaKJyNRErWfN
	cPWgBE9pxSVj40JTelh8FA+7vIaraNuNxMgcAsDbxHpuhWjOFc5KrKNyOYguz88SEELYFE13g0A
	od/zROGyae4AlpaQ9cyQKbQogNY9Kny54QQKLimIMCm1+kLMPw2aXBxW07lzYbBhafwjtsVuzSH
	iOTxrvj2sFclH76l1BoQSL2AP/ata8h2njuOScrW6M65UDPPFR63zIYRtY4GAuWyiS7cptMmTFT
	1Xu1jhKX0Zi5WrcOPyPBFeM3ZLms2kssUggSAJpWZBa4/YmZZtmJ/LW5HqjJ8kQ7A+5isOsbIAL
	hOsfLVHDofvO5YUB/qsQhDX8rovvOFHaHc5AKuWZd6pyl0ScZiTq9dQr3V2TROtDwz2N/TQTaSd
	dANL9biduMJTDCV79gYJKdJpfoE7Sb6G2/A==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

