Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069791;
	b=nwRzFFxaMAevF4EumYvayiyGD13ojLAQEkZG5zyeXHTglp8GTIVUKHIN/pvRvVWM03BW
	 YjrGyQ19XuQnC4gRGruxIkJgP9sqDqNTHitFfqWZ4Gqx9OjgORYKF+vtbjFl8q8AiOc9N
	 xyLjiBHdAdKQuV7BS4+vka/zSQY6K2GlxoJaixF1q4vSr78Jx/5Bm+hqqFRF1LqGdVdlp
	 0jwIJMwReSod5aDHLa1INSFQGVtRLpimtc6wqraEnLTnY8SCTFctfmdKMenNfDskU93VE
	 ZJB9LhZXmYD7qirJ3vnwLlJXj8X9Ricvm7x0XtpSygu8jdLiMqDbQvXbxdpTX24YORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	b=DKQ8HWYV0WMF772tCvovK6Sh86A2WgRCwmS+lCLSN/ESdlb+dneoz/IPDHpidvprCdEH
	 l/C1LZ/3J/uv8TSTt0N/k1zLHyZkP5/7b1hc0APiloEeCo53AxXx29winGcpWJcHPVXjE
	 RuPJYGAItSO2kE6XvGvFGwkeGOL0cP/7wJwsAuVBc1BlXcXMuZ5acW0Fp7/lI77YAIWX1
	 ImZXwEiLkVTM0H6vTX5gMpIbmE7Afl1gH8wbCxPqUMpHChIdGJT/wP26OX1BxUQGBSNvM
	 PzTpXBB36qGRYgkLSnvrDYohNEUNPKKdFnPnChG6cGLQl9hgveNe2Xj4lJtYaVp9o1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs;
	arc=none smtp.remote-ip=74.125.82.195
Received: from mail-dy1-f195.google.com (mail-dy1-f195.google.com [74.125.82.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341B4606A31D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs
Received: by mail-dy1-f195.google.com with SMTP id 5a478bee46e88-387609bc451so1363772eec.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=t86tdxVsUDjf3rMxe4p5UISHW6DyDQ0mFv8x6CuNKAXoKK83Jp0g3lGFcSZwihb2kP
         H9nZx3gqzkG5N6i3M1C/QVXvIFdxicU3zp2sLcavpuMYO5h5RXST4EHWTwgk/MW7SLov
         hgldU+51ZHWU/4DZgG+wSgCgqyXkEWel7GAfKEPxdlzpMH9BxV413h+wuYQjwTLYxFt0
         0t6OpdXBsOjjEBOfK5d84vc12PbqeZviU60SAyXzxaPsETiL3i9aj0tFLvlz44NMbWCn
         KfxxqEGF0FOVcJnguLcPJQ4N1CeGQNZSFnZaDgFQcAfu+4dBlD0UIeAZLR+bKVQEw9zI
         8D/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=cDIWfZ64kGYgLrqavtCyMeAaVG/NU3jg3J+p/aPdWqAIRiM+PnoFsJg6yHOkzvjc39
         sgES0WriFnZ0moXKDFGVtHcIL+EsU6FdmA6T60sLTiuoOxsKaI7N7Y7o8jwBjG4MaW6j
         QAixXMxwABEw8I/sHO8GFSeE/yTlINIP5fkESCtlXcm7XJmARlm6ix2vqcdYAvrVeq4t
         m8qscAsB1CnJ6Vs+ZB43AhNsv2tOw5txV2jjzLRphG/VWE3/1fMtY7gv5545AMi/Y+zu
         TsVdUUCElU8nM18UJZ9zcqlD2BqgXu+YhPYZX3VWm/lDLxqnskFbz4RYRLveu/Hg7wTQ
         QflQ==
X-Forwarded-Encrypted: i=1; AL+hErEluDsNcYal/SZcMyJezZ5ivEjVrP5x5zNPAGRDpogZxW05VJO0xrndDc6FvJKrbGlLhbe/3C/25Mg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NIAWh9/c/4sqkz7mcWijiMpBPw3MnTLjK8GstU1BYpvKKFVs/
	XTFXIfjBCuRodTv6nklIPQa/6vSWQsCtbKlRPLjj14iqh92YlckxHGGz
X-Gm-Gg: AZFdTZfpU+YPBXHl5BnHqtKoe980iD5T4QD4GJ/Y2iAPLOwP5P9TH0CsDmirQPvPY71
	LuxC0NTGECWlvY2e7Kh9pv1kSh3WASyfCw91gAtSMrUbF1ixTq226ZI+Z6JgtNN+XzR9R+A+Ezf
	aRBBjb7n/BJev658IqLKnu7ORkN3sfQge2uGZDbz/U3vdRisF1kqcTHB/VjjirznpoWjW04MRYu
	Y0nzlGPsNuNAyN2xkc1X8czVndepURum3fia3R+3rre/NFpjvySPulLBKQApowSOMG8t2l+8dPB
	WY8o7HiHGJU+YUQyPMi5q/jd6kPlcoIkJwBov5a7LfHvgBu3bNdI9ui2z0lsv9w22PMiHl1xoTa
	+7ccofZWCylhiizIBq5uxpl2nd5LFVdlD+vs8iNVFY5TTG7yFG1vTvIZfIYmm2YzWHEZ/F0Yub3
	4YFGV/5T4dp9gL27PRoTl+q4VZDiVeBSk+IEZjsRMGpi+ERrUv8OFvLqAgGTEOXu3NqNes25cDM
	cC7zrY4T3f2vUz8L2NbC2YvICEzqQGHvqSGiMm4ZhKt3dkrl3qQSrhmclR9Ifefw70q+Q7rSuHj
	lh3xEhPNgxew56flQQgZBiu4HSRg9VTMpShECbV/Wbk18gYKKciWTJblqt036hRbbHAO591+6Jd
	gHk7Kf2ARefNkVArvuQJIMICWKsDoh1Yv10DvbE4S5hkU8Eyh4lkKnx23pUOnfFkueOiEgt2cof
	Xy1YeGiECNwJemHesYzNk=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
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
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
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
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0

