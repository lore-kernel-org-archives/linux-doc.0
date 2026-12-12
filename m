Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070004;
	b=zybJLPECY8LhL4lNEmGEhPIUd1j2iPyLNftypB//7pO7eDSEgfU1U64BqIWP2CVy7MyM
	 uWgqB17cyCgkmFqsjPcDi7qTDK8i3Nyd/iUEpGUi7oVb4FI1GNzbDmFg8fa2RjSyyM7si
	 1K0cwNSS5mMq74r5hyfsBzu5h0kWBzBzBc6JCbjtBrtuXgyl7fDqPa+DC8EQD/oo3zNau
	 a8ZOPxa6pWb83J6Mwy3pNYaadMJfXFQtFqcYk1RxKopXhGEmeg6sk3nY/XOKJlfnMWB/4
	 TfzWuZlNf+b0/Dhs8u18guWMJBMkxIbdOtbEk4rr1PNFbpjqO4ALMtHk+lGchBakCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
	b=ZxPAiVmAZ1jaNR4RWs79b7o13I8ZphDF0l3EX0x5y7hz9tY/HaF6FnXrVVnVnvz8k8gt
	 /EnL8ErutA3s3d8FuJ6YrLfm5bjyRXoVZ7dKlT3gsbACa7ybS7cnJypzokcnLh/wpuThM
	 lYMx75zNsmSb2TWs+kH+gp3+N9Qu+1I86UkTc5VCitiRSAy3mmgTV1mC7niZG44+55Vr2
	 /YBMMKxuwVf9QSGGXu52ytBDZWBZuxXhHFTqPszzRjGlald75kf/dMeH5J348W9kyf5cX
	 FE7OzGv/QC0/gLhXfSOVyPwAEpRCJn2YnsroN3Fr3byMTBcJrKf9fRhGlWsODSq5E5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1708F606A329
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1708F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so616080eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070003; x=1797674803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=yfqbEv4OJP/qJA+wmxbx9JQIagtg5DCsHckTqrfu/yela5rqyIFtwA3y9iINJTHLOV
         yl4toSWV3ogUppO3ulFTkZPXjJjSR7Pcwt2fRHpAuJpVRVSNM6MPyNQGbb80t6W0xVkD
         MYR9UaNGBFlYFgD+apkcWDR/C53WJyZGnbXJwRaB1nJ2pXFFXqS3euPTV3D3XLGEqE4k
         3shWzzl/A0MkB/v78vII6EvBepVsgqyWN6q1b6Qn7iVmbfyEaqGa6Sc/erQSisHyxbBA
         Diqh9GD2BOAeLY+DddfZXdztxz6aT27/Wrz32HRfWYLjtY0+zBu8j3a/wtFeT5e9zQIi
         KQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070003; x=1797674803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=OMt+1oikY9yj+t//z8MrPjLJvQmjKY8JzU8ex/vpZkpCe7+cBiic7rNjsJS8C35qWk
         b1pVDkcIWxye7FGvRToIsVvqhLEc5x9Cm7dF0blzovZvnOslcyx/9E9E90VOYpkPQhwe
         6DL5TECZquOlKHeBYYCuEsuTEFavabv4Aij6ExOoEQyMbQ+IzgiReGGfyGSF91R+jbHj
         J1hydpYkhugzNZH73TS/LWC2bV217EFNsJgcx06pOCclbmwiuZOlc/QSdhGwltOfbKxr
         OnjKS0BZPVS+YXFqKE2RhEPKh0SwtXjQxozy2TMWoHFkcR6NkS8mIyPzIhJlu3NAlWmC
         sZZg==
X-Forwarded-Encrypted: i=1; AL+hErGP21jEtTFTsnPjLsax6YR9Tcf0yO5msYS1m7fCLcT7aAVDdv70+T8ZY4wclV3lML/UjZrQXxE4SvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H1OGHtvIbqzG3JE2iLVtf9xB98oPt+PhPL4/U/ns4Ve3+XZsG
	aHg42ewpFA18C43tj3pFx9jugRYBV/PNwYHxk8bFR1fd0hsT5lSoTUsw
X-Gm-Gg: AZFdTZeGLHVqlmDEhDnMkDHfOXD+3jxjBkHXVjrAx0ecC/bGR3s7E3cEg0fwIuiyLh1
	fxa+4ig/tlHTWzXnZ1mU4AdYBKa+zHZngcbtWfYQTaiyCpviX94ZaUrTYTxVcKZaUNdPdfEw8Oj
	hrwmjF7wS0XsVeMcUjS2RNO7UTY6vUDMwPcRkdrguSnq/FFYQ2ezKdB++kG188u3Cfk9wR+EKLm
	hV7/3nIiMqHTusjaBzP747aRtkM3+MRJnhlIGhhd6BXrCrt7ad0ZWzETlISU7ZpYhTyYhABmoI1
	tRbMkk94NtfgJRrHo4dagd7VqoCqsf5SgjaEl43Vn33jt7jecP11EeCNhmiyL0zQYjHjeqjDkJs
	IAmf/B8fblrazIB1BnNIHqm6SJU9fjv6V7AZj6FEvXedSng838Z6UqiJXTZW5BWoIj7JOhQOUOL
	eGMuIV5ymn96BEyTsKkVJ0tG7iDRid7EYoAayIDGYYD3tw2y8MtZjEhbhS7p43R/MgQVhKYxDot
	/M1oI8RYEbnNWR7+MDpogZB9ih/8WLTauLDOX/HWDOoOSSLisYB6Y1keh13eYWr8KY46OCjX4K3
	x0nlTIXVly5FduTEPbpu1LZvZHNOzwuHIpT6XBGfOgeyd6Qqu3M5jTR9vX6XPTtnns3sImUharg
	sWsnI5zhiUwjVjndrntBJLOSkYCyWU0BJ5Zo/Cma51IxhJTne7ZPZY8lBK/1Gxavmbbt8wdPZy3
	igtLPsQvU+2XHqIDrAzBg=
X-Received: by 2002:a05:701a:6985:10b0:188:e51:e86a with SMTP id a92af1059eb24-1b6251617a1mr289187c88.2.1797070003036;
        Sat, 12 Dec 2026 02:06:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:42 -0800 (PST)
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
Subject: [PATCH 24/30] ALSA: trident: remove gameport support
Date: Sat, 12 Dec 2026 02:02:29 -0800
Message-ID: <20261212100235.42454-25-enelsonmoore@gmail.com>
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
it from the trident sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/trident/trident.c      |   2 -
 sound/pci/trident/trident.h      |   3 -
 sound/pci/trident/trident_main.c | 103 -------------------------------
 3 files changed, 108 deletions(-)

diff --git a/sound/pci/trident/trident.c b/sound/pci/trident/trident.c
index 8dcbd022ca1f..e6611eeb06ff 100644
--- a/sound/pci/trident/trident.c
+++ b/sound/pci/trident/trident.c
@@ -128,8 +128,6 @@ static int snd_trident_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_trident_create_gameport(trident);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/trident/trident.h b/sound/pci/trident/trident.h
index ed2d4eecc704..da91f8e2a6d0 100644
--- a/sound/pci/trident/trident.h
+++ b/sound/pci/trident/trident.h
@@ -392,8 +392,6 @@ struct snd_trident {
 	struct snd_kcontrol *ctl_cvol;	/* center volume */
 
 	spinlock_t reg_lock;
-
-	struct gameport *gameport;
 };
 
 int snd_trident_create(struct snd_card *card,
@@ -401,7 +399,6 @@ int snd_trident_create(struct snd_card *card,
 		       int pcm_streams,
 		       int pcm_spdif_device,
 		       int max_wavetable_size);
-int snd_trident_create_gameport(struct snd_trident *trident);
 
 int snd_trident_pcm(struct snd_trident *trident, int device);
 int snd_trident_foldback_pcm(struct snd_trident *trident, int device);
diff --git a/sound/pci/trident/trident_main.c b/sound/pci/trident/trident_main.c
index fa8d7f271eaf..eaf2d5427dd5 100644
--- a/sound/pci/trident/trident_main.c
+++ b/sound/pci/trident/trident_main.c
@@ -19,7 +19,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
-#include <linux/gameport.h>
 #include <linux/dma-mapping.h>
 #include <linux/export.h>
 #include <linux/io.h>
@@ -3056,107 +3055,6 @@ static int snd_trident_mixer(struct snd_trident *trident, int pcm_spdif_device)
 	return err;
 }
 
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static unsigned char snd_trident_gameport_read(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return inb(TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static void snd_trident_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	outb(0xff, TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static int snd_trident_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-	int i;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	*buttons = (~inb(TRID_REG(chip, GAMEPORT_LEGACY)) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] = inw(TRID_REG(chip, GAMEPORT_AXES + i * 2));
-		if (axes[i] == 0xffff) axes[i] = -1;
-	}
-        
-        return 0;
-}
-
-static int snd_trident_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	switch (mode) {
-		case GAMEPORT_MODE_COOKED:
-			outb(GAMEPORT_MODE_ADC, TRID_REG(chip, GAMEPORT_GCR));
-			msleep(20);
-			return 0;
-		case GAMEPORT_MODE_RAW:
-			outb(0, TRID_REG(chip, GAMEPORT_GCR));
-			return 0;
-		default:
-			return -1;
-	}
-}
-
-int snd_trident_create_gameport(struct snd_trident *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "Trident 4DWave");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-
-	gameport_set_port_data(gp, chip);
-	gp->fuzz = 64;
-	gp->read = snd_trident_gameport_read;
-	gp->trigger = snd_trident_gameport_trigger;
-	gp->cooked_read = snd_trident_gameport_cooked_read;
-	gp->open = snd_trident_gameport_open;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_trident_free_gameport(struct snd_trident *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_trident_create_gameport(struct snd_trident *chip) { return -ENOSYS; }
-static inline void snd_trident_free_gameport(struct snd_trident *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 /*
  * delay for 1 tick
  */
@@ -3583,7 +3481,6 @@ static void snd_trident_free(struct snd_card *card)
 {
 	struct snd_trident *trident = card->private_data;
 
-	snd_trident_free_gameport(trident);
 	snd_trident_disable_eso(trident);
 	// Disable S/PDIF out
 	if (trident->device == TRIDENT_DEVICE_ID_NX)
-- 
2.43.0

