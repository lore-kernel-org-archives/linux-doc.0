Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069978;
	b=fL45SDUt4qjoXXvzxQWJt4TBkTilmgAG3/TtMYfjcSH8KJwb1g0ejzjLAFBPg8SoULo+
	 rlvjAnYkQyqMZS2M7iLUQSKqtC8kZloEKYHqp9y7qFLJbcO56PGvxAggZPFXz+bVN6jds
	 NskHF/3xbFAox20q5BCIPVMdJfgiA1vJn8eHw/mSWjOXS4PJUEMU+3V9OkZ8qvKU1EDTb
	 fqECzucR2Idtidx7Hid9/YIqvQhsm28EnqDrx7tcT4n/JmnYNF+M/sKHdoJ2BcVzx9Ztd
	 g/Yw9e+YMSKMKes2XlstpdXLBwR1tAZ1Gdo2GRwLvZAKJynCNh6nGN/aUp2OmP6i+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
	b=a5KtAFqQx80M33VNh6ffHMjcV7wWyC9wAS/c0NNuR4HEdw7FkRvIolaGMtfKYfocyg5t
	 5GMsQGoF1R5f2OXW4JAT8UWQOwn1Ppr4rpD2ei6qk+cbSjU3TVI2SRvSbkkxcYrm0MrSn
	 GMvOiGNEZk1aizo2uUgxJc8qcPrhxm8ejZL3BDMypqwxkgFAXWO3U8ClZF4LG9hGa0QlN
	 /rUxz+so1O3mFZsyDN+2lkOrNDxC4UbmGVANdax/BKIlUu6qlBKAzHzTixYnDy2oGBlSY
	 eU6MZDROxtdPGYJMFEWY4oSeWgYw044j+zQ9MJ062i/fNwbp5gFN1MD7U5CRGgUxioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7627E606A336
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7627E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578689eec.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069977; x=1797674777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=Vz2Yr8UG4bh8TLplDfBxjmvdcxSOaB/6OFp+Bh6B52J4BMWrjkvxWDuKmLomH/ky3f
         OrD0rccOMq7GRMrqB+7ywdqpmuoDU1DCxYDU3QbNPdMn7TSe0ghJxAj3Q6SSrznZAGWi
         ExSuDA18MINlZU38lhBfo2FnD/GOJZjh64Fgh1rFNWmvkXWpPAPaxDkmogGSsTZRCmNd
         JUNs9O9DZMzS4DBpR3Z7uLUoSxgjpRp7FVL/ILYmuAZggl3lOh/UZT9jgfDJrPVbxFUa
         FPKXv2akDGTCbe+jbqCJ15PUwvIH2y+imPTYXDvCDAhZcDl7j39yhDfSqLmPy2UK133Z
         wfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069977; x=1797674777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=Adlazro1LPz/ZXdaqyreC73f0JTz2hEyzspWTfE+Msi1e/Zo2MbDXhA5B4uiMtvMgO
         Cd0VsedeQzr/+WwcavF1B8aZ1vtJZHUgyl0kuqv2bsZVr3equvtoPz0eIfi4jL0wB0mK
         XOS2JmmUKab7OfY4+XAgUTUMRbQkIjNUucOCTqeRG967flD0l9BnXNaXs06uA9+1ubdY
         vuHRaGIadI8nDAvm+TeIB/9FHZbbqHcRk8LUn2ZUJN/JEIKo4jdqzfSZYD8ysPnGXlEi
         k/Y6n1MHGmTTPTCqXm+4VMEjAgs2ngufTTcZC5stf6QyetNVEj0o/g5kYCsEEnxiH1Of
         lYnw==
X-Forwarded-Encrypted: i=1; AL+hErG5ErPxjklM2Xf2vSIEY7/7ma3Q2M7p7KG9PQKmnKgnlhUMzdebPoxmwWudc13g1is+Xmcc6qNE7rw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g3kKUeH0HHqWLUPjUislirK1IKpqL9V/0vrYN73xZN18bZUkY
	VH73J0zQ8SKmSeIxjxik98PN5eE1j11fn8vCo7osL0MY5EVKl+7UOhOe
X-Gm-Gg: AZFdTZc6FVDE70C3E10IpsgTlsHB1f0G549hk/DuRHJUZHVmGJ5YdTV0JJ55sU3WQEe
	87sHJ96fkQiEoxaR2IxCk5osBEQ8PwoAddeiE/l0lkfzmlwWpWgLPxdyxYoUUjad2wnbQMpVPlx
	hTbLtbO1/1y+QFf5oPPTeCidy231wdP6aARGKhfd3siybskGhbMBpkduhEGlgycAqSypIJSnqtg
	9ndg6IkPDIb5slBJTSv3NJJw6VNz8Qr8Kd2Ff+M7zCG3sR46JnXF2XRhvkaCh6ppM7rp1OMr5ws
	VAQSY0nHXwLzqknwqfdn5aNUoEeU4TC/XVx/gAK7RHymO26nx9nu5qPj6ZvkzojvTL1FdYVn4D6
	bvgXeKLJO5/L3tiIJERu6ZmqGZrXojQB0W70V3CV3gxzv74hQMAoHGhNhfOzlnKVrmhK0QYkDDS
	rtE3wh+vwKhjzPKFbW4ypOrs/HctTOPIIpTShBqJpUinKROjqHri3KVQoe2aQxnuBPZvVbs5/Sp
	H8LfG54ZDV+J6HZmUMVcyDL1WQKExhwUXxZ6larTOI6H3TNgx7KxQbAZCwqNcgjy6e8MBqJypD4
	o0pesxyPGOtQ21KaDJjeeYMPRLoi0CLKET7tLhbNTjU6z2GI/BiiHDD9QUImqxK7/wlkUZTG3FM
	6LBH+X+4XB8vDhH6LaVuIOOR9c/bMT3P9jaVu8kwh+ynV5rhAVEW1DDkL26Y6rrYTz/9dIZ8ipE
	Qn9Cxn4P5cZRMwjOfaOB1w
X-Received: by 2002:a05:701a:cc62:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b621bdc3damr880395c88.36.1797069976574;
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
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
Subject: [PATCH 21/30] ALSA: sc6000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:26 -0800
Message-ID: <20261212100235.42454-22-enelsonmoore@gmail.com>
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

As part of removing gameport support entirely from the kernel, remove
it from the sc6000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sc6000.c                         | 10 +++-------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 9290b8c451fc..a18f496a782f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1998,8 +1998,6 @@ mpu_irq
     MPU-401 IRQ # (5,7,9,10) ,0 - no MPU-401 irq
 dma
     DMA # (1,3,0)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sc6000.c b/sound/isa/sc6000.c
index f75533fe03a4..7075ac2aad41 100644
--- a/sound/isa/sc6000.c
+++ b/sound/isa/sc6000.c
@@ -40,7 +40,6 @@ static long mpu_port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 						/* 0x300, 0x310, 0x320, 0x330 */
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 5, 7, 9, 10, 0 */
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0, 1, 3 */
-static bool joystick[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS-1)] = false };
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for sc-6000 based soundcard.");
@@ -60,8 +59,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpu_irq, "MPU-401 IRQ # for sc-6000 driver.");
 module_param_hw_array(dma, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma, "DMA # for sc-6000 driver.");
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
 
 /*
  * Commands of SC6000's DSP (SBPRO+special).
@@ -365,7 +362,7 @@ static int sc6000_init_mss(struct device *devptr,
 
 static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 				 long xport, long xmpu,
-				 long xmss_port, int joystick)
+				 long xmss_port)
 {
 	cfg[0] = 0;
 	cfg[1] = 0;
@@ -378,8 +375,7 @@ static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 	if (xmss_port == 0xe80)
 		cfg[0] |= 0x10;
 	cfg[0] |= 0x40;		/* always set */
-	if (!joystick)
-		cfg[0] |= 0x02;
+	cfg[0] |= 0x02;		/* disable gameport */
 	cfg[1] |= 0x80;		/* enable WSS system */
 	cfg[1] &= ~0x40;	/* disable IDE */
 	dev_dbg(devptr, "hw cfg %x, %x\n", cfg[0], cfg[1]);
@@ -394,7 +390,7 @@ static void sc6000_prepare_board(struct device *devptr,
 	sc6000->config = sc6000->mss_config |
 			 sc6000_mpu_irq_to_softcfg(mpu_irq[dev]);
 	sc6000_hw_cfg_encode(devptr, sc6000->hw_cfg, port[dev], mpu_port[dev],
-			     mss_port[dev], joystick[dev]);
+			     mss_port[dev]);
 }
 
 static void sc6000_detect_old_dsp(struct device *devptr,
-- 
2.43.0

