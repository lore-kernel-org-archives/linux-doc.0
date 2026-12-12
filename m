Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069824;
	b=VCMr7MQq9ul8bMFAIa1Tf1/Ec7Cvz7fHKxLzCZkhvidDmSEsnFPiAoi03cJYbp4ZEeFd
	 Rly67/gW5beyEKQFhy0ryXdGHla8Sje4WIwR6jtEpWBt5yrmOB1yavM+oRTZIleoFCU/N
	 dH3FG0a291qmNhObbB4WUF40jXchPA+PgC0wNtyjFYSWkO9SOI0O1Wu8QtBBbJP/xClXu
	 5SOsbix3LPhEL4IW29CxtSFbXD3amq/OiohD9NkjbdHPKu7v5RiscoH7LXHgoHtIBynvY
	 Yrzse7uz1lAiCHtFlUOh5CIYDEX7AS/6yR8Q82/oMl2aMj9b21aN9QIKIIhE8jo0J0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
	b=g+qTmNTsjoADr6v4UDSfnFrUrgSoklq9LBxtbBj+TNHhQMWM3TuFruTfA3mC3xbJJP5M
	 q2fIGqR9PR9/7r3NCiZEf1OZ+vy7cFa1SKKiiEqErXjjSAiorvk7Gi8ST9qOJbkLb45XZ
	 qBIB2LAlkenipGJ8eHaxZda1eDwba817vfcQjSt1q0UepYNYM15j8SqSUn96Xfi1Yy1Bf
	 eTmbujbdDOJ9hfbSgMx6KhpkJKJk86tFwQFm1HAUNdpRGkoGb/vz3RukfubqxQl03kai5
	 fMogWlQQDRKQR3sNHB5PlqPettUkeHlVG+TCCGPl00riHZTFA2e/SHzvRpCib4niVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JMTL/q23";
	arc=none smtp.remote-ip=74.125.82.65
Received: from mail-dl1-f65.google.com (mail-dl1-f65.google.com [74.125.82.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67751606A329
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67751606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMTL/q23
Received: by mail-dl1-f65.google.com with SMTP id a92af1059eb24-18818daa3e7so526841c88.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069823; x=1797674623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
        b=JMTL/q233M+7V08T5YIMp6BPKZwq8a8ZL62HuE4EcOWuWlYb41dvhItIjTjM0K0aOY
         Ph040Wj/NCtsHHtjUoyOihWdVHo9v1di8Iz+nN2N8uLsk3LnZsZMz4zuNmvRt1iSwV1+
         BAc+SgdTFiE11FpAV8VBReEEJwFGFnKAn9uGCS/vXtqa5772AW+D0Alegzp/gxuHhQrQ
         CbrHCkwSZXkRXbB/3O0GRg1ejpd0U501toNk3MWF5NDOMBmVwlGEghYO8xkT4mbR8vZp
         jQt046KA68quMe94RA/lp2A4U/STZapp2fz7pHPrDXceRRthQgI7uNRwdY+ieLxIrCSk
         E7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069823; x=1797674623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
        b=qEmivzCvWp7fYuHDDPIRA9wePdCncVTWKE8H1thYiZoxWiTZBaUBC9AjqEAjat+Wfn
         k0zI99oqzvAzjcvzWRZHqYlGnKUKt9umjTCNRcMmtHr1lsLWa5BtwpUs/pIAH/OeQ3+a
         A7PlonlO5GO2IJ02kvu26k77B4u6JP6ELB/ILjneTtGJUNHzf2a5OMoVMRl6crP77C3+
         7NNJ85IKPfeuaBkYBVsvY7ZtF9B2rK1LSVFl1zRqvWJiVpoItfs4cRJCt6aWqZIO0RFJ
         A/JqeXqr0oXEIqJZi5a1FGXPcmY/5/lc8B1zWlU8BNP84Em+yxm6M2szJ3Mflspw59D6
         fy9w==
X-Forwarded-Encrypted: i=1; AL+hErEHZrPVrVH4aELlg1ODu/bIlJqfNbaKt/TD/0NVvwXb9Oy5Bwwu47kcIILGfyZVG6jVS6JpZRscyPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FMeIK+Jhq4xWZa8+6Jr8sd91Gl3JeM28MTkf0JkF7hgpjfHLF
	zKUBDCOXsj2DdwAy7pRIyaQXLxjcGJvltWhtLx010LWz0T0EOsCzN/Cg
X-Gm-Gg: AZFdTZcK8fZuRUKRi1/n7N3JcVPRWQrSkNLvfzNnsAIW/l0m5kUknj3y3HEtNa8D3iY
	5BXlqVVY2DKUGgibt7Kn1A9l/DlcgDwtQHsbnFwqNW1KExgl3FmfgajugQGzejaxaAXowEaAlX+
	UpXJpUVews0EeX4Bwk2sWRpLcPMxzLb/pxavyU2FQL4IpR2aobXfJiRnqoYGwxpNydM6UyoEUGx
	DQCFzlvUz/8/yTxWU7IFsanqoQ5aHi02gYt8CQU0IsziWXUFgtTe+oBlFj7vzgjc2kyre4BCdUY
	SYXXVWodjernGRe1P4xjdpE0myyO1+icaWaP8I+PuV1ynW2B/bg/K1bG6fI05zn238UijXll+id
	mvIwwbb4qeHLv2Q3QwMTst2no52XZV9ePEkEsI3yep6l2SvuHQfoE8EyLlSAM9wlHeUxWwKfZte
	9KSnDOGuhMdVcJ3+xQmrNTJ1MqJIdhdX1n4d1aRpk+n9V7usZzrn1C/BppOxSa4qb8OplLoPhT3
	tXGEXaODu3PbKZW/qihN3GPUVje1TbtTQIUvDmHMR/IlmI4RZ5+g8IiJQTtR4nBr4nXRv7LazSN
	oEF9qQWVjzSpXFPopLoFJk2LdeFuZ+Jaq3+u7+InKLEMkryXXH4bDKxhqqZogxBbkNw6gLtj/XQ
	vED+qDxIkp9PdUIio328RZ7/hz+mrCB7u9p79MFbUdKLqR9p2Q1b/41eVT5IlEd5GowpK8lkzB6
	IsKnY8AEebjl44hibcLkA=
X-Received: by 2002:a05:701b:450e:10b0:1b2:459d:331f with SMTP id a92af1059eb24-1b62115a45cmr1094629c88.16.1797069823362;
        Sat, 12 Dec 2026 02:03:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:42 -0800 (PST)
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
Subject: [PATCH 06/30] ALSA: cmi8328: remove gameport support
Date: Sat, 12 Dec 2026 02:02:11 -0800
Message-ID: <20261212100235.42454-7-enelsonmoore@gmail.com>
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
it from the cmi8328 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/cmi8328.c | 48 +--------------------------------------------
 1 file changed, 1 insertion(+), 47 deletions(-)

diff --git a/sound/isa/cmi8328.c b/sound/isa/cmi8328.c
index 4e6d823af103..fa569bdd4d27 100644
--- a/sound/isa/cmi8328.c
+++ b/sound/isa/cmi8328.c
@@ -12,7 +12,6 @@
 #include <linux/init.h>
 #include <linux/isa.h>
 #include <linux/module.h>
-#include <linux/gameport.h>
 #include <asm/dma.h>
 #include <sound/core.h>
 #include <sound/wss.h>
@@ -27,10 +26,6 @@ MODULE_AUTHOR("Ondrej Zary <linux@rainbow-software.org>");
 MODULE_DESCRIPTION("C-Media CMI8328");
 MODULE_LICENSE("GPL");
 
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 /* I/O port is configured by jumpers on the card to one of these */
 static const int cmi8328_ports[] = { 0x530, 0xe80, 0xf40, 0x604 };
 #define CMI8328_MAX	ARRAY_SIZE(cmi8328_ports)
@@ -43,9 +38,6 @@ static int dma1[CMI8328_MAX] =      {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_DMA};
 static int dma2[CMI8328_MAX] =      {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_DMA};
 static long mpuport[CMI8328_MAX] =  {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_PORT};
 static int mpuirq[CMI8328_MAX] =    {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_IRQ};
-#ifdef SUPPORT_JOYSTICK
-static bool gameport[CMI8328_MAX] = {[0 ... (CMI8328_MAX-1)] = true};
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for CMI8328 soundcard.");
@@ -65,10 +57,6 @@ module_param_hw_array(mpuport, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpuport, "MPU-401 port # for CMI8328 driver.");
 module_param_hw_array(mpuirq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpuirq, "IRQ # for CMI8328 MPU-401 port.");
-#ifdef SUPPORT_JOYSTICK
-module_param_array(gameport, bool, NULL, 0444);
-MODULE_PARM_DESC(gameport, "Enable gameport.");
-#endif
 
 struct snd_cmi8328 {
 	u16 port;
@@ -76,9 +64,6 @@ struct snd_cmi8328 {
 	u8 wss_cfg;
 	struct snd_card *card;
 	struct snd_wss *wss;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 /* CMI8328 configuration registers */
@@ -220,9 +205,6 @@ static int snd_cmi8328_probe(struct device *pdev, unsigned int ndev)
 	struct snd_card *card;
 	struct snd_opl3 *opl3;
 	struct snd_cmi8328 *cmi;
-#ifdef SUPPORT_JOYSTICK
-	struct resource *res;
-#endif
 	int err, pos;
 	static const long mpu_ports[] = { 0x330, 0x300, 0x310, 0x320, 0x332, 0x334,
 				   0x336, -1 };
@@ -369,31 +351,7 @@ static int snd_cmi8328_probe(struct device *pdev, unsigned int ndev)
 		(dma2[ndev] >= 0) ? dma2[ndev] : dma1[ndev]);
 
 	dev_set_drvdata(pdev, card);
-	err = snd_card_register(card);
-	if (err < 0)
-		return err;
-#ifdef SUPPORT_JOYSTICK
-	if (!gameport[ndev])
-		return 0;
-	/* gameport is hardwired to 0x200 */
-	res = devm_request_region(pdev, 0x200, 8, "CMI8328 gameport");
-	if (!res)
-		dev_warn(pdev, "unable to allocate gameport I/O port\n");
-	else {
-		struct gameport *gp = cmi->gameport = gameport_allocate_port();
-		if (cmi->gameport) {
-			gameport_set_name(gp, "CMI8328 Gameport");
-			gameport_set_phys(gp, "%s/gameport0", dev_name(pdev));
-			gameport_set_dev_parent(gp, pdev);
-			gp->io = 0x200;
-			/* Enable gameport */
-			snd_cmi8328_cfg_write(port, CFG1,
-					CFG1_SB_DISABLE | CFG1_GAMEPORT);
-			gameport_register_port(gp);
-		}
-	}
-#endif
-	return 0;
+	return snd_card_register(card);
 }
 
 static void snd_cmi8328_remove(struct device *pdev, unsigned int dev)
@@ -401,10 +359,6 @@ static void snd_cmi8328_remove(struct device *pdev, unsigned int dev)
 	struct snd_card *card = dev_get_drvdata(pdev);
 	struct snd_cmi8328 *cmi = card->private_data;
 
-#ifdef SUPPORT_JOYSTICK
-	if (cmi->gameport)
-		gameport_unregister_port(cmi->gameport);
-#endif
 	/* disable everything */
 	snd_cmi8328_cfg_write(cmi->port, CFG1, CFG1_SB_DISABLE);
 	snd_cmi8328_cfg_write(cmi->port, CFG2, 0);
-- 
2.43.0

