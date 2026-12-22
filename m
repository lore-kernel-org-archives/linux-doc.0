Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956349;
	b=FtunKWe42edixk4HMlIjIXEbyABgKpnJKVDKYAjyoYhx97qZdXzuTeNO1LVZzGmL+gsa
	 CeDgEkehuVYF1qwovpB5rK/6gjTcHx1QPtzh0b2wjl0nasvvafVmsXfUDqie+p/5j+axS
	 +km6dQwMLbmnAJrr3IQXEr8ekykSukTKhn3wr6SGDFreZherfWPxyQh6acJ/lS7GiXjnx
	 yg0xo2MU24HwaDk6jFi2flViZxz2Ct+2JqXEc7XlSErgssdgmU8KmE73QfrNXOT8pwJ5c
	 pKjahP3nkPFB4x8oYSOZ9EwkThebht1cgOko46zdVqCtdNcuzap4RXcORRGa88QafSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
	b=aZPKRdqZ41jdB0ud154NoBP8o3+FkhW4vG79NqQZ1YknJNe1zr70f/Npi4NyLSKOkj7i
	 NuWS2ylzH22j0rSJIonOrUEV7pSg39a7JfDy/FLFH/4KWd2hXijgOLjW38Qn6rm3rfvEi
	 8kvc30qDjbFAENv43hbyuogCBnH2sOn86nSDiBOTyOb8jnfNUAEHJVf1FOFZ9ORsjzwjU
	 QDCYWaX2VN42QhSPwL2RmHLDBPfbSzq+uvN4WKjw+xrkVQdnpyYhssangfGVCMnB+deKq
	 zfnZoOAvqMtTofxk9hqTwTSJ31RBHiPSXCAri996z7MOs4PlM/YseSDnCYsYokj+Yuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A31606A6A1
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A31606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so723717f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=RVYNqlrdwOk4HlUZOgb/CyLPaps9ayATtnkLR12lXNvyz2YlMRkQJ32S9g/vQ2srQX
         tQD1UgjBBvNiY1UhxvF6u81cmyBJOn/TMxgILVSqwVqdQFz9i4QYDHICYe4y/dbNZQj3
         yKGCHIMo4EiV2gYzpZAAfpy9JbGpEs7hc688rKt7ChgqLaHGIYUpKDsb9ZnFpHgH+voT
         +SQbOg7U68cYgHfMRf5o39ZOZckBUui6XQXDcpRHPsOGRrYPV//4B+VPw3/FWbypvueW
         6OmN0Pvc8WuaEOXs0cS1oKnaT2okqr5eJDfm+g00jDtOgaNfHSqCjz4YC5uzL/MngF/J
         8ozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=JQbUoqQ/cZfOTvuB9nax8y8sp0KQgH4rHNOuMwIZR6UJEAJdnifGxNJOsr4YpeOZrV
         jg90rT5J3oeRyu7sNi2oqI4suBfvmnohpgeE7vzfB5hJ85pJKmB8NoR0dd4hyO1xeF5J
         Bcy+8pehhWm6uICKWbZmfywbhguP21xzdO0pidpKycLGW4cq7w0wpl72smHFzEP94lGF
         hnJTiQDnVFuQmZUz0Bd52/usm55sCyx3D1aF6YosaheEQLJs2cf5V/pFeWMKHsJViqqu
         UNHiD/7fAihXvSgVbzPEcb1FHJMVi3VpELJHFx3hUEbniK/FDbfPMwxP7lHzxQ5hqqw0
         S7iQ==
X-Forwarded-Encrypted: i=1; AL+hErGeEHOqPj5x35efiBVs/z1jxONmkEY2rxJdsIqITUU/mC5sbx5TvKzKoyeZRdRg/CU6Ds6TSzZoeKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmvEz2eD0v1UAvst3wWDFBdZL7ksk/hrRxwS5oPAevqSWncwXo
	rmwv4CxS21O9UTOHCDfBT5BEmBrb2oPTWF7HjtUX6GddSyfdxouSG6OC
X-Gm-Gg: AZFdTZdlZjz03hrLfr3fBtnoZl00kOi4IhhW+TFSr5VL8Ts2PNzwFA6a3ycjFSislYl
	bx2inXCqi3GWTZYp0F0O5TaS6V1y14UdrN2dRXXFuKx498objEhjIcZG9eOu/jpGivmJ5tjIsO2
	Dl9LyM7W/Th2ckLLH6zi9bskk8GLj+Dq83E9yNpWnjsqEBsOFVo95BJqI9BvmhPqrwu4Y5ppeh9
	7yEVdBLrfyNrby8Ro0qsftXTklptwq1S8OQtjPn6cRZnaUw91FAq3yjNTNtu5M06Cs7kCby8W0K
	z9KRJRkCvYTRB0TNFNogWGLzqChqyIFODwGJLEX8adKBLfhSBgIq5x3k+nan1q39GkyaT+4GgV4
	FKQR7zBwcSaeQ4rIDqpr+Nysbg4lqBrgj/5u1Bei0TTwV4ngUdRW29almBsHbvn4uoPixpRHDAV
	dmbyHJbWNP+DAF+EJsNoiMvSKMHfApw3zOaGa28/n0c8wVoQZJeeLMW9Lg6OTKKmzNA3JWxWI/G
	4cwrix/lZGtJvMFrGpYT8xDIgqiOTlNT/osy3Rr79t6bNZsopbv35UU7ePEqWr+YElUWKCOoop3
	wCekZMsUSkuPkZTrkXT13TxPi0QZ7c/54uLLpRkwyrvo2uEBD5TFSoAWMShZ0+8kuVZPuZMmO6R
	AHYpPoaF7UB/xP9BG/7RoOhe3ET/Wqev+GZOY8sqnZv6YqA==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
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
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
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

