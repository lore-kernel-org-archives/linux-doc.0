Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556552;
	b=hiN7kuIBVcgy+JNOBTAIDl5OCB2qsf/cKvfTg/8ELfNhJK0zeC+1ol1/W7uT6dEyvQnS
	 XboF0F6o0VB+XB0f7glzEik8EnSFMyCsdbGsdCwgMndtbEa3xIMvWIjfHdZs+99M060cV
	 YmrxaiAsh67DSuplnWowXeRLXc5JRmMdFhT2onIJvMbajpoAKOJk3Jwj8f9KslOot1bdd
	 F6qiXAniRqd8F8U2DnlNgvvPGJQ8YYEY2bXANWkmwpoBxajjptB8gv6o4QSZZrWRsGWd1
	 ie5b+Sf+wIGAe27rAbc9ftAkjBhbCUb7fIbrIo6u4heVW/PZyNkah6IDgaHaaVbF/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
	b=nlTdHGrAZywZQ9qZPIX3YThMEWK7xcaKxBvqSLmMKPOAIxVT/2svSQQ+NTMWgV8szSPd
	 kIX/9f6D+7sUxF0R+6DlnrdwVeDHKzetAkTLw3Yf5pOOooabn8dxPpQqA0vgXH+zncYHZ
	 AqTSZXLOGN4oCv8BZ7TA+LihAB/S0gVKAT4uUO3j/lNRyvkPI7DZaL1EFuwbMdFVbz9WU
	 aobau2ZbYPwxa9PPwYBvhCA6nJVwlFTEttQH41VyZLPq/IpuD0t9E5zdtGmTnUALzSRSA
	 hSaa3vJT2xXYsjjL824O/NxevmBLfpxUiCMB6NYU5RLwQS4XGfUxoIauUX5nQQUoOYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C51606A332
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C51606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so2782737eec.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556552; x=1798161352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=bpQE+kp7IfvHaSzevaRZqDrbzUYbeRQNS34Rg/9krndRYKu4geqkPqrIa44sef62Ig
         RX7Eu55Vm4DR8VOVZcYCVDTfdZkuAxfLYD3bVArkVtrlDLkfAETZ2gYUMw3iEB03dBS1
         475VKmbHreljWBDuKbpC+6TUVLXMeFMkQo7RYjPPIiQYqAaiJcALNXyjdNVF1IqxC9g/
         IBeWx5PqLI7jBbNS/pFR5GLFppVqBA80kb6dA9MZSOtLMX78rr0zsJFvX3DlQiYQdtwV
         yyhks8Hf9WSKvrg5ENP7QAjolH/6XKcN2v3BZVdHi6/iGmdi1jg8TCUG6NTuOtYI0hS0
         6/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556552; x=1798161352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=CLm0My5D7VYTdSxHOYf192NXfrWiflUT2xzn6ZQKg68JAwSDSxoGivrXCVMMkLtwQQ
         7Wuu7w/wULY7Jdy09ABurR7sEjTfKWDNWziiaQOc+xsZ6GYHOwR9Hm94hT7IC3cEhxX8
         GPtOZHn31TS2YoiF8h66AELF6JSEqpgBM7yXNMtEnMtKhI4pzmcCvyIyP/jpJxPgH+au
         0lcUL+nyNjBSlTWfaP/864l1HLvQjGPIMQCWeauNV0OwpSIUh9W2XBOX6BEl8He1XSHr
         CJ5+Deq1dx79WQ5avrds7/PGHSACItUhWb4ZAFrH2ROsZg3Sj7xbv3A4haon8QqrX5Ga
         lNKg==
X-Forwarded-Encrypted: i=1; AL+hErGUqqaQZD/xtlnG2h4y8nDmB/UlBbjk7Qir/Cw47GWQLA6LbTC2eMDdniTIZkMvLFuGpdK1eQq58VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFzoTaJsafEgbhfpSnwtOv2miY+k2F27bzv3a+/FYPBn5H5QaL
	FqmLQX1+rmvtQjBYpYpUtH0TzJW4vNCVe/SDYl98oe2iR/5CVRWeNBbW
X-Gm-Gg: AZFdTZcq4EPhn6G2kXANHwBL80TXrMXhPWVntnzaUwpMYNdwxAwxF+8pSEJlEBGliEH
	uSwcyu0joQfTSt3+szthRFgmnYNjEvKnTEAUTINLuf4AqBo/GD3tgvTdJ0ToUlqTjnFfVY0PVgf
	0c2/HQPYGsIKaEcT7nR7+Au/8PPJ4yYNIH0VZU82lLAnKU1jDOIX4JfYTjq849DKZ5URZGhn3rC
	qAA2NTc9fpCCge5oFZcY2BNwJid4ou5mm4W5mvBmUZ8IF5gZAU5G1KdDrz6Cb+R6wM2yp4SK7tt
	C4939wSHHket0fXVXoQGU5Fpc4XvYVGsYbe5lVcawH5Sitdmvmx4pnIy7Q3kQ7DIlNLUM/6sXvl
	0qSO8HcG2VBKwF9H2V/LayiGa4moba2ihEenZ9wOzyFV3eA/TrTxRMXM1994PdtV/34nCycatB1
	gV+DP7Tj0vlIC/FKSyOj9DmkKlNDTlxNwRIqtG4R0FEIZlR+rV/bsgxtiHDFUmcz2E5gKehqAX2
	XN4r8X9GEZBXFGlzvYZA2ddPH6RMhDs1YqqCUiNB/WhH/TUkDcXzckYOl4RKMBAhxXVnVLweeKD
	0IjXjFh376t3MzuGXH9QQNXkb2nhfFiNEt7WUmG+nWm/pzd7AfHsXWW6AMuBYIrdEDWMUgNSK+b
	4YIsANk9M1zEpDyDbeF/1ID87L+cFwU2lNOWOgpwLVvsXNzynoTByDqaX/qGCozq5Qq1e/AmihX
	+LssX9UDk=
X-Received: by 2002:a05:7300:a583:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a72635569mr4295229eec.26.1797556551696;
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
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
Subject: [PATCH 2/2] selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:15 +0900
Message-ID: <20261218011515.3088155-3-sammiee5311@gmail.com>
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail with -EBADFD while the buffer is mapped. PulseAudio
queries the formats after it sets up an mmap stream, so it failed to
create its sinks and sources. Commit f14f5be3c9e1 ("ALSA: pcm: Allow
HW_REFINE queries with mapped buffers") fixed it.

Add a test that sets up a playback stream with mmap access and then
queries the parameters. Reverting the fix makes it fail with -EBADFD.
The test skips when the driver doesn't support mmap.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/test-pcmtest-driver.c b/tools/testing/selftests/alsa/test-pcmtest-driver.c
index 3bd6f75ac6f62..fd0a1c3eb3603 100644
--- a/tools/testing/selftests/alsa/test-pcmtest-driver.c
+++ b/tools/testing/selftests/alsa/test-pcmtest-driver.c
@@ -501,4 +501,29 @@ TEST_F(pcmtest, trigger_err) {
 	snd_pcm_close(handle);
 }
 
+/*
+ * Here we query the parameters of a stream whose buffer is mapped, as PulseAudio does after it
+ * sets up an mmap stream. The query doesn't change the buffer, so it must not fail.
+ */
+TEST_F(pcmtest, mmap_hw_refine) {
+	snd_pcm_t *handle;
+	char pcm_name[32];
+
+	snd_pcm_hw_params_alloca(&self->hwparams);
+	sprintf(pcm_name, "hw:%d,0,0", self->card);
+	ASSERT_EQ(snd_pcm_open(&handle, pcm_name, SND_PCM_STREAM_PLAYBACK, 0), 0);
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	if (snd_pcm_hw_params_test_access(handle, self->hwparams,
+					  SND_PCM_ACCESS_MMAP_INTERLEAVED)) {
+		snd_pcm_close(handle);
+		SKIP(return, "The driver doesn't support mmap");
+	}
+	ASSERT_EQ(snd_pcm_set_params(handle, self->params.format, SND_PCM_ACCESS_MMAP_INTERLEAVED,
+				     self->params.channels, self->params.rate, 0, 500000), 0);
+	ASSERT_EQ(snd_pcm_state(handle), SND_PCM_STATE_PREPARED);
+
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	snd_pcm_close(handle);
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

