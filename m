Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070043;
	b=zm8ey91fKmAO9JqDOLGcdqsEN7ckquIa8mecYghnNlHyMrN4eDJv6oijNLUSsSiKrT4R
	 Z3z/CzZn7mdB/te2ZsONEoaPDxuUzzpilgWlW2JpbSEvPJP2S1/KLvSgcTlPH6hj77JP4
	 PzBECAQsgYAaQMTUQK8gPvhfxMs2nG1AvIMWwtXOVoSARkU4q0uOKCx0TXltXEzUZ73eo
	 UpDv4aeUT2xLIwpB1QeeNCjscOtDwC7EqAkbDv1ro/1eJcOAVbAsb5HfxlDLAnPB3OgC2
	 ueEuhNPKK4CsdJswLdKqGJrOB6m/fQgWZssYybC5egi5uRyvdpaMAgcprXNdzNJ7oFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	b=4CdwCGoDziIU0oOOcGNb8zZ4CSbDTB3JL8FU9mT5n0+Ay/e6LpkZqRTzTEJGhHn5HXPB
	 W9AcmWKcOw+e7TrtZnewZj+x4GKYnBL0aCml/DDvdx5VFIvqjyQcHr7Ts75hz79vRFAEP
	 K1S+2wj+h7wPGPA2LZWGFvrF4L0Sfhmg/Hzc8eMunVrNcMlhYHtDWTFxEjj799srbWax4
	 YolwgXZhg3GUQN4vfT+P8RlLwQTXnnRQVP5NzedBFXD/rP/Gu8KUcEVtbclNgreMiq3H5
	 7q30gxDaXxP2sw4K0JZY1ujEs2NAOZ/BPJIOK/Dssjz7o72qUHyP+xf7JQpyo2IviOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC90D606A33B
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC90D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1267528eec.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=B7cBdYTq/AQjMGgjt+g2L4lhm7Y3Ji+NS0Qg9+hszz3YpnHvsoZNsaPGOG9B4rgrIv
         DDDyMjxBZZsP6eeEKLPpA8RGweT+CkBz9b8RGaqkRT9kcLZT6mPj+DkHb7HiHXqEz7jy
         COtOCIXa/UGjam711aC7rz+t0pog/iiRd7FPSOCLOgWmJ4xexbUzJNccro4b8Dt2qAis
         E21ZPdSmi97dBlL4iJgU9v45ZcOkPRIMznJ3q1EFB6MVA96cQoT5TGCLdHpf1zF9AImb
         qCZdOWNjuRpCsUb/YvcIn73J+cvbjAxKz3ZUyGr5ChonoNE+DSWu+G1aHqSwgHEnvEdb
         vyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=Ta1ovYuRVKa3Fu7rPkH9hTy17utBhJ9dESxsddwQ9UK5UsOiCiVaO/ns1dFg6/cN8X
         AU7fi0NYUW9Efq8v0qW/CXIC/jUb68kIy2oGS2jrW/IYoTA9gaLhkd5XxFgUqnnImnHr
         LlIpVL18wODq5z8h2ZmE44u9bZd4UWcYc8c1c6cD/Mfy42WDH3lJl7+r8CUzdm+1ZDIB
         XLRBWhBrkf+A4vOE8JS0tPlkeskc0NoQ8XXVn9rqy1b1yqzQ7pL6oK7D6Nhhlq6HVdnO
         WY4xD1OLWwHaK2vQhf+BvzypihFd1qH9+QikRVJrc970FeqS2Q8u5ebnMDExB8P5t5UM
         QeCA==
X-Forwarded-Encrypted: i=1; AL+hErEojToKC2BspAf1eg2d9sC79QbAAN/hkXOwPIsb4KhIMIt598sAfGW7ZH1hdPh/4qdNEVyo+Gtd7TE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bVKKuqArtSgAlSFooILU4dM3F7LYtwCs901CGGvXhzHqe5axG
	8z8MN6BLKp7xN1Olbk2l+qAv/LOx7372HQ/H7ygDh20zNF/hmqzRZU4D
X-Gm-Gg: AZFdTZcB8zNqK8B3hdqWNbHIo79HZU69gjstHgZgYxgU4xMnZ5bw0nIa2q7Cv/MuV0Z
	aphbVY2G03KzVqz3yto0niHgLb4zkiS9wyFqopb7JqEjCn1LUG+YgOo9ZwNFD30Yr1p9z4CW4u2
	Y82gTIqoXVvZEQVeYffBYDp/pR6XRSoprCHRd+lci9YUSHlm68kN/XmJ7iS/MoEEwCnNJwpgeLn
	wlS4I8/PysZhDYLIr2Pz7c5QEOj4NgQW+VhU8Ma+PQs0GFWC2+AXZR337UbvMzEVqQK4R+O4RcE
	r1Cpu7Rtewx4jCzZ6vQ0PiVTzi/FwFpmkqsamy2VVxVL1XWHycRVUM7yaTUc/xnq/R0rJuj85sO
	L9YxLeaEnw6ojkc3k5HVxGB8uY1WBXfsqH5TiYwJzY6vszF98UAZ4BnPSoqNA+cBI2sYcQ4C4VI
	+/6Sv9wWEwiuJnWX9TXBHm+sNHPRZchkj3g42/eSathR6L0tj59WcRQNHtdB/DBjfTcm1WXyYKq
	70UZOmKqdl4VovpOKYRNwu6NDp9660nXCpmhE0U8FT/R4shI813AdZKT2GZLoBBpaB2SeQ6gM5i
	NxRH5EjKTzRIMMM6SC4DrS04i2UnUi+Ab2jDSILiBMiXCnDW2LcKKdCx6uZRfMs0YUXp1IfJHJi
	bpony6Di6sOLO84DApx6UFRHoAZsN4OxOWwBP6K3/MtEkdGWXrwnR7fD4nrtWdfKGjd4makFKEQ
	FIM7uA7VBvq37VNuUPJrE=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0

