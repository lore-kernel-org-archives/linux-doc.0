Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477258;
	b=MRt97STOgJJj53iQHZCrXdQMMo7L4EiPx+Smnsrd1u4M3VO08BK8jiCxh6ywcp74kv8Z
	 ff9AE5/E2XW+ZQiuSJXwk9HEcoPPxRwhfJU0N3wpkPxODwTmPpBg8jQpoZIEH9Zz0e8fA
	 uAZEfz08JZ6SlXSOJzs9ougDjM/IVVRmgF9W4kFQ+1xPqFxRS7SUF5yOdMjw4QD+CPyK6
	 2pCHbnayEPKvRq1V6V9pkQLCILBr21tSTyy52UHAPg32/dJ/hEpGJXJnHdPnmALVol9Tz
	 AQYOspcdQ/jNiKmCOG7N+URxDKPde0dyxkACEVydCb53PcKlR5TKP6g1pJ15K03oYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
	b=POOqUJvZ2nxosYZmd75FiIWpB1PyoVCyeCYQErmgrl/+svMn8exk4qywvFObwSmFPSZn
	 R5PvN6im1Uzh7cLw+Ixk9xEOR+ewiwsYrWqJeNJLsguNzfz+dSNUG/zUiDWh6aFXtJV8B
	 efqSmFtaoBv3a2Rp57prKYwymrb0aiQAlQG/LZUuHfNioZrs94PG4HHbUHq6FUMj4P5KO
	 c78hUTic6iEZ6nm7yyVLuXkPpbhV6fWznkGVzy/32P3boFnk+0duRujRhgzNq0Dni54XI
	 FG4rNQghsa/3g9EnPY9oHK78d4p8yVktRPdkgtlwo8Q7+9aAtlQplqemoPRNQeqEKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwTq7rug;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF66606A320
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 03:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwTq7rug
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso419375eec.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 19:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477257; x=1798082057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
        b=cwTq7rugyCS3SX3tgG/daznPWQkE7/2EAvXKcRb1AKrOMVGpeHv9JseK8L+oy7ULO3
         15KGM7/8VQObDs2cUSdlJy0LMXICj8EhPw7EuteWVrkHyEaIxnbVl5pd/igU79i2F4jx
         8bMK+TaWKBYFq+UuZXg9osvPjELhkjaaNhgKhkKanN8zCoJlr0uZbG5L7G8D2AaGMIHp
         7RI/M5EqbG+Iz7vh3AWhn5Yuu91wv2FDkaygtVCrZbFgGiCOzkTMkC0/zBhSy8A9Yj7l
         NNQfzlsM7w9HGEt/rJ/sVENGQHB1zScXDzvkz9u2Hkh+DR/0Ix3XYGoUH3hq0hiWHI2w
         q37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477257; x=1798082057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
        b=d2CtcEEokSwZGq2oJQTT+5FYz2QBbiLf55svjvAlc6NP/wXkxsQmF9r9O1mVg0bAem
         UrlK8pu1EVvcikYRuXiPy/YHVhEXiakA1Dn3lIz3U5+q+29N7mxdCDis3iL/kPn4Og9L
         WNxb5oIU+BuQMMW5+cRJeZZmGiz7wMZ49qMZAdzaKajTdsQ2bLkzz2SGk421/Bm/hBqQ
         xz6StfxBQh7KpThNj8sfUA+xBTk0wdE/Dwr3cn0NynAkZAZYa44+XVOTdYD4u8ZPSzP+
         iBmtS9u8g5iraWi41kMWLXS1DoT96+Z2ee0YEh2s1DVSOubm6rX2Q5PC0MG2dBeeZ6NQ
         2KzA==
X-Forwarded-Encrypted: i=1; AL+hErGOgGmtvitBv1Otm97fm+SaNf57JQ8Dz6wDOjdj0g3cdqGxGPkGqTuHPesfCu6J8YUFWgR3g98EGzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uExuw902qw611+XrZYclUEavoICseFX92xLHYUlCl3cTdetj4iT
	TJUxgZbuAy4HVTL3NgHgmiWbZiKqnmSXWMPCWUi0ytycKUIJ20/r34Og
X-Gm-Gg: AZFdTZfQ3wltcivw21yPRAbtur4ouv30L8p5K6tGU0KfJphY1f5ff05IVBjzTazPsGD
	pkTKCDrilo+L/GgEQA2vYZmw8YkzivkWuXC1suePNlmmCJkI3MdgQ79ZRaiwN40ncyQnXVSN3v8
	MRsIkRs4+YyZRQMSoJxa85ibGlUT7oGz3vriwir2nmoUHNte8s80V5QmALzT7V+ap4WwqcmQEUC
	tKz0Czq9ssyYa9swqbPTFI08pbx/GRzRk6/CGUToZFTevm98JsZ/mEIGizVCo1SojMFnrXPvI2u
	8u0EjAnu+UVhpCXed8qJiTDGdp17lqhLqE6h8vPqvzRke2UFlIp8xlp9PvNvpw/BWmsgYPFV2vB
	6EdrAanEFaP7aQcSNQK8ftPN996pGmIXGeH9kuD0JqTO2XmOY+5mamSF3gij1D0vroApIv0AEl0
	W7TUDD28kxHBJyA5FTwWQoMyJfz7IrOKJmwh28nymSimy4T9qSzRxaQxvRfpaw/DYNlwxc/th4U
	FV1fcWJu0pBtdTF0cQdH9saa+W7sESvOAU8GyqKu1m5fooz+bOKxBYdBobxaY+BRfqSXyxhwkYf
	pGnaXypgEpdtgM5ee9lGqMrOU5TXXsm18kmBAJDs7lAlSmtkU24Brc1ADCGYtYNzRSRY80ki
X-Received: by 2002:a05:7300:50d:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-38a72619f7bmr497383eec.23.1797477257284;
        Wed, 16 Dec 2026 19:14:17 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm4350378eec.23.2026.12.16.19.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:14:17 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH 0/3] docs: translations: pt_BR: improve formatting and wording
Date: Thu, 17 Dec 2026 00:14:02 -0300
Message-ID: <20261217031405.39730-1-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series wraps long lines in five guides, uses sentence case in
Brazilian Portuguese headings and restores two missing negations in
the backporting guide.

Lucas Adryell Ramalho (3):
  docs: translations: pt_BR: wrap long lines at 80 columns
  docs: translations: pt_BR: use sentence case in headings
  docs: translations: pt_BR: fix missing negations in backporting.rst

 .../pt_BR/admin-guide/LSM/index.rst           |   2 +-
 .../pt_BR/admin-guide/bootconfig.rst          | 177 ++++----
 .../pt_BR/admin-guide/perf-security.rst       | 225 ++++++-----
 Documentation/translations/pt_BR/index.rst    |   2 +-
 .../translations/pt_BR/process/2.Process.rst  |   6 +-
 .../translations/pt_BR/process/4.Coding.rst   |   8 +-
 .../pt_BR/process/adding-syscalls.rst         |  36 +-
 .../pt_BR/process/applying-patches.rst        |   4 +-
 .../pt_BR/process/backporting.rst             |  12 +-
 .../pt_BR/process/botching-up-ioctls.rst      |   8 +-
 .../translations/pt_BR/process/changes.rst    |  10 +-
 .../code-of-conduct-interpretation.rst        |   4 +-
 .../pt_BR/process/code-of-conduct.rst         |   6 +-
 .../pt_BR/process/coding-assistants.rst       |   4 +-
 .../process/contribution-maturity-model.rst   |   2 +-
 .../pt_BR/process/debugging/index.rst         |   2 +-
 .../translations/pt_BR/process/deprecated.rst |   2 +-
 .../pt_BR/process/development-process.rst     |   2 +-
 .../pt_BR/process/email-clients.rst           |   2 +-
 .../process/embargoed-hardware-issues.rst     |   2 +-
 .../translations/pt_BR/process/howto.rst      |   6 +-
 .../pt_BR/process/kernel-docs.rst             |   6 +-
 .../pt_BR/process/kernel-driver-statement.rst |   4 +-
 .../process/kernel-enforcement-statement.rst  |   2 +-
 .../pt_BR/process/license-rules.rst           |   2 +-
 .../pt_BR/process/maintainer-kvm-x86.rst      |  16 +-
 .../pt_BR/process/maintainer-netdev.rst       |   6 +-
 .../process/maintainer-soc-clean-dts.rst      |   6 +-
 .../pt_BR/process/maintainer-soc.rst          |  18 +-
 .../pt_BR/process/maintainer-tip.rst          | 311 +++++++-------
 .../pt_BR/process/management-style.rst        | 263 ++++++------
 .../pt_BR/process/submitting-patches.rst      | 378 +++++++++---------
 32 files changed, 796 insertions(+), 738 deletions(-)

-- 
2.47.3

