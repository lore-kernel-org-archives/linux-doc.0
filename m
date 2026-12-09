Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794372;
	b=rG6MDk+1Dug5SmvqM7XCJhY8dkTXwVnca/vTTcqMX3HORXgdHBaC24mxfRNXEg0YBdFt
	 0IaZsiqAye3eT9oRHuuZ3tToeyP/QeEBaeZzELnVSIx/WO6+kVpRQIi1dmmIWOQNjZuV8
	 XZkL2d8tyfaoN21+pkMIxQZbHDB97zunNg4h/tjgW+kbVSFurrZszfkXfqNrPvbPxUR+D
	 hJn+Gg1H71Tb+WCZtRNi0zsD7o4V8DxbXzPQCUXVzCOr91rcFV427FLTiZ2cBsBzQ51Rs
	 H6m0Dv8AdxnUpZlGnpXaM9wqehmxUYqVoknNorfEGGYnpfcAUoG9kZRF6V5D0dS9NYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
	b=414MRrhA6AxTHcsK5YoqIF3lDoIeCZRRD8Ywnu/FYlkLm6PZ9RgCv5ZbYmIvVmYMsr6m
	 CcjaAQxKtjDrrLI13vb1fcXPHeQncl70Vss0PY6Xwf5GBf8NCywJfQ37YptdbggYjxK2w
	 K1z0Nx6Ghy2p+Hw1/+OSBSfD/dNCXuJabFrVtQEMa85jrfiBRmIBIUVRNAl68EBI7/gHd
	 PDoHo0vBu1OljjB+XZDcd/Tj2sHg6NbJg3oK4tPHiWtpGbn7SDNH1xG042rAa0q0hkj+g
	 D054ehEwing8fy4OWYWgAXA5/dIcr/xs3lFZKyOXD3S1gUf9gevAz3iy7nDdcgosvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTA0VqFU;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F3606A320
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 05:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTA0VqFU
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b56ef9fef7so61542c88.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 21:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794371; x=1797399171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
        b=eTA0VqFU4ktzMNwbzNtUQ/0ItGip4yhy4KkG4fz9QI/gKPIOAuT5lld/Bn7LII+Fqw
         JuL5VseuDV+gPrrBqIkz76AaT4sOcrOQFdonm1nPx1fG0tnrWFq3lV3HayHi5z9MU6/G
         KByjqULSEt3IbaDLRJBmZc2nlJarukFJWYjlzB1lk43pZeiBre5bSziKbSoeHMY0IDGX
         BJsKD3OvPIjXI1znDblHdTtcJbKa4JRKVWRzrR7FgpuP6aBnX+dhS+6NnAVj/bCT6zo3
         dSGis/kM0TS4C8S1pPa7x1K/AepQQnMXFUjwpTZiKZ5OLqEOi9PZRZ6rr8GbAd2P8+yH
         7kuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794371; x=1797399171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
        b=k1TRUZ4asyDSJ54mzYeUBfpeqjQSB25ycpgXmMF61eAJZCyYKIqMe+LUqgRFFU3Mka
         MOTH08/gZ5zAMoo6CCTmk0TPeiV/6ZHGDut8jz5/50NGRtUc9BN1HIJETsRznwEmBqnU
         DwXXnwkUKDlmPUeJO+l/gmAN0TAy8ul0jlMy3wZRosuEYEEr/qvrQqqbMDxNoyScLX6G
         Pygv9rz0z6/Fo22BlLOjOB0zj+86XCYXvUz54T7yB5Tpq17DIVtgkD0c31RWxqbFuMy4
         v2zKoIy5RR2gXth01/M6VNbmjIHxqPGJ6kSlz3zfNk7DRyHjBj82eyxyYOHooKDMDqX6
         /4+Q==
X-Forwarded-Encrypted: i=1; AL+hErHoXkOLkdY+AM9BTQOHaVFJg5C1BlTqH2sMmSMUMu+V0/Mtv16pm8St/PnxKRPEnYHvNiKG3KbvJgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0E9bDqN6eFV1G5+YaJQ1AzixPLRuoIzpgsUnhwEzR02BUr6DG
	akwKQQwGRJDwUKS1TIi7bCh9/SgnMHnJh+7Ppw06csJTYXOrYVXSuNu4
X-Gm-Gg: AZFdTZc4BlESTiQLCt4bQMgDN4331YsS+640PtlV13Nu6pJTHxHyQTjreu368JMT7iZ
	5Omy32KTqX1kf85HMDgt+3hStjXbc/tP6c6gOvkUa514pcoYhJtYws3bQkM9El/GFwrEQPgiXHl
	as0fUAJUUjKpnq6gShs3QUggOR0t/MOR9XFXfddkDcRPHHuEJUPSM2kMVI3tMqarITJyky2G/Il
	bkBQ0SCNqBsbz8s1NXDRAnEbI/tGK9L7AHWhQSJDRzBFyNLlpL8rzOj+5snl6U7e8S1Ih71rtp1
	C7p1Yf+qEhcDzOTJtbjbaXao/QSEp4YFTNOubX2zPV+GkVKFw8oNLTqLDjnv081JWRuFWHPM9j3
	ar+EdTQMQgevsYjHvdar6aQEtouxC2EksiQuvN/W+1QjGR+eNviucyEfEi/gfzNZ/3L3IqoGaZd
	RMNlBkXIgcSfMClxL20kRXSQnP1sAITLmW73Gh5ZGsg4Pz9T34SjZivThxATqcL3tCUNSg8hqSM
	rqCHRxZS95iC43bmrxdccu/q4Te9DHsgFjhbyhpb6kCUKJk9OD3edEvQTto7J5T/Kun+2uknlLx
	WIHJWUNc/miyUmKDdxBSjugRDXjUO297f8nsTxWazTqXH4dbErnqEcUg5VV6/WNubWmABrmEBoW
	u/jmX3RFsgY62oN8eK+gzTUtGiQv0b5iYMKEm/pFcvdUz5Dr6cXo3nnseK3kMMeJNEPqb154y3k
	OoMoiuYGMXTKrQnzrjWpI=
X-Received: by 2002:a05:701a:ca08:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5fe89b341mr1336595c88.20.1796794371109;
        Tue, 08 Dec 2026 21:32:51 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm5539266c88.10.2026.12.08.21.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:32:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Evgenii Burenchev <evg28bur@yandex.ru>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>
Subject: [PATCH] ALSA: remove dummy module parameters for compatibility with ancient drivers
Date: Tue,  8 Dec 2026 21:32:05 -0800
Message-ID: <20261209053230.41867-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Several ALSA drivers have module parameters "enable" and/or "joystick"
which have no effect. They appear to be intended for backward
compatibility with other ancient sound drivers that provide these
parameters. Such a use case has not been relevant for decades, and
having the parameters present but nonfunctional is confusing. Remove
them. (They were commented out in opti92x-ad1848; remove them there
anyway.)

Also adjust a related section in
Documentation/sound/alsa-configuration.rst and fix its grammar.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 6 +++---
 sound/isa/opti9xx/opti92x-ad1848.c         | 3 ---
 sound/pci/ali5451/ali5451.c                | 5 -----
 sound/pci/atiixp.c                         | 8 --------
 sound/pci/atiixp_modem.c                   | 8 --------
 sound/pci/intel8x0.c                       | 6 ------
 sound/pci/intel8x0m.c                      | 4 ----
 sound/pci/nm256/nm256.c                    | 6 ------
 sound/pci/via82xx.c                        | 5 -----
 sound/pci/via82xx_modem.c                  | 5 -----
 10 files changed, 3 insertions(+), 53 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 689eccf6a592..6a0af5423e40 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -109,10 +109,10 @@ It takes the following options which have global effects.
 prealloc_buffer_size_kbytes
     Specify prealloc buffer size in kbytes (default: 512).
 
-Common parameters for top sound card modules
---------------------------------------------
+Common parameters for top-level sound card modules
+--------------------------------------------------
 
-Each of top level sound card module takes the following options.
+Some of the top-level sound card modules take the following options.
 
 index
     index (slot #) of sound card;
diff --git a/sound/isa/opti9xx/opti92x-ad1848.c b/sound/isa/opti9xx/opti92x-ad1848.c
index 8a6db40ff893..ef0cf4b95303 100644
--- a/sound/isa/opti9xx/opti92x-ad1848.c
+++ b/sound/isa/opti9xx/opti92x-ad1848.c
@@ -46,7 +46,6 @@ MODULE_DESCRIPTION("OPTi92X - AD1848");
 
 static int index = SNDRV_DEFAULT_IDX1;	/* Index 0-MAX */
 static char *id = SNDRV_DEFAULT_STR1;		/* ID for this card */
-//static bool enable = SNDRV_DEFAULT_ENABLE1;	/* Enable this card */
 #ifdef CONFIG_PNP
 static bool isapnp = true;			/* Enable ISA PnP detection */
 #endif
@@ -64,8 +63,6 @@ module_param(index, int, 0444);
 MODULE_PARM_DESC(index, "Index value for opti9xx based soundcard.");
 module_param(id, charp, 0444);
 MODULE_PARM_DESC(id, "ID string for opti9xx based soundcard.");
-//module_param(enable, bool, 0444);
-//MODULE_PARM_DESC(enable, "Enable opti9xx soundcard.");
 #ifdef CONFIG_PNP
 module_param(isapnp, bool, 0444);
 MODULE_PARM_DESC(isapnp, "Enable ISA PnP detection for specified soundcard.");
diff --git a/sound/pci/ali5451/ali5451.c b/sound/pci/ali5451/ali5451.c
index 8295eee9b977..5f45244e659e 100644
--- a/sound/pci/ali5451/ali5451.c
+++ b/sound/pci/ali5451/ali5451.c
@@ -44,11 +44,6 @@ MODULE_PARM_DESC(pcm_channels, "PCM Channels");
 module_param(spdif, bool, 0444);
 MODULE_PARM_DESC(spdif, "Support SPDIF I/O");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /*
  *  Constants definition
  */
diff --git a/sound/pci/atiixp.c b/sound/pci/atiixp.c
index e1d36cd7945b..79a0da374a22 100644
--- a/sound/pci/atiixp.c
+++ b/sound/pci/atiixp.c
@@ -44,14 +44,6 @@ MODULE_PARM_DESC(ac97_codec, "Specify codec instead of probing.");
 module_param(spdif_aclink, bool, 0444);
 MODULE_PARM_DESC(spdif_aclink, "S/PDIF over AC-link.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-/*
- */
-
 #define ATI_REG_ISR			0x00	/* interrupt source */
 #define  ATI_REG_ISR_IN_XRUN		(1U<<0)
 #define  ATI_REG_ISR_IN_STATUS		(1U<<1)
diff --git a/sound/pci/atiixp_modem.c b/sound/pci/atiixp_modem.c
index 4984a345b4b2..eefaea6d0d5d 100644
--- a/sound/pci/atiixp_modem.c
+++ b/sound/pci/atiixp_modem.c
@@ -35,14 +35,6 @@ MODULE_PARM_DESC(id, "ID string for ATI IXP controller.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-/*
- */
-
 #define ATI_REG_ISR			0x00	/* interrupt source */
 #define  ATI_REG_ISR_MODEM_IN_XRUN	(1U<<0)
 #define  ATI_REG_ISR_MODEM_IN_STATUS	(1U<<1)
diff --git a/sound/pci/intel8x0.c b/sound/pci/intel8x0.c
index 339024182a26..d82f003ee9fb 100644
--- a/sound/pci/intel8x0.c
+++ b/sound/pci/intel8x0.c
@@ -57,12 +57,6 @@ MODULE_PARM_DESC(spdif_aclink, "S/PDIF over AC-link.");
 module_param(inside_vm, bint, 0444);
 MODULE_PARM_DESC(inside_vm, "KVM/Parallels optimization.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-static int joystick;
-module_param(joystick, int, 0444);
-
 /*
  *  Direct registers
  */
diff --git a/sound/pci/intel8x0m.c b/sound/pci/intel8x0m.c
index 38a15ebf94b2..0a4b21ac4b86 100644
--- a/sound/pci/intel8x0m.c
+++ b/sound/pci/intel8x0m.c
@@ -37,10 +37,6 @@ MODULE_PARM_DESC(id, "ID string for Intel i8x0 modemcard.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (0 = auto-detect).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
 /*
  *  Direct registers
  */
diff --git a/sound/pci/nm256/nm256.c b/sound/pci/nm256/nm256.c
index a7da55d9c025..9addd5f483c6 100644
--- a/sound/pci/nm256/nm256.c
+++ b/sound/pci/nm256/nm256.c
@@ -69,12 +69,6 @@ MODULE_PARM_DESC(reset_workaround, "Enable AC97 RESET workaround for some laptop
 module_param(reset_workaround_2, bool, 0444);
 MODULE_PARM_DESC(reset_workaround_2, "Enable extended AC97 RESET workaround for some other laptops.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-
 /*
  * hw definitions
  */
diff --git a/sound/pci/via82xx.c b/sound/pci/via82xx.c
index c13fc554c0c8..1d711b059924 100644
--- a/sound/pci/via82xx.c
+++ b/sound/pci/via82xx.c
@@ -94,11 +94,6 @@ MODULE_PARM_DESC(dxs_init_volume, "initial DXS volume (0-31)");
 module_param(nodelay, int, 0444);
 MODULE_PARM_DESC(nodelay, "Disable 500ms init delay");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /* revision numbers for via686 */
 #define VIA_REV_686_A		0x10
 #define VIA_REV_686_B		0x11
diff --git a/sound/pci/via82xx_modem.c b/sound/pci/via82xx_modem.c
index 7934bc5d6463..44013e4b472b 100644
--- a/sound/pci/via82xx_modem.c
+++ b/sound/pci/via82xx_modem.c
@@ -50,11 +50,6 @@ MODULE_PARM_DESC(id, "ID string for VIA 82xx bridge.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /*
  *  Direct registers
  */
-- 
2.43.0

