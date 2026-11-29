Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993606;
	b=GQDTO4EUq/m0AyuYSK5PwfWaNkTGpNwF+9KbtSFdbqvwMuzlGWyV3bsmvZKbl7a7WDDo
	 yDNbvSJUix1/ldkgKKpogWTrYXAqlXxzABymA7/Yd4Glb/G2+zjj30305DzxNBx/35DB/
	 1KwUBGg+8yP9doRCTM728n3Q6zOnsiZuP2/IG9yaCHhFF2hEx4rRucKLUFyA0Jl9bvvmf
	 v/JwbbQYeFehZAcg4LJF5dsjmCerLD3NoRU+qiJ52iCPoY3Ib53c3WfOXbpoT9R6T9sxu
	 iHDaTu2TgSdei3wx8vozQg9kQDORQgQz/MEpqPwGOqLapSzIN0qpIx8skWPuu82WMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
	b=V8hXWnmLIdlW3UMVsObzeoQgCLJzWNhpztnL6EmcRTDEstjC8R3V4cNs+h+8yO4A6q7Y
	 bZ+Y5/nQ2hR/j2ctQqPzZnNq2UK2sUJD4VMCZatuNX9mJD0FlsSvy7c02pMnqVWW7oXTc
	 cTpP6EMyiwe9+1nbLY28Q0gTIba+PvR7itO+kc1D5zVjiKx5eT4DMVkhH4XvaFiUOKZt8
	 Zz5/1Nu3/ZhEMbzIwkEPsmWP2l8pehXxAHSlmx4vzge4TagxonIHqAkS6NOFfM41fFAN2
	 VZHUUd4xTpI004OoWeilW5zUwE6aeXasrGIrmMk5+J4hBrIYouAKdUK2mZa0ApADhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9F560A2605
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9F560A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6611906f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=u1YEwzXiTb9jJenenbpVlw+jlclFYkj/IHTJl47PZdVSr2pM7rzVc/KWAsfOO1aYcE
         55kRcyRXZhXeNyRwH6Fa3iaOumaNnXgsKDQrIx7iKzmKTwwjWW9lnmwJA8s+22p5Blq4
         PKzgl9DY4pynR74OYCHMl2cT0Ddw8C8q8lv4QupMsmEucY92csgZvI/D4Oq8oedlqtap
         j5goS/GpnGg/d/MjqqXeIwcfOVD/hZ4ljqKokRidri4xbT2C9GIP4cXpDogET2wWKXfB
         mXBCmlh6l6NiNJNN/+EtowGEOFbfHaFLzZnPQ81ftXxTuIZjxK/Yeb7WAWrrM1fY2x/z
         rtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=ck6pscMj9lXp0fyqPSRAx4AVh/BVnir88c/dIEdI7clRk2/KKQ01Xw3qXTWJPRl1XT
         yCQLZtzwucZ38LBHc8/JWGQqFOZ957MSMAMlBAzHxcq9QfPH06CBk/ZgRlpm69QuRNv2
         elNWSdDk13BHIUQqC46mUxaWGWyY/yM+3a/VXrz5CkRqjhOfDMHOkHzekqe/V4zjZfLZ
         GwTeRJ8KNTHzhfhLQeAKf2yL9ErBNk2BVWAAYjCw0f//cZ+wCNG1D9cV2quEhrj7ayfI
         8UzHsaZk6DTmnRT3pMqSQfxeC8jTQjUgp7qTr2RV98b48gEtgsRBgG6z53+ZZ4sLQzW4
         d6ng==
X-Forwarded-Encrypted: i=1; AL+hErG19EUiSAEAeZsDCp8Ntwto+EIo6rqrgylwgVK+KJ4CdswaHCRzt3W7buMgGo07m6QsZ5GBYk5vVu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l4ppmNnrOvDJ8DkYrd5iV3jnW5rGe13VBozOByr8RgxgjXCOd
	WDq30e5fe8XPVUvpft8E5hxzDALxSkloo1N3bV3qZpZwgQdRGg/CQiiJ
X-Gm-Gg: AZFdTZevhPr8b9mt3yv+9Gwkl1qjG36SwPTFv96MsvBnuWC1+ZGjqPfcKwxniFxN2+y
	xmRlhYYej2EH2DZ2ap1if7QCFBJDaUfprIb3yJltl0RGqK4FvGDBuBMCjBnqS9Nu01HgE3+clzX
	JYWuWxnXD8lKzfYl5MLIuTBXp/4t1RTdCB5sGBcUV162AMivD46es3p5NtwdHlF4390bNqc4ciQ
	R0Ow1FOveaqTrIT2GYzPX0bv0E9/fDc5ErFxVgremiYX9GMRNP2KmJDWIKFHrnw+OlGqP++uwti
	ncItQGLPUmxF+O3LeeZ5gVYFJs280n5mqUA+F2DXRdeTjlWGnfm5Sta3d0YnZuZgbGHfwH5Mxcs
	rlSuh+yNQs9xldOv2kgAsMwPvPqhBh/y878uPzrIq3gOZlxR6pZ3+JHPPrsyuulsBzSQB8mnqQW
	+Ll8eBjNjpcPbeZHhqTOzM5/0/af50brYhY2Svy1kZEtj5TmyAT24BzZxWHGco4g99JjxI6zpUJ
	Ux0oWVyMrALesr/z3bzSW36b32SNwYYERcaQkg8ci+2U625aRF0B3yhHYfmOFJstbZjDgSUZlgi
	zo5s6dCSi9WnJNbM6c0+4npTS2JS0XvIYeBXzVmqho8kf8EwG7ijsV5X5A940aK7daj9IKf3fH0
	apNFKzCAABAS8mbjHPw==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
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
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
index 68d5736ca3cc..835f789b49d8 100644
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

