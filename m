Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070019;
	b=HdMqcopQ3O33vhn3mb1vACU7YZkhRAvsFbeSD2TzTYILpGKdbkKghm7Ql70HCqNmNtsd
	 2C92KDYg/R/kCAUJg9hRjuBM2cYLZZZPvGQixbztL7VLCf2ERUvgK+gr/mVIIsyKlI/3o
	 AL9WQl9qNKJDfsfMIkqFyLiSHDjOv7tEjmuBhMJBKbrVjx4HvegR1ulc+gE+WpCfWOkKd
	 hpiH/VSYaawRhDNIELJwNl7qkrLE1uM/4ampb2Xql/eSgRq1BjP28PYS8JB6guIVnPVDm
	 Dpo6eONofVJO254s/BQcYeJ40JyGIhL8yFkDNcHChFQwcz2JL6N/nnYAqHOJG0fp+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
	b=cF8P53SjXVrW1izA9nyUxKkZCPTF94VchiH9Ll5+cLz4aBJw61wvyL0GBMP16Hu5W6nU
	 Dv9X6EqhOyMdIVwjaX2TFiiZ1BlMu4Zv6+X+V2vtyQdyZ7Y7O9qYKIZdO04hEPjaWDlFT
	 oByNJwPXwpZXOCT4/WF8uRYVmTZvP8cYmeGcIrWWoyVV3mLzZAyMIrMZFiCcMjTpOuA+j
	 XdMm6PtjEXcn1fCJ/0m3syR4tkMlyIzbc5LpqqThDe90Iq33nJ1U4ksrk7YPaPZ8kFf+0
	 iEoFr6sgOMMRyE1kGnnWgM2iI6u/roQTFh0OzUPRo1+epfNTWqW/SUuXQi0ZEw+z6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z8vwz8S/";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C7E606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8vwz8S/
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2124677eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070018; x=1797674818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=Z8vwz8S/vmRB1jp/895WaWv+NBa9uoI2yOuR6scsDgaZr9pfj+XCu4n1qoTQaBpNt6
         5SMXZ0Ak7wnKpn3cGY3GpOCVnD5kKUut+WBp9LwBXieQMNbXLbDpdZTQpAkvVtlJA3yk
         cM8uYhpxDRn6DQOQEP1NgMUOLmyTgjnggLW/kuhBhsq41uPIWiWgk+isKkmo48ya/W/x
         NPkDRT9rEO9nGjfw6eP9vGB1QQpA7LZ1akN5ysoKmgIGRmqyEoYUECtyNSYEdkIbffTq
         HQLCkyIQYi2YOKBOMUZC1df5LFMvmoaAn9cWVe1PUqDTfMxjcRYdXzmbijaoc+gkK7kj
         /N2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070018; x=1797674818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=wbLGqv4ZX5lGRsbvUJ8QR9urSmBXMUsX9PiNaIEFCNRD723Wgh0Ck7YM4aKOfl2bMy
         VKL5PSc9NOUf1e1aJXqCVdPVSKuUT+gczY4numIxjhY5/8COS70xAXP4S16bejFowAJi
         +p2OEHdY5OlyhoeXZ80PNtxnuZD6f2Ci2sBc1UmlHs8pBmIDL7dptMtoZ8B5qDw8ryJB
         sFV3nSiTEvZUoyBihA0YPJ22emV5YW0lhThkoYDfutr/Y+kwpRFdtOXR1anMdQaNK3GZ
         VWU/Qxlq1mlAmv0K4gO56kMjQ56EUyZ8+Mn97a156JjrkjXdzxYq1j5ndFcSiKGuWtAh
         CxDQ==
X-Forwarded-Encrypted: i=1; AL+hErHmnfx3Lz21SwsRKtecX6ALsrihNy3O0cyuxkKvmBUN+RrqW7ryPLmQurqcAnwuUFgqOoLQSgsPvy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EV/1IvA08DyxlZx1h4cykrgnCMqexd/3fsxtyF2oMKR71V9K2
	UkxvB2sZqgkqyhEj6nDN7mfq1iPgq2RnUkzKePhOCRXAc928KeLdTc6H
X-Gm-Gg: AZFdTZeWI6IX4xY9ZVLi1GTbPfviMvADGM55kAuOaZVuhnq4DXotQ5FHaWjo0RxjIOt
	VFRt8k+9yweAjCPY6ZaihWTZoFFS6EjmBx/hUOrTcggs+NoC/rE6EysGucYlII4NlzpuMADJ9C1
	6bAHtF4nnKijeaB1OWVey+vP0AT9l79gREk8IVvDNdB7zLdJDWK4deViUoLrwAAPir5vzBoiXpT
	gooDjYQyJj8cOs++iuHC334HGG2lm3t2G4S7hfijw5Cta1LQxhA8wzljKpxUKamVaooR8r5Bw0k
	ndCnxdQFxN78uJNrUjeFL5qIpdEg4z3qY30iVTUlic9zPkozAu+4B4jLT9MAmlC9CtpOEszI8Hs
	G+1vlfFD2xP0AitVo8DooBTfCpCXnillOjgETUn/FM822PS4ZZbesp7pylJhsIT/7AwnLFJZKEg
	iFQBlPk6FXUfO/nE+c9tT1Oy331mws458UJDU2YsnUfOi2j4lUlBO3wfAwVOK5WcNYXsS8eJwSA
	wsbMydry65ZDffOA29YOl5AxMj+pZpUcF0U8IXM6nTogNI73/jlkKRgib580FFF1PaaKXJjVaT7
	k4naCR9FYYkfpzbu1E30O9YJgpXouUno3lwHaHB5+vOCWoDQm3LP7p4PwogaC1lRsoIWX3Shhq9
	bO5he9fRdmoG4HbJQdFK/Ahgm+L26ts+BEW159BQImEoafDR4QVujh3hXKTKNjK4khv06UYXcVM
	VZ9nM7F5s84PStrwkYS/g=
X-Received: by 2002:a05:7023:e51:20b0:193:9aa3:474c with SMTP id a92af1059eb24-1b62530fad2mr301756c88.21.1797070017668;
        Sat, 12 Dec 2026 02:06:57 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:56 -0800 (PST)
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
Subject: [PATCH 25/30] ALSA: via82xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:30 -0800
Message-ID: <20261212100235.42454-26-enelsonmoore@gmail.com>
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
it from the via82xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 sound/pci/via82xx.c                        | 76 ----------------------
 2 files changed, 78 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 920443d1cf2b..7ed1611b531d 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2424,8 +2424,6 @@ Module for AC'97 motherboards based on VIA 82C686A/686B, 8233, 8233A,
 mpu_port
     0x300,0x310,0x320,0x330, otherwise obtain BIOS setup
     [VIA686A/686B only]
-joystick
-    Enable joystick (default off) [VIA686A/686B only]
 ac97_clock
     AC'97 codec clock base (default 48000Hz)
 dxs_support
diff --git a/sound/pci/via82xx.c b/sound/pci/via82xx.c
index 1d711b059924..08a3d8aa23d9 100644
--- a/sound/pci/via82xx.c
+++ b/sound/pci/via82xx.c
@@ -38,7 +38,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <sound/core.h>
 #include <sound/pcm.h>
@@ -57,16 +56,9 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("VIA VT82xx audio");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index = SNDRV_DEFAULT_IDX1;	/* Index 0-MAX */
 static char *id = SNDRV_DEFAULT_STR1;	/* ID for this card */
 static long mpu_port;
-#ifdef SUPPORT_JOYSTICK
-static bool joystick;
-#endif
 static int ac97_clock = 48000;
 static char *ac97_quirk;
 static int dxs_support;
@@ -79,10 +71,6 @@ module_param(id, charp, 0444);
 MODULE_PARM_DESC(id, "ID string for VIA 82xx bridge.");
 module_param_hw(mpu_port, long, ioport, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU-401 port. (VT82C686x only)");
-#ifdef SUPPORT_JOYSTICK
-module_param(joystick, bool, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick. (VT82C686x only)");
-#endif
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 module_param(ac97_quirk, charp, 0444);
@@ -376,10 +364,6 @@ struct via82xx {
 
 	spinlock_t reg_lock;
 	struct snd_info_entry *proc_entry;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_via82xx_ids[] = {
@@ -1884,63 +1868,6 @@ static int snd_via82xx_mixer_new(struct via82xx *chip, const char *quirk_overrid
 	return 0;
 }
 
-#ifdef SUPPORT_JOYSTICK
-#define JOYSTICK_ADDR	0x200
-static int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	struct gameport *gp;
-
-	if (!joystick)
-		return -ENODEV;
-
-	if (!devm_request_region(chip->card->dev, JOYSTICK_ADDR, 8,
-				 "VIA686 gameport")) {
-		dev_warn(chip->card->dev, "cannot reserve joystick port %#x\n",
-		       JOYSTICK_ADDR);
-		return -EBUSY;
-	}
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "VIA686 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = JOYSTICK_ADDR;
-
-	/* Enable legacy joystick port */
-	*legacy |= VIA_FUNC_ENABLE_GAME;
-	pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, *legacy);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-static void snd_via686_free_gameport(struct via82xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	return -ENOSYS;
-}
-static inline void snd_via686_free_gameport(struct via82xx *chip) { }
-#endif
-
-
-/*
- *
- */
-
 static int snd_via8233_init_misc(struct via82xx *chip)
 {
 	int i, err, caps;
@@ -2059,8 +1986,6 @@ static int snd_via686_init_misc(struct via82xx *chip)
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, legacy);
 	}
 
-	snd_via686_create_gameport(chip, &legacy);
-
 	chip->legacy_saved = legacy;
 	chip->legacy_cfg_saved = legacy_cfg;
 
@@ -2272,7 +2197,6 @@ static void snd_via82xx_free(struct snd_card *card)
 		snd_via82xx_channel_reset(chip, &chip->devs[i]);
 
 	if (chip->chip_type == TYPE_VIA686) {
-		snd_via686_free_gameport(chip);
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, chip->old_legacy);
 		pci_write_config_byte(chip->pci, VIA_PNP_CONTROL, chip->old_legacy_cfg);
 	}
-- 
2.43.0

