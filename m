Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069965;
	b=OEAMhfMXjY/tIBK6feB92sskLB84wJbZFyvj/PUrLYXAJgdiP1JT5B3xdn87cA15BMJO
	 3y/cMeZBFBLoDtNwWVicgGf6q6wAWKJiE+RiaWIjGiFZdWvjWE0OW7jYtPAbibjBkXWDw
	 hV8cspqnZXJHmzw8dJW4G6JwbNJfbemuCQCtjBvqXs3wT2TGxHfq+w7t+YFLAHcnlARhs
	 tX3xXnEnebwrqQ+CMWWOG+BvWqmnBMiBKcUYX0UWVzbsqrhoNlEdOb7/t+FGabb3AZN1a
	 ALiZivtoH0w83DKT/qM8/Q/0qhgeKL7ytqjqf1DNZl72uOcvTAZTy3YynoQSU8/AI5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
	b=BSUX0ggATtpSxpyXDAJOZbcAp+ct1jNealDeCJhTDqwNF0GewRTtkuYUk9NS5jH2PBqm
	 g1PmRT6R0QFIk3ZfyFwT5M8Gy6xdnflXm9bLkWtDg6rOVOZe1o1csIWrk9KEcInKdkVA9
	 pFotxgL7UW/YcaUzURjxhIe7Ed6F0qrYM9/aW/HdNO/wSxR+/Jojda1HHHRa0ajC9xICW
	 P4I+5xqSDYJ+5EDCWI7MLfBbOg6S+qj14HnA+D/H0lWNUROnOqskvwsjE7lilUXo5jdsY
	 k0xo1/0EQU8i41B1rVdBBaGceh6OQj2YeKykaxyMpcYbH4kD8k9TGz0B0trjisY22pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPHy4O56;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFEC606A329
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFEC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPHy4O56
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so615922eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069963; x=1797674763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=vPHy4O56QNsSnnt86jVjzrXkFxY//ZYdkxEnT4W4Kfav5J6U46DXLFcx3y6IbP+mU2
         5nDZKtXeYpVD7kXsXNPW+VhPKIzpxxLMGh5JVm0XED6GdrsDh2JFmTGveuKwEWYJViho
         onUbJR2/HaX444CXx89j5nKLnirQeD0kmsT/P8O146OOpTn0sTduKe/rwQ21tugbQD9R
         a7TGPSaFuZ29tBaT8pGR9et0oG3jxqFfOwHJqW5ltpYt/ifb4a+pTI5kn+LNRhVxxnjX
         7r5mnq90xkDayclg19ONESmqsneFqNrneisKG6tg4stKtru2iXwfaasrWrg4H0AEr8vc
         xvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069963; x=1797674763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=lh1aNOwc92Ql4Z6Qgl+Xb33gYbjK75B77FlbHpkvuc3gyrHEkY7azVnHMga5my8cvY
         kQEyKcYqhF5KRMevmjxNXLfZff8uXJIP6flzh8dNRe3p/M/Pu+gS9vEBFm9PA0+cg8/D
         eiD771IbqHElaxnmhAPrwGvZGNfQXCGLNCoySK5hbX1rN5RdmCxoyN3gLnfwjrrRKOo/
         CTqBkCvEv0dWVqgUGuRLXo/mwUq+n4NGxkV6EzETVzE7DcsZ9EWVWnNIyQ+V57cOwJNh
         dxzya1sKlYXp5O0EYs4JzkrCVHGZ+fmD42+3+TQHtF4owFzX4i6PoqfKsGrUPYUWcB0R
         WwTg==
X-Forwarded-Encrypted: i=1; AL+hErFvhvqweKP3bvg/IKbykKx5IqGm0BDQIyHylQWeASQMks2Adt7JfyDisr7gz8h2L17LlrLI8l53iFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9V5EuJSmOKVThOLt+zer/dRyWFp5QVKapsyl2hSvtctaSk/xf
	cOy5YRQ+7PMpYobOoyaG0Xg+WY94DlBXXZVpMQu0qq5Hgtf81sPK96HJ
X-Gm-Gg: AZFdTZeVc30d4Kjwac7IJeexmMxsVevc5aG1ZvY0y4Qbsi68gq5ATgxX1bI787M5KRz
	4CNjl9a7D6hLRutHJBQLKW3MUG25Wiy9LLOSUKICSLoPKxQoeMelfN0Kjij+ViFT48gPauTvImh
	oxhFhe/Jftt8llJXcDnfPAEu2hFp+Hm78GJ/I8oICeQSfQVTdiEjs6ZXCQ0ZzNQM664pi3+VuOQ
	yPHCFoFmDjEN5wROyA8ShSUA6aKhk0Eu1UyWg+q4U7iUbBcjUZ7N/Pfwl3CrFiNil7ou4eNWBHC
	+NkfkQiVpgyEWkedseH1G1AIC3KPbu5NQBY85C64hErSU81uhAHvi+9ei9n7aHdvw0L+Zqtrbiw
	+ZHZoS8zyu+WARSLjI6ldY3QkXwR4hunFNA7TKkKfnw1pjN7j6gLRN5UG+im2N7IcyWIciEIVth
	4qaxGISD3i1IOhSXUWd1VgXiWXsugrb84YTXAz2bBcPxU7wkz21tEICGbViXtkq23c2zD0sz2ux
	ljtJ3XlIJ5/kRltTs+AhA6h5cWXeOLjo0aklyG48reNcNs0NkSEdaD67LvebJHfvnA/Tlb6qOLt
	bK249CQX6dpuedtdVIB/QRh4inG5X9PGvzpdtikWzJwgRlt+IHx5QjKjVmevTWSwHQWa+hwc5Eq
	cuIGQnEJNc6el73FbiyjJdUp/oLiCHCoFxgjqN4hzsB0quDXf8EmoXTaQ9FTjEVEDrzYcsNa2rg
	cXPU+ZTy1q9J7aRiN7gP0=
X-Received: by 2002:a05:7300:2d07:b0:369:5583:bf4c with SMTP id 5a478bee46e88-389fc953678mr519072eec.28.1797069963200;
        Sat, 12 Dec 2026 02:06:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:02 -0800 (PST)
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
Subject: [PATCH 19/30] ALSA: msnd-classic: remove gameport support
Date: Sat, 12 Dec 2026 02:02:24 -0800
Message-ID: <20261212100235.42454-20-enelsonmoore@gmail.com>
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
it from the msnd-classic sound driver. (The msnd-classic driver uses
the same source file as msnd-pinnacle, with a macro used to
differentiate them.)

Also remove a stale reference to manual configuration of the Linux
MPU-401 driver, which is no longer necessary.

Code related to gameport configuration remains inside the shell archive
Documentation/sound/cards/multisound.sh because removing it would
require regenerating the archive, and that is not worth the effort for
such old hardware.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 Documentation/sound/cards/multisound.sh    | 28 +++++-----------------
 sound/isa/msnd/msnd_pinnacle.c             | 16 -------------
 3 files changed, 6 insertions(+), 40 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 1c075b89c208..44f98d1abd72 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1568,8 +1568,6 @@ ide_io1
     IDE port #1
 ide_irq
     IDE irq#
-joystick_io
-    Joystick I/O port
 
 The driver requires firmware files ``turtlebeach/msndinit.bin`` and
 ``turtlebeach/msndperm.bin`` in the proper firmware directory.
diff --git a/Documentation/sound/cards/multisound.sh b/Documentation/sound/cards/multisound.sh
index a915a1affcde..e6afcb16bc3d 100755
--- a/Documentation/sound/cards/multisound.sh
+++ b/Documentation/sound/cards/multisound.sh
@@ -76,10 +76,10 @@
 #  The Pinnacle and Fiji cards have an extra config port, either
 #  0x250, 0x260 or 0x270.  This port can be disabled to have the card
 #  configured strictly through PnP, however you lose the ability to
-#  access the IDE controller and joystick devices on this card when
-#  using PnP.  The included pinnaclecfg program in this shell archive
-#  can be used to configure the card in non-PnP mode, and in PnP mode
-#  you can use isapnptools.  These are described briefly here.
+#  access the IDE controller on this card when using PnP.  The included
+#  pinnaclecfg program in this shell archive can be used to configure
+#  the card in non-PnP mode, and in PnP mode you can use isapnptools.
+#  These are described briefly here.
 #
 #  pinnaclecfg is not required; you can use the snd-msnd-pinnacle module
 #  to fully configure the card as well.  However, pinnaclecfg can be
@@ -128,7 +128,7 @@
 #
 #  The second way is by running the card in non-PnP mode.  This
 #  actually has some advantages in that you can access some other
-#  devices on the card, such as the joystick and IDE controller.  To
+#  devices on the card, such as the IDE controller.  To
 #  configure the card, unpack this shell archive and build the
 #  pinnaclecfg program.  Using this program, you can assign the
 #  resource values to the card's devices, or disable the devices.  As
@@ -197,18 +197,6 @@
 #  insmod snd
 #  insmod mpu401 io=0x330 irq=9
 #
-# * To setup the joystick port on the Pinnacle in non-PnP mode (though
-#   you have to find the actual Linux joystick driver elsewhere), you
-#   can use pinnaclecfg:
-#
-#   pinnaclecfg 0x250 joystick 0x200
-#
-#  -- OR you can configure this using snd-msnd-pinnacle with the following:
-#
-#  modprobe snd
-#  insmod snd-msnd-lib
-#  insmod snd-msnd-pinnacle cfg=0x250 io=0x290 irq=5 mem=0xd0000 joystick_io=0x200
-#
 #
 #  snd-msnd-classic, snd-msnd-pinnacle Required Options
 #  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -267,17 +255,13 @@
 #
 #  When the Pinnacle is in non-PnP mode, you can use the following
 #  options to configure particular devices.  If a full specification
-#  for a device is not given, then the device is not configured.  Note
-#  that you still must use a Linux driver for any of these devices
-#  once their resources are setup (such as the Linux joystick driver,
-#  or the MPU401 driver from OSS for the Kurzweil synth).
+#  for a device is not given, then the device is not configured.
 #
 #  mpu_io               I/O port of MPU (on-board Kurzweil synth)
 #  mpu_irq              IRQ of MPU (on-board Kurzweil synth)
 #  ide_io0		First I/O port of IDE controller
 #  ide_io1		Second I/O port of IDE controller
 #  ide_irq		IRQ IDE controller
-#  joystick_io          I/O port of joystick
 #
 #
 #  Obtaining and Creating Firmware Files
diff --git a/sound/isa/msnd/msnd_pinnacle.c b/sound/isa/msnd/msnd_pinnacle.c
index eac6e22362cc..55840ebe44a8 100644
--- a/sound/isa/msnd/msnd_pinnacle.c
+++ b/sound/isa/msnd/msnd_pinnacle.c
@@ -732,7 +732,6 @@ static long ide_io0[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static long ide_io1[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static int ide_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 
-static long joystick_io[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 /* If we have the digital daugherboard... */
 static int digital[SNDRV_CARDS];
 
@@ -774,7 +773,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 module_param_hw_array(ide_io0, long, ioport, NULL, 0444);
 module_param_hw_array(ide_io1, long, ioport, NULL, 0444);
 module_param_hw_array(ide_irq, int, irq, NULL, 0444);
-module_param_hw_array(joystick_io, long, ioport, NULL, 0444);
 #endif
 
 
@@ -953,20 +951,6 @@ static int snd_msnd_isa_probe(struct device *pdev, unsigned int idx)
 		if (err)
 			return err;
 	}
-
-	/* Joystick */
-	if (joystick_io[idx] != SNDRV_AUTO_PORT) {
-		dev_info(pdev, LOGNAME
-		       ": Configuring joystick to I/O 0x%lx\n",
-		       joystick_io[idx]);
-		err = snd_msnd_write_cfg_logical(chip, cfg[idx], 3,
-						 joystick_io[idx], 0,
-						 0, 0);
-
-		if (err)
-			return err;
-	}
-
 #endif /* MSND_CLASSIC */
 
 	set_default_audio_parameters(chip);
-- 
2.43.0

