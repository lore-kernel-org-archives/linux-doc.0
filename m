Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069958;
	b=jV4aJTwuk3UzyBHoMWV0i5TedHZ8EySkPGpH9901UanIxrsBWYivY1Qfvy9CRTWmqVC7
	 LE62lRDBUomrIOlWr9uSae69dMvuRU3OYXV9oeEtsWvbsJmdTqO3YqxavfnVaHyBEVXEC
	 KSwmWUIYiIh8ni7bG02vrxvkWJjTQJ6xH5tkMWUlm9Kng76WbN2Jh9ZzkhVc6fH+cGBL9
	 arlan9t7N0U0ajsjMVVH8bbwscGxT7+oUa03op3aA889XLRgq2RnnnGKb4h1mWtsP+iw+
	 85BHZ7KwLNB8i3NXfBFLKicU2wvdT/nehIuEp0hSJNuBjF5dehiJ9IjdTAGy5otryTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	b=TRmx+sfuW/lfae/rHa5hEkqQysW0w46Na945qLb4Ef0JtQJQh3f4/eRTHJLuNOY/ATGf
	 C2CnVCLiMl1rZ4w7jm5OlPquf8yjXytwNJ7+koiROq1qouPVrjt9sHTVGQIlOLG771Zmu
	 jhmLrNrN6Ov6Uu/jKgsAHzMidUwoSuuXJEDzo57aSpuwZ/vPQib+eVWjhqITH5GXmLDHa
	 67zAWyoDr6K+MphYJmfyOR9BeQl3nJ3Xp7ywP6+kEH3bb9id/YuAYDHAPAMSvpiQ7L1lq
	 IWrIkSS+lcwPlz7HKkFjHarrm/lD5GMODbVchJzBj9Uneo3dZH0SmdcGbu6LO9UgUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC61606A31D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1609107c88.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=bVAH0SppFhamwpwob5UTcD52zi6C9+5ZI8+w/giQdo8zH9RxeMurApquUcxbb3iXcO
         BNtzAp33hJ/biZ6XGF6celAR/k/+2xOSvdzJqbzVrl1W6vZO68gITDhL8rpOeDo5gAYp
         L0Q6Qj4adIHRoeqawoFyuPb5eD0SKkkg2fQTknToysUOEFtfz5pVlCT2j2d65bM/rxcY
         jSkQfjNgkunrcaj4Df3QMygx+b8s8B34r/Mk0Jfc48fOa1dMCimXWOsabhHkQdYFszak
         nKkuYUVZud2kWGl1YIf1S3fsO8EujoPYYmgjbBUkJZzcHdzd6JmyZUwKkM47gpMHVQUN
         Uhcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=L5qNDs7BEQa9wMluhATX47InaO6LcC4FZidO9gdSNB0u13V5bE2scZBfjMhTd9pYCf
         V2YTOYw8OGxlFMF5dyeiGVPPKiTTehkxvUSHm6ua0ySFqjH6pDJF0RPIUj2TJ879jUeE
         9QCZRsShcRLYGGcR8G6kB7CdFcCGrS0uXk9pHzwqhLktUMl/72yqEtY4mNTR2C6VW6G+
         sUulg+ZNY+7VqxOMiS7nftsLnpAFyG02N3HKy7csim1WnxZDT1DfgPj8hcSB+ZwriW3G
         ygbUi3S07ongJsj3nC6v/F/9uPtIlC4zwCPw1SWSkFwOFI3O0/OZQ3bvqFiWf4mB9MzU
         yQQQ==
X-Forwarded-Encrypted: i=1; AL+hErGvgLC2EvG7JCm7y8KVy6YDD0dDMH8tisfzEFUxhJINGLeveD8vK75liMd1g68Nt34erhCZdbtNZQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RWzrggAPDHGV1+WGeFtoBXpBNMbjCmmhtoOxrl0LezBo6S2OE
	GHByKNJWePAOfsxM03k0MiWziScjZX3qxoAVuo1FYLOfTCIrMKavl6nG
X-Gm-Gg: AZFdTZeZ69CGkp57RQlIO3hZP8DxrC4X53pxNJ5YjGCrE4FBXHLeasfeeZLX0N9KDtj
	wHJJgoftwZ2ey2aW9bdAb/JQLbgJY0zKwTa4i5N6Fa3MNKyTFLzFxWwZE8JUTPGzn3Kr9l1FcJo
	ncmqQ1G3nCwEkMolvGMeCWCTI+sPouYg3Tb43I7k+hQquvo604YpfbBgzpVhuV9HYYIrRpPmBd7
	Fnn3Hyo850m9kaxZOoFdNQJhN6libwOA56Ht5iKYl4Z2kA7qkmusYI3EOLp63n/STLNZBBloQ8h
	hhU1oz6/RiFVSta/Bh7I02xykhJCh9WxwHB4zUdAxhsQArrBrAuY+s4MPaRCsugY30YCxOaaeok
	s+j/UBMUQ0kEctlrkn0Vwfpeg9hy6qgJudJr4hte/snBREeWct5mJVIIxp2h29ReDRauQdO02ts
	dv3KDXX8x+d44JYVU4Gvil0h4g00b+i3xAYtkPM7UfXNFfG6CjHceCnNCp2Wwqf58oi35Vl50RK
	9Q4W8GPF/IwkoTWAXEPgdZ7moepyObNlnZbI/cE52n0a/m9yz1eupsX4utjdGGr1km5emVLcoBy
	RiKTBKVvod8BXoq67Mh+F2xss2AYmTUY85KXm/A+y3xyox47oeOC8ROL7j998OjlYX74CyBMq10
	uUBQMs30FYFBcmN7OJr8bTqst19iPHKr2ajRvghJ4h4PjvMho/GULrIEh577RLpxEkgxOeQKFJD
	Ab19mPpAuwtlM5i9p7fOa/2MPsBFpWhCbspze4jzMN5Q==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0

