Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737794;
	b=5HGLh/ak/enAdna4G5ESHh5QxYHDLoJw2jV7WWLicHKs+gW4Ef/kfznpxwm+TWFU0cLv
	 ajLK0knxw0TFf5RTmzVGPFBojExgUXXZa7mOZKVN9s54zzFFIijXRdZwoeDMgPIlTKXSh
	 RIErmGLJqM8QHHxRlbGQtlh8KHtr9ACE7GY2JThAYoNsjoBPSHCGRIMv0XZnsZ5SfMAhU
	 UGz08iMvxG68EFl1DI0hov00l4E5aZt/HyRA17L5LeY4IVNkB7AUgCNFX+UobTPJN8eIz
	 hK9rVDA0U100gkT6S3mdiBCxafY4SueP+vqII+qjdkwYXG+Xt9FyTQvx1e3e/4NN6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=3PQmrI51HuDXhxQ6pN+u0aANT2Nb7SmZoVBQb6KfSrXZH7yTjlASGwIQWufDHms222wy
	 1QAjMF56YxU1Ina6kWUs3wUn02dkSaneYuNQQxiTeMHd4Ur03GR0K4d/0J4i21rnPnAHZ
	 eoVil3ClCPc/Be84l4ZiY8s4iyeHmq9faskRS63/ZfYmSjKzQo/B8bkmMlZHZeVSBvUBR
	 5FGF1JNQBDNQzNLTBGatrM3LQgW7SPZ1G4IKTjs97ukyT+z+PKtn09ZoeDJhvF/foZtTy
	 oN0Cc55ssvr8iq+j8WpSl3V4JUyeIGxegNmqO2X0NFu42MPInQmp6Sc/4khTCaqIwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A763606A33B
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A763606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnYxVCHd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso43519135e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=BnYxVCHdjByyLua/E5tVcuCZkvMI54ce0lyVEU6jqKOOr6Pe7CGWAI4Mg3I2N282xM
         169rKtqA+ZgQwCsw3SW7hNZI1yILlAOsJWjk7LR6WIO02LD+PNdpCdLLKr5PrVw3ITv6
         WZPsUrPhiwvq4XlZh5Rlvqy7Hng4V7/832jKUw534A2BlX4b2kXS/z+2OrDN38I0wgxF
         vHBUQrwhaOZixn1IdNp6kchb3+KSPlkpPUdDI9c+CQzvLXHOfqxIZnH2O4ROCnJ408yr
         8hXKINMbpJ5Gig3WeQZN0m7It/Dtk1Jh2MsDpC+52fjzXKQqFlm5aPwcUCXltPV7ZUzJ
         HiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=FDHB3FgrSTTSwEA0NO9vI4AJQEyLqsKXUJ2m+FydfbanC3ZXc27BDx+lHUQC3EgQ7A
         Zj7A+D7irGEV173M4t0OovzHxj6OjVLp+NR4Q8HTSD4B28lqp95IGVB4EdETWPZT7PPF
         WudA0xIkG9QAWAZptyKNO/ZkwcRU41BZXh0egWi/+ldUJuR3sbIDguXryhFQXUa11LrO
         tZE5Rig1pZmtYIzKH57hYcVRa9FOrnNqOwyy/APpjZLKxuLndFN+gRVGf0jSwHFmvJ1W
         2qErjgJYQ7MfUgjnN8EGZbecIYBJ5EM4MQez1wPQD+WMZlqymH99tk+BpNnNHjzxXEyc
         H41g==
X-Forwarded-Encrypted: i=1; AL+hErEB37rdRVq0v2o7VaEUkwW5jHNwD/N2guPX2jaGRnsVQSICetRA0g4iysz40NA0soPuuLOdryCgy2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZvwLPCHtcRVphPRggFdauqx45MZoXBAGsoXXnt3iIDG2TYqqW
	36COrIrhuMRWIOIbK2nYZEv3nCYBBLstKVgBo3zx4RvbF9ABwKwvSO59
X-Gm-Gg: AZFdTZdR5e0OJIujVIrsBbCwhYqMIozhW1lC0VFCbGlVCav396QTTfI+51IZYwISFPe
	dO7orpW6ZOmnshjCBIrHWNHzeclOqGX9YFBOV6AiQOCuQeU4yJDnSIaEK418GW/IC54wLKJkxNP
	vxioE3ZY6thxoTNPgU3BqMZ/NclK6apLqlRwNxQQLHi4AlEdP5pYQIkMe8e1IvMk4tZ4wniNK7k
	d7/MmJ24dwYWMImlllDXyVH0Ws1bxNHapbo5GsFdEj/SFJpbKPAiDJjkLEBQ+RKoSeub8e0oxoS
	MKo1RXIPTmYj/8gCN7+F/oByK23iq+XG3p/GXrum1614g0L/CjHFThHm/DapZ2l7Hny2gyPmbBg
	Jy2q+NkEu702TPYvyxQYbL7yFzotWmxenHkpLYgLKoNYCPFvvdsVrwS8WKDGHBMRDmTBf6/0GDH
	685JR1mBUNx5SZuSAKpAgguNuthf/IFtbbrBoIVmsAF8J0k7LqGt06wSMuL+6NLM+HtZnxhVDIO
	4TFYOjTXTK5+X43OlxKEzn1NQfKhuhk3g8px93ymbqmVeY0FOiSyMdpTtz71D0NTqgMtyJlEYD5
	305l9p6epbTIst8xdqzWN/sCYQVGbTVRXEzaDJXzTWuu9jzaA54w8wQ9sE/Pu9olBgRVB17jA/N
	HFXjiRUwUSomLnBAPDg==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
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

