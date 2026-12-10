Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911501;
	b=QuTc8aosdDVL91X2vKPRdDuruPSTu5KBGjjuh2Lr9w+92qiF81fgFtf6m6/ox2NfQ3E4
	 VzrvpRsLp9UiYKP3fapa+XROFKM1G9GO1pOzSIO7D6ekN4W0M3/akC0f6n7HoIm8zGylE
	 6HgIo7BCLbH0UejE6vSKyx1my/j93c92sXGGlH+M6UXkVlk55ZIprQ3C/g3Fv4GFyjEpH
	 ndOt4qUvgg6wblN1G/K62fvcNLWsCgdOH7bLfrU/nm95tv3mwYaInrUOerwMEK6oOOEG2
	 GMjsswnKe4N/xT9+/MvzAIFpX5AtGyLbQhPrFEGNrWY/K99lx9D/A+3ZwEm5SaK/wjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
	b=ZD0cf/lT0En9E5kxkD656I2LNFZqPSovz+may1LjEAEaAuE/S80BCIIe/skfhadshTNO
	 JB0qqpRUlnWrrfKxcFORDDwnXpFij9gc0wg0LpbcpzPHbc/byxJwZwHZSloc1Zotpozg9
	 bP6y5CutE0smVQQApCLfdhmNoi+rFniPvphj4eXAB+mhKmOYT8UUOf7oTDVMY9ruBYpu1
	 kUtQttQnNyb6ntAkTrM8weHy6dBx55SYtLBEc8Srkgf+sanezI+jVnDGHLLeVU+j7Z52o
	 ayjF7kjtFlAkToe5jFE3sbrTgW+iu2WYxMr5r+d9VGamEmhmh7FnFr8S1r5tZUC5x8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CD360A6F61
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CD360A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16280955e9.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=nMOBIMhqBgYheQnSH5fZP7qsu2A/DdIP71L7oQ8U6q+b3ar9vE4IVZJyjJqvNzwU73
         tYubP1sX+/sFTJ2Z0KK2vQ4RsmYc1Bz4qw2/VO6ZkUgp1WE5tZS7GjlrYAVk1uYiuMli
         eCju9Y7apOLwABi0f6z/ugCe6YMZkCRJezC0vVlqWgSabUO48CENOUsRDTHsIrmKOf75
         Y8peHsIMicGLPXGi5SUSRaaeupErj3JhZgLuJRKO8EH8YjsrIsL8ultdxqCwp7GUvKuL
         FgopctClojXV6WzICKsnNMaACWkLktGtdxSwOFBUn1B9FOa94NcXtH/yNyyNEgzwr2Z/
         9C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=t+LM0+OayZpkXAzPSjpV0yLV1WFdBRB3jGqlrhOV69OjgCrAc4PdDzVia81yCv1LiE
         8thax3jJdPVAlXQCrhaLkfnjX7JkGRL0j13AqKwx8+YSbwWZTD5Y02c12LPKMme0lNoi
         x3q/281JkSjvSLElUafuWKbFi9ifTibCnGjVdBrL9dYO7RFj8wyXYDM5QdlWhMo/36aq
         FkPgM9uA8+mrEtpHQtD275u3MwNVl5u8+BxoRrPbx8uXx1qBmZ0+kpM8+0X8WGMhPBLl
         CkWmXTlvOb7g4YSLaoBDfU47DWUFxNp9edDavMn2oySUfatpQL6SeN2TxC5SYGBp5jag
         VhtA==
X-Forwarded-Encrypted: i=1; AL+hErFZl/igffjVYvhYIANLv1RI0My3GysLQGJx8FPesz088myN8tOlrIxei3JmYS+oKgqWdDIZnj27W44=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R4Nl1ANWxgRXIYPq+daVG4K1lvKAI/rqN8UhoAU72LCjXIkDm
	IWgyrzyZwU8I7Tsh+m3vzyk5xm2GvIOxObK4PznJ1ffzKYN9zVsc74PP
X-Gm-Gg: AZFdTZeq2R1mZuvMEnNAtaDdhS0BWSQjpLAvPLXPrs4o+OYwHSCXWOCSLAXL84iIa0q
	uEi2A4bCSSld0hri9nC7B9J+BMZhQDx8RY5MOX6rPP8yepRkDKtZneOzyty4Hnojb74yLj5njLr
	Coi+zMW33/SvHsR/tCpJF+IBZcJ93daKhds9LoKeTeoRgJlHS7ACBykAgbRu3x7oTvRzv+ce3DM
	NVUv3jzj3810Vmb+VpxukagGOHLYif4q6x7/mxYI639rQUJmg0F01fGzhnysEACMct/M+uD+NAu
	erckUP6LLKhexoUHF9Ata3pw8UjrY3EEleV0NEZI2imUJU+pD6+VqOH3nylcpkGJ4HaACfRs7v8
	k+9prPzanrvj9jS0b8U9O7Ex9h0AjOGM9UeJByJ99QireJwBx3rX+dedHsZvFlWSxCsOO/JjJsH
	Ldn7ESmFoTJMMX6Kz27GZQZy+4CDGU9ccq6UD6cJYzKIWZl1OPxuL6t+oOnqGRqKdZBc/oV2VP5
	IoURSu+53gsu8P37cBULZmDdADmsxYcaNI5Qp7mRYzHi8sVnVHuCUQM3Jzjvx0XilrV7//Sf4uA
	JLvCH+uwK0jpvdbaCoj1PueefGDbNlVxr2AmfHrMaARA5IoWbFZdwnQ8Q+5UbiRUJX58iGpVzAZ
	P7fZH7rSNwIr7EUGxfXqnHkhGDr7pzKOQjw==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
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
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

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

