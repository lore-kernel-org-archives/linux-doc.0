Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844436;
	b=2ee0Uri/Dlgr6OLRG9XcyM6816tkZpOIE+mxQvjAoOr8Via5YOQuqHiIVd4Jwnt8etxM
	 7+69FObcN2lRTljVEus8ibltaK7eg/unek4ZmYU/IKYPASm6SptV4jGKmPOOCgq0rLiFf
	 MqSPfwSt10vcD4G+4s3t40hFRS99quTMJxGxI8bvwW1fNft2DADf1E8x4WJQcN2MGV26N
	 V658CPgixkcA1eu8eqX1WnqTdAP4d40ljcSXSZ5DpfDlfoLkP5VsE+YWpwlL2sDCH0pB1
	 IetdnB36cO1tR3s1o5s4hXotpcSXiWL9zPfgphahoYV+H8HdDVh5lxOZLGXRFEYvYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=Fs2uzD8RgO/fprG1mCecZrv7jg6Ess+CH+n222u+SIvbWEX94V25iDQTRNzmaNEx06S7
	 qO/Ww3miKe5iAtzNWvO7AH7KK3MMdPQ0X0VmUwrk82N7lBfgYbkQYrX5RI56gasReVxvf
	 ebNyvxqkx4OgFhyaACVLjAr5yHuCz76rop594k3c02TztXNjERq+sMRAA21OoMaJd7D+s
	 kh9bdZjQTRchKGLh/KpzzDlvM5AmurZdnb6bcxFBUgd1quLYQ0CkAmNrMUvTmdk/W4GjI
	 rGjrsh4y2I/Sozht84RBNWtDGPQv6gciYNlYFhaoblo7Lpm+8+6jVNxlV9z8IqAoCFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C9E60A5BCF
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C9E60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso897281f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=IBREDLlFwbZn/smaTneNRBgw2fFVaDDZgili6rvybTkRLKlJOPSgIjEfGc275Ispk9
         SEzf1H6+g7wdN1AfoG8Y1tVhjef120Zf8iFV7UWxqBa7uRPvr0ehaDwyrRiLCt/BtU5Z
         Dgq5wsMITuOkfRwclW36N1y/WfMdYa1YQD77uHzIjTXuW4U1g7P4qXRxxVEfZPMb3fjq
         ZdM4F1t1nH8iqUfG8KRY8CT0mKDkjs6ACGrv5dG/34Qlq+7pYUVVffT1ZvpfRmXE+aey
         DV9IVO3YWvmuTswWYmNNKAVZjA8I/c6ZGwO/lt9/5+8lzfVI64lPqJQNQ4Hi8OdhffYo
         /VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=XAtvYU+gf72qTiB7vdo1HawoHGBHBzranAXD1VuKkD0HQUfXczKV2eXiCGQ6H/babA
         8qRCX/tNMFWFaizOmbV1gc/1PlzxmlsG6OV37a8iNieg8HH9R08ovwUCLLo9NOgMHY3q
         kjiaY+WcoBp/vyi5SnE14KxMlIEfDVM8v2LZseagdqFimGqs1JrQbXkhv2eQrhzSp6uG
         cH39VS6pES1Bmeqso7aVuTyjLIOUf14uvxX8NfuRm708WvGLg+OeGxkjXhtAS+iAjbrF
         ZMgxH/sLMKy07Rksuktt/dmbua+0BD4MnpFH6/Ot+yzi6o81rvwesYkdx8BBBYgsLpuX
         QuDg==
X-Forwarded-Encrypted: i=1; AL+hErGPlwc8MOC5bufRAwr+PuFsPPNBDd/jrXAilZ5BDwZD5TdrjpBVqPvSDGr139TIVt/pwcAtJ3r35a8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHOUSqztoSDgVUQHLpFVXD3+XdX/QIV4/a2QWa7Oykwm231o9h
	0skRbaacYVFWRPpZcthxWI8Av2gYyb3brbJKZcrt6kzf188AkOroR1ba
X-Gm-Gg: AZFdTZfJ4er7ZHPVM48mzXxH9jkNEa5Qz7CME3adViTEeonxyuHDVfmw+I4MntLrcQa
	uk+LdCscirwewF8lHLK6IVwLQJQkwL8MQMkB9c4uxP9hqYwt0bAzYlB7qtZNIjI479ShB5Ratj0
	gxQO8s7f3ewDi3Rnwow/YhFwJVkZfezDATgL+LxbRhhywd3dbRQvs2dd0Fb0Q78cnaPKB34F4SE
	XtvRdSOebg2zq1Sc9p/vaCONJqAfl2Gvh5LwwaNVrA7nqqZv+bB4qlwFoSBTEx53XMq0n5jR2KD
	9W1kAhhtsyvf/fzx6ZZ8I9swEVIt+0lvglP3OREYYXl3iSTVDgVPFGYkl5/r7Ylyj/IKTJ3SWNF
	WLxflBEOeEBJA9arTYHwGD/kgIp+TVJ/jerdviE/6qDwqT0Jd5EgrybajwkbUlk3ZrXl1XB4kMV
	YiE8scY9AjDkdGDTh2Msir/E85GNnfrjAPJns8HxrDUrUUD2xDKvim3B7YQNqgO9g8WOSUMZqO1
	y2jrOZgXVxtWDRZV4nR2+36DRl9eK4U7DkAUx2b1kEEdtwGTwS3Ghtt0AehDoPHOJQUmWc/x2sW
	IKcqKb/F46F9C/SC9MiyV9TEnmnRc8hLoqYPNeQWHLHsdmG41BBgVgOiqKD6KBkvzXKt8Wu0IiY
	sAKDtJHn2xSdxZyoPvwXs1X6RZGXy95uIfw==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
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
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..a642823993c3 100644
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

