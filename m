Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556526;
	b=FHSlkR7iQArySS6EgHUyco8Sa72bRVpZvxqljmXu1jGAvCGPNGCSJpScCxpsqHIZjTQ8
	 Nn644E/FmNrcB6n+YMV6RIh4yGS5hgUX/7z8dOr4Vgmxf7/J8NnbKiTClX1nRvFLAxrm3
	 Q7EvQJCXBg3zxkX/89V4rSXft+HfmejAwb5QKJ11DbD4+GRbzW7WEznxhEQo9NyawLL2+
	 dG6QzDAN6+OjahTSViZoEVYn+Wvj+xM2thoX5N2aiSDYdbaVtf7md+ulEZJHjot8yYnsb
	 13WlI8k7CMNRC+QrBlQcFcVrbHSfgDMCpKsLYfomeOyiD0knFvJruXdzeT34tHZj0+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
	b=W8wQbunlEiplEcl5XigJ3n2RF6yt9694UHVxLFjxJnqBZZnOrwOw6pYaxuzu2ffBdo45
	 JoH2SVwtkuPYkeQqkRwIH+0hc4C2a7hSEi4WyIvrWXsJvN3VqzFvvhhBMtfs28nfvirLh
	 m7ESgYb3Skbt94nkDhCZmADP7vTs58+VSngo93a8uT+bKc1PxnAbMcFwWz3wnQy2ihGsk
	 /rzpR+zz0rUmWhzjP0wHKZC3dLU12R1h+JhFsUnAW0Jsvf8quxEQN1wcJZr33spGW3uHs
	 Awjp8YiSom8GNh/6GyNNUjdzkYlpK6QNw6XrOTsazJvNyvGBwwszv2xqwg8KTYKbrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030B7606A683
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030B7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso2036166eec.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556524; x=1798161324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=qSIbifTt0k+5VsUmNqVwybwuHDsUHMTXfMP+aV2QrEfC/jRaBc5xBTvKKHs3juTnkb
         d5tdZjmN52P5ENQD/VTWFdMj2qbUSPjVIX3zNkjT5WpE95wbG5nAYKg3rQU/8YUhvjvC
         pT+dSSY4NjtxVZDn+Ayp3ra0YluYR65gRE5+3BxshHSmMLb8M3aLMC+vM5VugBnz2HTo
         DA0/iyQWJW5F7csxsqeW6++K/wL4RiJzzN5PT0A7ingpABVMyURNLd3XOgZ4D65KdCft
         hqUyhFmqSCwJ0JYyLd3HPV1HqcX6FmWVIDC8hJy2xMBSPKYFfuFOcsP4/HWsH8QYrvtg
         LPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556524; x=1798161324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=h1TXZf85rdX1X/3p2NGuNSB2+6e9pxQYo+MklZC4EadNRe4vwoE1f3eJQ4lR1j/DeX
         afY0it0dvhYGw3+b7bc6cXAyDQoKcxKyRzyZ/+gy/M3FgBkfIIIBFcSf73k/vcBpvnGl
         JMUgqmO5kQW7dYVZ3ktjG8Cjp0dxWaKgIWWWNCUysme9QxMXXvVA2XjvzvEBbbSk+xr9
         MgqNxrnSa/T7Ij8hLz+4ywWjXuEm3mqRVGtqIiPDH/dFpYFlE3Lc9A//VQAQFyoaQtfp
         rsQ9YXKNQUmiV5I0ZVfiiZ2/1jWwzZrJ23W6XIbkHAJB4DFvZ54rfrjbZpOccB7asIDe
         xDTA==
X-Forwarded-Encrypted: i=1; AL+hErHiAH+7zEiAd0yRAVGn01tis+ZabhmT5w8ElAbh/51GvTG9C/0tpbaDILPLLBsu+R+oJLivkgZFt3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYA+yVNBXx+JDbxJxaDPirigwC2oE5sf5aYXEQC1TpuvcIsmoQ
	jgLvF/Dn5fJREjSbOwj4KHSxTLabcgjeLr3WkOb7KIrL+EV5aoLBLaW1
X-Gm-Gg: AZFdTZfideBsbw/fs8iTQ+FSF7ejz9axUiLBiQ7obYY9EJEco4KRz4os3Rx3X6MLpW8
	xJwiBK6CHLKmKAUZLKK5kcalCHTzPp7i7K3b3X63ev5UchRlpY+6aDVieiI+prO1dGO+DSPPdx/
	KZG6vA3zPT9oU2Mx4XQ5G4UyLRwa54n7sqyzL7R1QSK3YDpCcERrDtWIs/+OdRNESfXURZ/97mp
	rEWKkCB9pxX/YaZJnc98hWezMojhz6FebhccXQZBN6bsVsekxzDQkGz6DABK8YuVfAjanztfyLy
	vXk/CqbvsGvZVKERIed/fmxOgbGMSYdacGTwg0UbMONoaW9X8MwUv9MtQ81FN1xVoyPqMfEFds0
	k2l45Byel6mBZM5JtJf4lRaVo1WnjUWOpaO8WVTT1oONzbTzr20IzvC2xQik1Rh+LObTyBPynsc
	zKMKdX5PpuQzuumrWADfZiBMkhgVGzlr96gQJebhRDX/Oq9C8y75n9ejqQFV3uA/GjR3iJ993Mp
	LvAY7zP64VmLovIx+ih7KhlT8DMQbbFWwKGgiDaAkBiINosLhC01qU5xdxMEvgme0bpnBJYkYOx
	Si3duvEm3q5kPnN9g5e48hM8cA2LMutDRhILm6BSBQB93xDS9yHzAvdCJDwtgfwtSVMUJMn4n5a
	EG363mLifpdE9BngxuelD/UYOoRoJGXV3mOPVLfObDXadGRWTNxzuos9qdAaJ4w==
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4505139eec.6.1797556523847;
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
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
Subject: [PATCH 0/2] ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:13 +0900
Message-ID: <20261218011515.3088155-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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
made HW_REFINE fail while the buffer is mapped, and PulseAudio broke in
v7.4-rc1. Commit f14f5be3c9e1 fixed it in -rc2. No test covers this
path, because pcmtest doesn't offer mmap access.

Patch 1 enables mmap access in pcmtest. Patch 2 adds a selftest that
sets up an mmap stream and then queries the parameters.

Tested in QEMU on x86_64 with alsa-lib 1.2.14. All 11 pcmtest tests
pass. With f14f5be3c9e1 reverted, only the new test fails, with
-EBADFD. Without patch 1, the new test skips.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (2):
  ALSA: pcmtest: Support mmap access
  selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer

 Documentation/sound/cards/pcmtest.rst         |  2 +-
 sound/drivers/pcmtest.c                       |  3 ++-
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

-- 
2.43.0

