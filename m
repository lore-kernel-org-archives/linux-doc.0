Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069810;
	b=4HvLdp7TpIhQNRCLZR2Pxy2EmEw/QDS3HZxwleMXkHS4yQSdDOKGBYBQmHpOF30vqGna
	 pohAcg4LbdGMU8uiK9+6/T52fNjrkNwceZE12guvgZd5p3oUDgcsyglNOY77W555nLqHl
	 cs6z7OyqXNxmJClG43giAl2F+J5CI+B/JRVIUKgDnq9wLc0Wc+sKTaGkzg9uWzUwhMskV
	 zdgafT8+NN7rtu/aEykOiT6TIyvdgHR9NUHXioDsxxtKqzXIcI/xs+x1PqU3QsaRqO3t1
	 wGE1mNDx4KeEwDUYxf0R/RzjIP1Q2fav5DMhfER0eBGkNhJXnKhTWmh+R+QoBi1mUaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
	b=GgakzuwlQj7Rf/THWDhONmGecjhcgpKMnyy3tk1ZIgMyVx9Ix4zgwROsj0SH/5mzdYJq
	 HfWItYg5797qV5g/xwDD4NjCp69cuYUSg/9JtnigI9s7f4QcLlpRwhlaIhvCPS4snkFNm
	 PurV/M2+2huK2fmzsVUEHwvFXtdWC995A9qqLKiNNRMjTWB38y9acNPDDwNTDhzf+s9YP
	 /gXcYA4TAXTln3CMGl9tFISvNzyDwWCp6JN/wU4QMVOAUBNaeWGA+MLitV6EnUi4rk199
	 XY/qnA/TE9ykYBE6apN4O+mISqo7pRHIQDfS8micBH/m7LtKIhpOT2MCU+K1vWL+dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWb4lRci;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152D2606A327
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWb4lRci
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so457473eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069809; x=1797674609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=fWb4lRciDlUVswyflqny2eBEY0eHZem3rzRGw02hOunckwQj4LGN7pvEjZfnOjfdcE
         1vAq7Yb0dwnYULzwhmcS79nd/xbHk6jr7/2+hjTVer38VfS+XABArDQ+9aOsDnQqPmCf
         ozLJZ+fu+zrLviOVacGmwLC/acMdu8hy66abOCloql8amjjkoqJ1gzkF30kdZ5bNSLwj
         htnzXct1s/WBNGsvYVEXfBRTiVZo9Njymc1OB7UImJqBt8LhO7zVMhszAUaZ5QZK75MM
         NXrcG1OLR0ghhB6oy5SeUpJmuzJC8uAFyWESdFfEMuodpbviDR/rl0QD1+NAMSX5gJH/
         XG2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069809; x=1797674609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=yf4hLwli6KIRZ5ekGtuC5xZn25UVcnxKCMtGC2/YD8g6IADBybb3P4vakDK9VaCFXh
         F1I6LcytCqjrEGT6hxKsXnVmy0kAXJPfstaWFfQ2DsSQLZxtj6mPbVOvG0ZStAOKZNK3
         ZjTXLoI58H2dmII3oEwnLt2Vbhj7LuwfFnrPo/BOLNudfZnyRb+yBnjEislBGSbQdls8
         sD3Puyd2Y+aPm4VpyTlsGWWZniAYnf7nxt7Pk7oUFhgJRUYnpYBW1gZm+duyeDfKkMQP
         BpBqnAecR5rmCAeBE5ldKNwNiw4YMCcpg6m3qnZ85gupR3iHM5XRE2FK0LRSLpQ0dlbC
         gmpg==
X-Forwarded-Encrypted: i=1; AL+hErEjmo17fJduzASMC1X8mvowrMUs4WpKNJK+TC9NonYZCD3/BpyevivoWUGupnD43S53BO+Zre6nHlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tOeJphyWkjEtJt+GNKRiuKUa1QQhhx6SSf0Jh5YaQ6jPZ/v6D
	hBC4o237qYi8+RKXfV/vj8Vt+yKz9PNN7AmQyVVNjgVwW9dlE+JiUFR4
X-Gm-Gg: AZFdTZf2vT9ZQt8Eyt1QXDb4xHe2TXUeWj1LiyBMxVGk4k0emhCuM54+aqmOy7M2VcT
	L+wq3Ct1zU4gOrjjz1FKbjtmh6x6ChTcoKQGWBq4l3DSNL2y9ybn0hNWadf6s5xlJHULxtu1VJJ
	3WvAT+TfZaMzio+5WMU+00UnSfF/T6XgBnRqUolAhkG/Iai7I1ZA++ZZh+xIFOdS/zGpxdHBxIM
	ARShazNDE4/M7bTplbqOy/xmxhzNUS0pbqt5l/OgH1b8c4UlmXnbKH0oc7e7LjkEYYOQl5sWc1y
	k1WTCSVVmdcHxMo5B35b4uTNlZocphHhledfcZYOLd6omTCo+a1eQOq+qZzQ4UTYa3ub8sJa0zV
	hMvMdHZNlsMw2T4tmf8uYaHL4uDJB3JLaiL/S1eK3ILhMZIHV8n5oOD+9RLVl/fRhobxDQK62jz
	07F8ntWLF4xqgfX53/ytCKHy1ak2gC7Dzi+QHhLAoeP3WJ6FSEGD0kZGh5btGiApPrVJjhRD8jY
	99DlgCNi9JGbbbK8ma34TSq2I7wj8eLpJ+7r0In4o5o90AMVVH2pppbN1O9qhIqH6nHCj+fpyNq
	UBs78QK4OfWdfgam70Fw32pY+GdbJBH7R9RFcyw9qVJcjC/DAlQZgeX+jPkyK+emWb9NqobSoJi
	iOASqmQbRGJZSWNYz/cLe6vHbsF4ZUaphA5nGjpTtbXNK4Bu+O/nxbNe4Rd5k1KfrUmWTS4CCXT
	8H6QbCKToIaCd4sl/0woU=
X-Received: by 2002:a05:701b:2213:b0:1b6:2200:ad4a with SMTP id a92af1059eb24-1b62200b5f9mr834283c88.33.1797069809101;
        Sat, 12 Dec 2026 02:03:29 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:28 -0800 (PST)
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
Subject: [PATCH 04/30] ALSA: au88x0: remove gameport support
Date: Sat, 12 Dec 2026 02:02:09 -0800
Message-ID: <20261212100235.42454-5-enelsonmoore@gmail.com>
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
it from the au88x0 sound drivers.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   2 +-
 sound/pci/au88x0/au8810.c                  |   1 -
 sound/pci/au88x0/au8820.c                  |   1 -
 sound/pci/au88x0/au8830.c                  |   1 -
 sound/pci/au88x0/au88x0.c                  |   3 -
 sound/pci/au88x0/au88x0.h                  |   5 -
 sound/pci/au88x0/au88x0_game.c             | 121 ---------------------
 7 files changed, 1 insertion(+), 133 deletions(-)
 delete mode 100644 sound/pci/au88x0/au88x0_game.c

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index bcc93e77c696..0e00458cff38 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -325,7 +325,7 @@ pcifix
     255 = Autodetect what is required (default)
 
 This module supports all ADB PCM channels, ac97 mixer, SPDIF, hardware
-EQ, mpu401, gameport. A3D and wavetable support are still in development.
+EQ, and mpu401. A3D and wavetable support are still in development.
 Development and reverse engineering work is being coordinated at
 https://savannah.nongnu.org/projects/openvortex/
 SPDIF output has a copy of the AC97 codec output, unless you use the
diff --git a/sound/pci/au88x0/au8810.c b/sound/pci/au88x0/au8810.c
index f712e32d3370..61f3f74e3414 100644
--- a/sound/pci/au88x0/au8810.c
+++ b/sound/pci/au88x0/au8810.c
@@ -10,7 +10,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au8820.c b/sound/pci/au88x0/au8820.c
index aa841b615182..603cf4bbf518 100644
--- a/sound/pci/au88x0/au8820.c
+++ b/sound/pci/au88x0/au8820.c
@@ -10,6 +10,5 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_core.c"
 #include "au88x0_pcm.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_mixer.c"
 #include "au88x0.c"
diff --git a/sound/pci/au88x0/au8830.c b/sound/pci/au88x0/au8830.c
index aeb8d458c629..f7ea83bb3b1b 100644
--- a/sound/pci/au88x0/au8830.c
+++ b/sound/pci/au88x0/au8830.c
@@ -11,7 +11,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au88x0.c b/sound/pci/au88x0/au88x0.c
index 87a24f0c86e7..3321ea7ae43f 100644
--- a/sound/pci/au88x0/au88x0.c
+++ b/sound/pci/au88x0/au88x0.c
@@ -127,7 +127,6 @@ static void snd_vortex_free(struct snd_card *card)
 {
 	vortex_t *vortex = card->private_data;
 
-	vortex_gameport_unregister(vortex);
 	vortex_core_shutdown(vortex);
 }
 
@@ -259,8 +258,6 @@ snd_vortex_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	if (err < 0)
 		return err;
 
-	vortex_gameport_register(chip);
-
 #if 0
 	if (snd_seq_device_new(card, 1, SNDRV_SEQ_DEV_ID_VORTEX_SYNTH,
 			       sizeof(snd_vortex_synth_arg_t), &wave) < 0
diff --git a/sound/pci/au88x0/au88x0.h b/sound/pci/au88x0/au88x0.h
index f97a0303da3e..8ff72540b1de 100644
--- a/sound/pci/au88x0/au88x0.h
+++ b/sound/pci/au88x0/au88x0.h
@@ -166,9 +166,6 @@ struct snd_vortex {
 
 	int isquad;		/* cache of extended ID codec flag. */
 
-	/* Gameport stuff. */
-	struct gameport *gameport;
-
 	/* PCI hardware resources */
 	unsigned long io;
 	void __iomem *mmio;
@@ -268,8 +265,6 @@ static void vortex_Vort3D_InitializeSource(a3dsrc_t *a, int en, vortex_t *v);
 #endif
 
 /* Driver stuff. */
-static int vortex_gameport_register(vortex_t * card);
-static void vortex_gameport_unregister(vortex_t * card);
 #ifndef CHIP_AU8820
 static int vortex_eq_init(vortex_t * vortex);
 static int vortex_eq_free(vortex_t * vortex);
diff --git a/sound/pci/au88x0/au88x0_game.c b/sound/pci/au88x0/au88x0_game.c
deleted file mode 100644
index 51c154e34026..000000000000
--- a/sound/pci/au88x0/au88x0_game.c
+++ /dev/null
@@ -1,121 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Manuel Jander.
- *
- *  Based on the work of:
- *  Vojtech Pavlik
- *  Raymond Ingles
- *
- * Should you need to contact me, the author, you can do so either by
- * e-mail - mail your message to <vojtech@suse.cz>, or by paper mail:
- * Vojtech Pavlik, Ucitelska 1576, Prague 8, 182 00 Czech Republic
- *
- * Based 90% on Vojtech Pavlik pcigame driver.
- * Merged and modified by Manuel Jander, for the OpenVortex
- * driver. (email: mjander@embedded.cl).
- */
-
-#include <linux/time.h>
-#include <linux/delay.h>
-#include <linux/init.h>
-#include <sound/core.h>
-#include "au88x0.h"
-#include <linux/gameport.h>
-#include <linux/export.h>
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-#define VORTEX_GAME_DWAIT	20	/* 20 ms */
-
-static unsigned char vortex_game_read(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	return hwread(vortex->mmio, VORTEX_GAME_LEGACY);
-}
-
-static void vortex_game_trigger(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	hwwrite(vortex->mmio, VORTEX_GAME_LEGACY, 0xff);
-}
-
-static int
-vortex_game_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	int i;
-
-	*buttons = (~hwread(vortex->mmio, VORTEX_GAME_LEGACY) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] =
-		    hwread(vortex->mmio, VORTEX_GAME_AXIS + (i * AXIS_SIZE));
-		if (axes[i] == AXIS_RANGE)
-			axes[i] = -1;
-	}
-	return 0;
-}
-
-static int vortex_game_open(struct gameport *gameport, int mode)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) | CTRL2_GAME_ADCMODE);
-		msleep(VORTEX_GAME_DWAIT);
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) & ~CTRL2_GAME_ADCMODE);
-		return 0;
-	default:
-		return -1;
-	}
-
-	return 0;
-}
-
-static int vortex_gameport_register(vortex_t *vortex)
-{
-	struct gameport *gp;
-
-	vortex->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(vortex->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "AU88x0 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(vortex->pci_dev));
-	gameport_set_dev_parent(gp, &vortex->pci_dev->dev);
-
-	gp->read = vortex_game_read;
-	gp->trigger = vortex_game_trigger;
-	gp->cooked_read = vortex_game_cooked_read;
-	gp->open = vortex_game_open;
-
-	gameport_set_port_data(gp, vortex);
-	gp->fuzz = 64;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void vortex_gameport_unregister(vortex_t * vortex)
-{
-	if (vortex->gameport) {
-		gameport_unregister_port(vortex->gameport);
-		vortex->gameport = NULL;
-	}
-}
-
-#else
-static inline int vortex_gameport_register(vortex_t * vortex) { return -ENOSYS; }
-static inline void vortex_gameport_unregister(vortex_t * vortex) { }
-#endif
-- 
2.43.0

