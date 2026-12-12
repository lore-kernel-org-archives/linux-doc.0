Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069997;
	b=fz8l7hqMDGGsJWyIbibIkqO9nN/0ipgjxc9P1BBxthjPH0kgvD+k6Owo+W3paClJGPdi
	 GrxI9A7oowiq3QZykpjHnOXlBpl0Lk871BBGQRSymVDJdVXoOFvO/3M5Ia1pUGYoQTbiX
	 VN3LGlHHuxK12NrpwDXPDsfaR6BmiuVe0jwc1gMWCFw+1pNkReK7g9DHssCsid2m5M90U
	 KtsJdz9KsRw3W/nYLdfGFlhR71IchRiF7j/IuOGN3A64ekHkFvLiajK8C0h0CG4X9aWX7
	 1neXhKMcNGoRH1WB330SxM307te0ML7gQgOo7/4ZtgqmVkEVFnKESsRF0aO42GjXC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
	b=l9EnrPEU2u2FZQWUepRMxljkHa9dK2/ernzI0PxvBU029LfuToz9bkmGfNaEybvxFqJc
	 qegd72AvfM/buJcv/Ldy1nenVvSI+82W3cdCZsgZwBq2JDNF970yGOpnvQl5yzklPkM6u
	 SNGtL/E/24FD0Dslm7xT0Qj9IKNSuHr1rdK35dP8pNANmyEZjqkf2TPfq656lHAEIylAu
	 QKNGRXfraS7tpDP4gVxtrs0fyk06gKAPYxQH+c9qJ//SQU1Jpc9hmGKr9UxxPIVsOZ+iN
	 QsKvHOjD08/QfTmuvKyO6WWlZ06dTOofNbd3UT6gXCesmaBs0SYqB0+aQ3HIoe1gdyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969AE606A32C
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso133736eec.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069996; x=1797674796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=KFWAl0J84QCjbm4m7HHUIhUq1qHESDgGyCz+wYB/Pqt3KH7sOoeuXhXy6oOA0dc02k
         zzppvNbjuU66HkZQmcQMaqalKRCmUoPSc1GEC7wBniiY4QOdXHa9JjZ5k4s7Ll3xcLzB
         jesGr36bfIZW4QXyA8ivlIoJb9JmkJR3turpb0LiSMrjLt+c40D7FIaOF44V4jyHgH5x
         2Bw32o/dyNiNQZI5eIP+7xqDJBIXEfrfSzE2/y1cy1GYnQ0Leg6mMXaksyMiP9a9S0kM
         tOWVRW7g7MYbEdQN+Z8OCggfiRwKnlh/HSvNwMAqvtyK5Y2FapjGj94iFqb3qDQY5388
         MaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069996; x=1797674796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=W1yCL747GMhOwGv0jVeRP45+5ks1aDGOyvnh194eujQfggxpImVGlNMSplc7WGX5nd
         5QuNm9CokN2GLn9/Z6KGlZczxorF0LPeTy8TBd4Qaw0qWxvmFS5cwrT+2kPy81kez96q
         1OJgS8pLU3J3An7ar/ZgKCxJgFyxdRoHXhRsh7QNVlspN7y0mS5BZtU4ppTEMISxHy3s
         LEpFtDRDU7z+AxaENS+HW5A4lKXs1Df0LRLL9QMg7ZjG7W8f0n7mHV/jux3fCK0p7mcc
         +aVFmcQfO079zsvH2RrxNhH8djWmDEsdVtlp5k3ak5VVFKXt8RFnHV11EwrLHvXKbzaW
         Sakw==
X-Forwarded-Encrypted: i=1; AL+hErFcmKMPlzKkSP0iXr7raU9SfS3+I4/vVS72/kIq/g/orYHAGtwqh+uovGPJ9kLWgORC7TK7QPdfwa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfRGwxwQjklDVDdVDB6CQaH69ojBVjMHwenDRmZO7/Qw+x7zoh
	QFmN3yTtkAZC4V3ON9okcq1rWsFh2WaafE895Ba+Q4g91VpvSQJ3piP4
X-Gm-Gg: AZFdTZdBUB0JI6u1bd0Mv4etcZ779M5iX1/pPTgh2S/ixlI2bMfp4EbcSWU9QKynHuW
	EZpCk2SIi16XqlKc20fyrJ2XK1y6crHkBO5if2ND3tpRkRJXDTUm6LBUEMhw4oiAqbKPaWzzZzA
	fbWg6cXza5l2v1XV1/9ay+tieKHdyaUlmNGOrvSjFfyK0XaOwavvx3GajH1XuDrHcmSqUpAfPt2
	eq+KfVEqa66dS/1n1zeL/BsNqFFTqdV/atd6/KybBN1ox7GP4Wc+Kvd7nE65C3CanjqkBWYttiW
	qQ207kHeVWAYmo38ai6xmBaTphdxYSKzPdZnN9Mfa2c1Cm9PLDcfN1QxCS6UK61VrfS7xriyOed
	wKf3B2aOY4b0bPzJEElqXuVRQTM0wxui2612sUsaybagHMoISWRuW7c/eazYk8E1aaNq5V+HjCl
	3etNs9RnZJI9nE8V/07t50NuSJdxgtgvPjrxBuOGQ0aNI7hKDfjhkll9WyDUWnDfEg90tvjaugH
	mLa/H2E8z8/q6pPpH/AC081q2xftKJkvjP1Wq8epNVHEYhiWFXOJDT7ybqxqqbRsbcFYmhbTm4n
	m8qDt/k4mEBdpPC3fdZOzm8cW69qRqf5P9nAXX5iKE0I6EiJ+6N7FFJdlNNlzExgzFob1D/X9eH
	YBTggF3iyRiEw5FUNrXTfSo36UyG4i7R2OOJvfL5ujiYwssYZpBCOTVe5Z0d2ffRl6wWLfQt5cK
	2h+9wp4V0V7QQiukX24Ns=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1525547eec.16.1797069995806;
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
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
Subject: [PATCH 23/30] ALSA: sscape: remove gameport support
Date: Sat, 12 Dec 2026 02:02:28 -0800
Message-ID: <20261212100235.42454-24-enelsonmoore@gmail.com>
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
it from the sscape sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sscape.c                         | 10 +---------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index a18f496a782f..920443d1cf2b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2020,8 +2020,6 @@ dma
     DMA # (PnP setup)
 dma2
     2nd DMA # (PnP setup, -1 to disable)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sscape.c b/sound/isa/sscape.c
index 9b615b588cdf..500e1eecf9fb 100644
--- a/sound/isa/sscape.c
+++ b/sound/isa/sscape.c
@@ -41,7 +41,6 @@ static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static bool joystick[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index number for SoundScape soundcard");
@@ -67,9 +66,6 @@ MODULE_PARM_DESC(dma, "DMA # for SoundScape driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for SoundScape driver.");
 
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
-
 #ifdef CONFIG_PNP
 static int isa_registered __ro_after_init;
 static int pnp_registered __ro_after_init;
@@ -143,7 +139,6 @@ struct soundscape {
 	struct snd_wss *chip;
 
 	unsigned char midi_vol;
-	bool joystick;
 	bool midi_enabled;
 	struct device *dev;
 };
@@ -168,7 +163,6 @@ static void sscape_store_settings(struct soundscape *sscape, int dev)
 	sscape->mpu_irq = mpu_irq[dev];
 	sscape->dma1 = dma[dev];
 	sscape->dma2 = dma2[dev];
-	sscape->joystick = joystick[dev];
 }
 
 /*
@@ -706,7 +700,7 @@ static unsigned get_irq_config(int sscape_type, int irq)
 
 /*
  * Program the SoundScape's board-specific routing and enable the
- * codec path using the resolved IRQ, DMA and joystick settings.
+ * codec path using the resolved IRQ and DMA settings.
  */
 static int sscape_configure_board(struct soundscape *sscape)
 {
@@ -740,8 +734,6 @@ static int sscape_configure_board(struct soundscape *sscape)
 
 		mpu_irq_cfg |= mpu_irq_cfg << 2;
 		val = sscape_read_unsafe(sscape->io_base, GA_HMCTL_REG) & 0xf7;
-		if (sscape->joystick)
-			val |= 0x08;
 		sscape_write_unsafe(sscape->io_base, GA_HMCTL_REG, val | 0xd0);
 		sscape_write_unsafe(sscape->io_base, GA_INTCFG_REG,
 				    0xf0 | mpu_irq_cfg);
-- 
2.43.0

