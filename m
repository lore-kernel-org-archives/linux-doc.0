Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069989;
	b=Ug7dhwFm6OUCFD0nxdCKvIvDG5CK3NpAmtLov4O27ZyL+BjAwztXlQQ51QP/O31EehG1
	 Ahbepze3MKSeUeGsjnIels7u1OwYfW6GKuikHQsjVMpYneZNWT2KpDpF/WPbYLq41Rur2
	 IXzZ2cB0Rxb7uJX4YmuKSHMIpRy0L3tsYyL4dMm6CjlHtMIt+tdkrOfReG1ataTtH3u4q
	 dbD70rkFLH1W2kyJulq60hwCnt65j2Hm+R+Mq/Ug6+K38KTmyImGwBC/7p0/nNgi2Oz5m
	 RwKZF/MIfbDr0sd1RhZ5FXwAvhXlz5QtvKRMaM1y7WyNvib9Lx8HziN01ZIPjaFhbUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
	b=gDaQ9LSEBMM1Lb4ibfabOVB02Sm6f8Z9Qxp3L/FUkZ8OhTKrBdagl6N7NZuzgX1O2ltb
	 08gRYMQeXpZzs8+wNnjJ/dlcmtUJnYjFFp2acRVAiDdMhyhdqCaELRQv8pFykTwdO3mac
	 m4GUV5vCOMTWUf6u0KkK0q+dp5gMHk9Noy4zR+iZQyZrkMSBSgyQ+Suaup7j9S4BepsBb
	 oKGJZwsIZw2mmze9JYLOq6E0GenSVmB02qMYuYAcmgtucMbCnVSA0mR5cp43wbtqcV7oO
	 nqsCEl3EOeJ7rBM78D7m7GJao3TEDg4SWhtjhWu9Zgm1xDE9K1f29D7xlZ+pDUupXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C240606A327
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C240606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b56ef9fef7so149796c88.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069988; x=1797674788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=hAcVvYOoSEx70QVHNCcywzFYuteFmR4nhACNYwHMUtFp+OqlFV2ClFRYuSK+kkLOh/
         axJuKrVU+Y7yP9VO48Y1zTCPM0rUEhfTeuxQ3z42sLoQi8a6Jecpe6tFBykFZz/9AahN
         WyARad0kA2QnNmVwvBt/uS2a5uVg2NJ9o1aNrtZz7kQtz08SkzSJB8N8nPByiRshHmAG
         GZYFmAVjZVEdRKOzwblf9XmEVQ9TNtFpbN5B7twVEX4u18O1hR7PMYJ/hTHg39r4MEa1
         Fe4ju6m9xvO6zZs89NQHHGwMJkU5LSZs7oezyuN9RKAldciwNMW6R36Jbm7yTR9GGqCD
         PXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069988; x=1797674788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=StLYHG9TimkNkaNxrvKk8/pU0SHmsPFtzyG0jv8fp7Errkdd8YFOA8aED+8e+SeaYy
         zBg2tqaJtfGuhlAS/jtCB3t5YKToCQmSBsOgTT9vU9M+i8osCGvNF6KoVj6tz5ratDrW
         iw8h5S8kMj+3rZ3a7yZ+prs2sCoZ1pAvoztmOzpq9VIEZHvHvr2h3b0MJQYCMF2TZAzu
         hh8CvhdJ5mh0Pl/Nffq1G0mPy2w5rPNaja7mEaj4l0KNGnYmsBzcyn8uhOa07k31DZPV
         vvC5J+y/MeLgRgArGBfVrXiRNdRhRZqI8DTR/VOo18590T53udDrvFBovucPeCR5/v18
         rYfg==
X-Forwarded-Encrypted: i=1; AL+hErEXsN1goXa0LTE+B/LELhnHEk4YVrBqVvGu07+C6wG5yOF8v1EBM2LsUwuY9ge7Uk0fYRbfDhhhaFE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H6LdxIvLJEiRerowtVARXM0x4VzV+VKJQ8N/6XMWNwtyrWyKY
	mHRGsv5sjMEZ0OBQawgVVjKeK4Rs3HmRNBxq04/S7Zdtet2OYmzYqzaT
X-Gm-Gg: AZFdTZeD0qtOG5FTaWaxn4WgrlzG9c+O4gHmluubOPGQf8qjhfbHpufkon4HKaxx6dA
	HYJ3oZVrSpZKCzjjF9UVjPQ7MplSKx+BgQ9KSbyG/0mKpwZIoKyV6suTIj1jxKBimh24pLJ7+Rl
	vb0i/WpXyNM9aOT6o0xkmh5cu6VGZo0xixI6FsCoYb/emzSek3NiEYXeJtucnxYlLEdnLQiGrcy
	DUYylggSdeHd9lmQX3Wfc9D3XSEQng9TnzqGZyhdUcth5xCPSuUfg+3chq1GbIvrvRNvhGV2rbY
	k/EE0lQL8linEUHLjD3Kvw07YcgpgEOOYt2PgZQVTBh9GkNfMJ2B+RhS5dmnLaJ9t037/1D6DAw
	gRJYJoYFvVGmBhGHOuyZkePkwqixIBg2kAzkFhtn4BotbtFINyBTdlladfrMollaAjSm+L+MI/H
	YdusoAJXjimN2+0JNZ+BJlxqGDq+nnevQZzc3tCFSzcqV2OVeG5iEu7PofbeTe1XdYmwzoJ4uFQ
	BiXwX1sFX894TCppgquw5PDWat8sb+boRAc61KbRQl1bccKJwlNnVeXovST8dnTHGaWJpQUeJ8S
	9rG0CDByRI4WEqmjuu/cow4W1tbje0oN2zTJLhgyu4pux8KFALGpsancV17bcOkr7NFbN13p4eY
	Eb18e94aVoLLQ4OepQS4L34OOjZdieBaWMTT3p4kKfVvUtTNtYGnfmmxPO0U7dwo1BdBBduBHFY
	cVWSNyElvkKXs8QBw+x07fwPMzztkRjgVRHY1Ioa9c
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1175344c88.11.1797069988210;
        Sat, 12 Dec 2026 02:06:28 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:27 -0800 (PST)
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
Subject: [PATCH 22/30] ALSA: sonicvibes: remove gameport support
Date: Sat, 12 Dec 2026 02:02:27 -0800
Message-ID: <20261212100235.42454-23-enelsonmoore@gmail.com>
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
it from the sonicvibes sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/sonicvibes.c | 58 ------------------------------------------
 1 file changed, 58 deletions(-)

diff --git a/sound/pci/sonicvibes.c b/sound/pci/sonicvibes.c
index b5bb20440c6e..0af96dd242ea 100644
--- a/sound/pci/sonicvibes.c
+++ b/sound/pci/sonicvibes.c
@@ -13,7 +13,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
@@ -30,10 +29,6 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("S3 SonicVibes PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -188,7 +183,6 @@ struct sonicvibes {
 	unsigned long enh_port;
 	unsigned long synth_port;
 	unsigned long midi_port;
-	unsigned long game_port;
 	unsigned int dmaa_port;
 	struct resource *res_dmaa;
 	unsigned int dmac_port;
@@ -220,10 +214,6 @@ struct sonicvibes {
 
 	struct snd_kcontrol *master_mute;
 	struct snd_kcontrol *master_volume;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_sonic_ids[] = {
@@ -1125,54 +1115,11 @@ static void snd_sonicvibes_proc_init(struct sonicvibes *sonic)
 
  */
 
-#ifdef SUPPORT_JOYSTICK
-static const struct snd_kcontrol_new snd_sonicvibes_game_control =
-SONICVIBES_SINGLE("Joystick Speed", 0, SV_IREG_GAME_PORT, 1, 15, 0);
-
-static int snd_sonicvibes_create_gameport(struct sonicvibes *sonic)
-{
-	struct gameport *gp;
-	int err;
-
-	sonic->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(sonic->card->dev,
-			"sonicvibes: cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "SonicVibes Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(sonic->pci));
-	gameport_set_dev_parent(gp, &sonic->pci->dev);
-	gp->io = sonic->game_port;
-
-	gameport_register_port(gp);
-
-	err = snd_ctl_add(sonic->card,
-		snd_ctl_new1(&snd_sonicvibes_game_control, sonic));
-	if (err < 0)
-		return err;
-
-	return 0;
-}
-
-static void snd_sonicvibes_free_gameport(struct sonicvibes *sonic)
-{
-	if (sonic->gameport) {
-		gameport_unregister_port(sonic->gameport);
-		sonic->gameport = NULL;
-	}
-}
-#else
-static inline int snd_sonicvibes_create_gameport(struct sonicvibes *sonic) { return -ENOSYS; }
-static inline void snd_sonicvibes_free_gameport(struct sonicvibes *sonic) { }
-#endif
 
 static void snd_sonicvibes_free(struct snd_card *card)
 {
 	struct sonicvibes *sonic = card->private_data;
 
-	snd_sonicvibes_free_gameport(sonic);
 	pci_write_config_dword(sonic->pci, 0x40, sonic->dmaa_port);
 	pci_write_config_dword(sonic->pci, 0x48, sonic->dmac_port);
 }
@@ -1210,7 +1157,6 @@ static int snd_sonicvibes_create(struct snd_card *card,
 	sonic->enh_port = pci_resource_start(pci, 1);
 	sonic->synth_port = pci_resource_start(pci, 2);
 	sonic->midi_port = pci_resource_start(pci, 3);
-	sonic->game_port = pci_resource_start(pci, 4);
 
 	if (devm_request_irq(&pci->dev, pci->irq, snd_sonicvibes_interrupt,
 			     IRQF_SHARED, KBUILD_MODNAME, sonic)) {
@@ -1421,10 +1367,6 @@ static int snd_sonic_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	err = snd_sonicvibes_create_gameport(sonic);
-	if (err < 0)
-		return err;
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

