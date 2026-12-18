Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556552;
	b=eghxFGiOBcQxFTTpc8eFKXMQL4+4T6j5KxWNcAopQiIngdk4VeWg5ok2Bbj/SVBnWe0T
	 BXnEe9dF9rsz3GVZdvCWz17vSk5F/eUVg7mgMcs0nts5p/TJ+wlSQHxJTUxQYvMs9hKO0
	 G7dyG2R5x6jAoEP/ZSp8bV75lN0p/hZLf1hZIZkEkvTAKFiXDklpEx/hEVjcFeh/JKCAc
	 NEOdlBuC52FGFu5XlaRTYgNSbEJpunswTiVTWHzk0/xsqkG3JUP549gOob+jppbTxanrC
	 EY6bxazGImVo4hF4TV8rVCcwydO2YszOJSq9cq+vzVA5FucCfP7ygCpk/jEdBXObtxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
	b=iPRjCXpF/xHRIftcV8ihNFpis9SXm/nlViQvSr/DwdTvEb14Mt7vemwb68huPKewmgT+
	 gbaBhfMi6LhzeOqgiScod+W8YgkzueKT56l1eyL2GhFFdZ1CSSrdbMcjYAH9Fks6Nb6ki
	 V6+TgTwt9o5pUMTXgFFHpshKN3f8FQIDI+tCP5PczE1W5qAWNJwZ+Tz4bOKvY0mLVqPrH
	 9bFEVer1sUkJwtsHvOtuTomvmNKaLE+eGCIwjHiVUWrYMRwAynti/VJgnilxRaT/5qONP
	 uP1lV391tVHAuGiE+/YV9aCUVV786QBPLsPyJIr6t/icADeeOweu+doLbvz2/UOhPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xg/W095M";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF64606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF64606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg/W095M
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so3885177eec.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556547; x=1798161347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=xg/W095M/XGGqWvQD2bc5ZsoZz2dekHQZ/TW+RYnijjmBE6xCdv+GPCTiuY6FjTp2p
         YNyO+bP27xYwRznoWhilY/PZ4Ch1bp+jGacOK5qFcctnRwo7qJ+aF+L8qe1nzzPwe5mp
         smgEoS5nCf38DFtyS+ZJEivmQ0fRTsWtjIDuinzWwgKsA9CqgqmtHV6AJNLAViqMK2Ki
         zO3272T9CwN+e+jC/gx8lYVDnwnrgRB3aVgxHwoFjxzl/xN9Cam5k6wWEtIFkUFVatZe
         +/g4eeUh0iM7Fn2VpIixDmHnvyQqnCYS2LxF+CpylU6ADdmo6l+Rd7ijeQDd+pJSc+u1
         cgww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556547; x=1798161347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=JC5VighNnzDlrrnT6dTzNjfj0xL04/fQfkR1TDaPoT1P9ZayqFxjoWJxcOVN1Kla9D
         0a52gJED0RUcKOUwcvWrXjjXAH7kK8dAZ4heyoIDpOeC+/UD4NW+vZ8MIPD8HMUYjeEm
         kPeDr15ktZUQU72q41ep11qF0Zgt3P7vGJP25dm8CyqommrR8WzOWph2+Oz5xq0A6By7
         w1EjLxrNsnIIQBpB3m+ibAgNC8Tm1Ul8LlIvRR/G3a7R03oQG+UaHOicLB1qa+KYAUbT
         uOaNjBuoch5xtga8OITAlqfxwDoP0OxEUA9N7eNEDCPm6ZyNwlW4yvjTj6ThPnPfP2OA
         Frxw==
X-Forwarded-Encrypted: i=1; AL+hErHV/UIm3mmYTxa58M945IR3awpM97Q+sgulUUk71OLe/YuhBF0NoS/l+KSkc+oiJqwZts0+BfB7rfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb0giQk6uJXq9z3P2rIy26DP5e9qWjXGOJ2eRjqWjx6L5glePY
	FnXKnxQNzfMTWfOfeiqN9wYWjA1mgj+QNdOI3jz/TBSnkIrUvXTRhj3fhu23ThE0
X-Gm-Gg: AZFdTZdGZRwOFCcPKDpgso1A6G6GQhSX+czbv4EmW0LPJvFAneID4q4EIxjqwfhVs5O
	UP7SZr45uduBR8tdH+ZThDL3u/IMnKm4iJSiVEpY/BAwsB8iPvnfs2FY/w9FARA0wfZ0fm1BDel
	JlBojO1/+BhX0Vt7HV9jjqbaFujCu96u+/p70DopqhYJe8HGGffmuL8hKWL+ZbB2X7ToKcpyULm
	YFUHk1IIsvFfSivXS4qNZX9Ocd58clv1SVw7OUZRietzh8n3U/mpBbqz67n9zjnJrMu5LtC4AF5
	TuOfvG7ZLGRf63BFltbTC8rQVC9KGTy22WUvOr7y3P4OyegBhx34puTAD9rY3sETiqE1OanZ1zw
	UMzP+X0Y8V6j1CeC32T6zXYO8c9p0Qn7YAA8ql7ktN8wIzo4Mw7tkDtmEOPDfSB89E5t3U21aDQ
	lrGMoEeOJiJDh3W6xz+hmb6HAL68dM2qL670C7TZm676kstrC8+Qs7/S8GPPFYqAi+ThRiYuSd/
	VIex2PQv+N7VQ4JSZvQ5mcOAuHZPwmmTl94uxI0PjX0/kqnyfDqAV/GXxhL9JAYxQ8okQQ8MnuH
	6I3znHh4j7wue4d/iyEIn3HcyU2IhA+nn3gix6DDBuhOMHbiowMF0QIISpZxKui9TrC61zc6/qa
	Kcdy6BMsrGuvqHKAmUyfA2IzxBCxbSNBmANzdTt/3d5L0sHY5m48mVt2CE+sJPg==
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr5244462eec.10.1797556547140;
        Thu, 17 Dec 2026 17:15:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:46 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/2] ALSA: pcmtest: Support mmap access
Date: Fri, 18 Dec 2026 10:15:14 +0900
Message-ID: <20261218011515.3088155-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

The pcmtest driver allocates its buffer with the managed buffer
helpers, which the PCM core can map, and its prepare callback already
handles SNDRV_PCM_ACCESS_MMAP_NONINTERLEAVED. But it doesn't set
SNDRV_PCM_INFO_MMAP, so the mmap access types are never offered and
tests on this driver can't reach the PCM core paths for mapped
buffers. Sound servers such as PulseAudio use these access types.

Set SNDRV_PCM_INFO_MMAP so that the interleaved and non-interleaved
mmap access types are available, and update the documentation.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 Documentation/sound/cards/pcmtest.rst | 2 +-
 sound/drivers/pcmtest.c               | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/sound/cards/pcmtest.rst b/Documentation/sound/cards/pcmtest.rst
index 351f1123b8e71..a31e7b08a92e7 100644
--- a/Documentation/sound/cards/pcmtest.rst
+++ b/Documentation/sound/cards/pcmtest.rst
@@ -20,7 +20,7 @@ At this moment the driver can do the following things:
 	* Report wrong change results from a mixer control
 
 It supports up to 8 substreams and 4 channels. Also it supports both interleaved and
-non-interleaved access modes.
+non-interleaved access modes, with read/write and with mmap.
 
 Also, this driver can check the playback stream for containing the predefined pattern,
 which is used in the corresponding selftest (alsa/test-pcmtest-driver.c) to check the PCM
diff --git a/sound/drivers/pcmtest.c b/sound/drivers/pcmtest.c
index 98685e6158cc0..75f03d71f8866 100644
--- a/sound/drivers/pcmtest.c
+++ b/sound/drivers/pcmtest.c
@@ -14,7 +14,7 @@
  *	- Inject delays into the playback and capturing processes. See 'inject_delay' parameter.
  *	- Inject errors during the PCM callbacks.
  *	- Register custom RESET ioctl and notify when it is called through the debugfs entry
- *	- Work in interleaved and non-interleaved modes
+ *	- Work in interleaved and non-interleaved modes, with read/write and mmap access
  *	- Support up to 8 substreams
  *	- Support up to 4 channels
  *	- Support framerates from 8 kHz to 48 kHz
@@ -147,6 +147,7 @@ static struct snd_pcm_hardware snd_pcmtst_hw __ro_after_init = {
 	.info = (SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_NONINTERLEAVED |
+		 SNDRV_PCM_INFO_MMAP |
 		 SNDRV_PCM_INFO_MMAP_VALID |
 		 SNDRV_PCM_INFO_PAUSE),
 	.formats =		SNDRV_PCM_FMTBIT_U8 | SNDRV_PCM_FMTBIT_S16_LE,
-- 
2.43.0

