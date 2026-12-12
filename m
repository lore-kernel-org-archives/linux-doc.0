Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069903;
	b=vfAVkBihoUM3H7aLJOCgBtwCfCaTJ5JSRp73avmDP/Oeb68taCn4agvBGjbCeicQCwPO
	 ILgV7XbA25/WWQ/wyk0Zs11OgFNLAcY1iW6/GimyoXP0L2OobfmEzsKLlvQnAxooxXde6
	 FIQnZf+8rB6LM/ty/s4pyxS17frYmu/NnZxl2W5EGpE9geomf4i46fWzdNEv3wp5JqdJw
	 cKKrbpLqgxeUWtTfCvWF+SqR3Pf6u7bJvxMXOsCGK3m7e6NdJjOB8c3kr/NSVvNmNAsrQ
	 qH8nJ7KjjWZwhn4kFFahywzKEQPDdA0owLyghMflWZAgWngVtfAM3aY57ByESSMEWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	b=b9EBPKpn5aexm78R9/GUZufulunYL7Zpn1XrKFkgG17lhh8DHSXJPETL4v87t2+UQni5
	 HJqzjYY36k2ZVpmbAzY8K20E/rDGxU9NJghJbFXudtRZo0Lm2jrOmrwA5VpmjlfEWjWvU
	 imYijnmMT9sfBxO0Jb5tO6bliVVTr8SP57fKfk3pyW5fNRbs4da6ElwIsuh3Q81SuLmRT
	 +p9FQAydQRmCI4sDnlImeuj6LCCFL/zG6YoG/Z5JYAfpXbxcMgAnGMRxvD5JQhB2RHSxk
	 1ERMYJoyQ8DkArCdfAdAMQDbY2dPhCCizdbOvFFTD2RDTB1JrkvdKBa0Dx23FCk229w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/iR4rg";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCF5606A327
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/iR4rg
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so615721eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=bT/iR4rgJWIA+lk7n7VrqJFnyhdHDAwlFJC6BwFBcPHi7K9IeBvJKpw05M+BMGpYMW
         oSq/I48ZXmKcbvcSCJ6tkIOeokKQeZzCozObdiWifZXxmZgaDwy9RzeSQdkqsel+lhMr
         UyKKS9zq3/yXUR1jN1x3++Y7Ob7mu5QBptJ5PH81tYxN4ht2uE8gb67DNhsZqsT3WQvQ
         aiJIgoorxOQd7z6Jt23v//XhKcl8pnoow0C0m/cxW7dezos8//yjtCMI/1tmeyyharCJ
         QjWyp563p9SJDzmqkZMgSrIdJwYK96nyI5LPraWfDxFtPjomh2w6mfRtNlAfsEMBUwUO
         +1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=LcW4bdQ4+A1cPDi4skzkWc63Aq8HH3FFQvUe9flHHQeC/x9GEto4XZRNt0N1/6tybt
         Ijt1E2jO7FDwbtZUW2RkvIYCzUuoiP10bT2195d73W8xfNCRfKsVZ8nPML3cvvd/EQ0q
         qi4ARKKkmhcGxJGIQ37SC34MlyITIgEHGeZ7OSHVlAy+O3uAKpQoiNbFMAEaJ+dEP5OT
         mNBTVKOPAfv4txwCXVylofOlCZHviehiT1mfKNShkufk6mrCHo3RV6UohvgbLJqEAU6Z
         kQ0QrisuCv2wYV14FAlipOpIDI2zf6wiu/LmtE7B9l2SYem+OODF8AD1z+TzSdvxJsDE
         Nlog==
X-Forwarded-Encrypted: i=1; AL+hErGEpG9aNmk4QXKggjnRESy8ZX1FFSXO7LBA68l9IsH0Y/YnGYCM7+PIAKAT02TcNXKf1+g/7Nmv32o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8em/Oed/bh+LhKc/xzAbwrjh+OuopSj1SsZ84lBCpDQPVZyMn
	3OlzHnMXRwjakdWnBb35OnJQZj4OIO3fHK8JgMmzmOki2YoyLJHZQpGY
X-Gm-Gg: AZFdTZcbkJbvCSykMolMkIgfhLNJjWuuKT4Gb7vm4NnbJ4XK2Xeiw3TtdUhLl/6wqYq
	3ISNoulB5OS9lcL67sy4TzL0E0+TWwSC9Brihvusp9EC+cGSDZelBvyOs7VuJCQj5qP5G0/ivF5
	txLwrKirsNXIX4Fyo3DBn51ScBqGg2JKG5TIqNni9xQBQZGvgV+7FnYKnfxsvl3E8OczPaavApX
	POFB3tTfKiZL/uE2EgZBEpJcxZ+8iirSQUTu6QGVn8WZBzsf3R6RZFpnAWSpmMHQilKLHa4BOzo
	0Bz6KTdfEZNXNDovkVappCvTyXhG9DdcjuRSw2o+nXmb9GfWMRpr/6uxlwTZ2c2AQ7y6jcDRhf4
	W6E4s+nu1C/82skETAodjiJywqRKG8dZDXGyabOCzQ/rgMhJdGMWQwW8xQzTdS13xdM0koEXv19
	LLWXyGi4pyr/nbrCtuLKKHRSDlpxmgspPvYW9G/zCoixTr0RIB2vLdGH6BN8eIUJHTkA3rzylyJ
	Qu4sCI/UnAmDjT9uLCDv2HYzd+38rrHkzLjttubGmKcWlR7iXBi0Fyw7Os4TUjhjlshRgKZuzSY
	vbN3MtGEagKr5OjOoSUr1QdwtF8TmTa6S3nVFrRiZ619SBCoUk+TjBOsqdpBXxakkZOF7nRiE9B
	a4Y2okA8w+S/Jy/1PQdyjEh2FpIawlU4WU0XvsOGBz+fMxvMg2eETZTvnZD3Aliphz2epVcQPjK
	X9fuivYFWoRyVC7b2/5gJZ
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0

