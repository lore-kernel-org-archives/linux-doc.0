Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893137;
	b=fKBO/uIj69X9Pi4m+85GFeD2KUbyO6/GA6Ol2/UYJRTmow83TRBdjWFmhBTFGlZGK9IZ
	 irprhmC80rKDrtf3C20e/3J42ez4qIllO27O1Hr7DVunLh68cAlL3PutqKa2gTl7xyyOi
	 gWRSG/Dubd/vAhv+rmC+QGnCEkM+6guly6JQi/Zv0rE0OgTIRcQaUB0CInWelyRA9HB5Y
	 Mw/oVGSUMCgRTl2OsgTew7GvK3oWZBsx2gfVeW4vMSniuWXAEDS6TBoCyTiwqmWANZq9a
	 4M22xfSh/MOL7PTTfrzAsEsw90eaBBfhpM+89xSlfVIr3f+t3/zZ3nbRcT3nT5BjQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
	b=iBofx7sEiWAo+iOA9kLcw90M58gxIIq8MiS+aHoTxePJh+OZV0TkvHmN6djN1p7/OI3f
	 tDdAFHn/XUaPPieyggIxMKwhxysnmh+WitAckXkrujuXb65uX1hqZi8zTchxhWI8Q1jjF
	 VvSF2rw7a8kUc+24WlwCKqhKMJNdcH8GY2UNzrW6fj4W2xaaJGr/zqaUtXZ+yz4wVtWPN
	 CkXrljWs9mzgrKUVxMQLDWxLS0joEJsN+USuqYN1sVDr0zB38JF/UraCJaQYJo4fx9Llw
	 ZLquKYH7fRfVAdrCeeoIN2To+AbFM99v76csYAMqRYHP67g3RHZ+ao8UboctT5xfE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0VOXt2;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89050606A333
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 22:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89050606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0VOXt2
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so395734eec.1
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893137; x=1798497937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
        b=fI0VOXt2EbpB89+0D9DrHXZFxFx/cEf4WELFtYOXTIF8p2ERWYbAT6YbnTfTq6ZahB
         glapVVnQ+KkGCNSLayWSQrA/ZHN35c9kUGyAlrlIcZSQZn6WmdolhVNLfEKnGTp67dJF
         E5aafW98hS4hWgy6diNtIqu32aOZjqqrvIZkiLr93J1BPBtjjReS1bho+0nm9J7U9lMq
         ULofJ/VPruM4XJF9avaSIYiaEV7ciISKWhDrsRo1PZ/KL48KFYfsmTylkGcyrJrKHtmb
         2m++V5ffdzKj/Io9nWt1Fu1z48RQMCTE70xNzV1e1U21AYeneTcxP3WlSj7nhPMaChAs
         /Tew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893137; x=1798497937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
        b=uzWn0QY0uzSNPsZhAqk8mm7zUIFUSQ8i1y8YPj/3lLCtzaasNYr4pHnXzd0J+Cxgqa
         9SFDnb4/3q5rMyDnn21h1RtywlLZXpPLpUxmonqKipdkIu2dtjmU1ZwTsYlm43E1WHrK
         v9FWLn3k2KOOklcrJds4xPxA5sSMEAvcSjbTH3TyG/UA3IjinIM1vNifUwrNkQRaF8Ii
         kEQaSb7EiSxlqf/kThh3OkgBQrdQDLJ+aaMQ0B0TtKC3iOIt1AgHdy6OTRTU2kGaOkqj
         zUm7O3KqrvmMrYtl+Cp6XnGJ3Poz5NSlaV8YcPNzwpCfeVUOK9MNthPUIYL0itTGso3E
         Owcg==
X-Forwarded-Encrypted: i=1; AL+hErEQFPrO4VGl+zahQIM2vw5reRjKQ8x95T/o/fyvaR9vJAoKTNZCYM0XCySCYF4WYmfd+57HGQD4wo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPKPHC31pCkr0AMlS/MgExa+Y43g3bRutZjEszAgpOfu79PxgC
	668SvhYb7yiYanPYngWIrMuS4zzONPFQNoj8XAqYa1Z5K/4nNh0Tkt2D2mNcfg==
X-Gm-Gg: AZFdTZdS6D5pH7ujm017XH2F1wgu4cZYK8xrBLuQ8VEqK4ExgcV4eysUzOUiKB2sAlh
	O8TooQU3BUaNRmx66Kd9BOi+QPH0r2MbcBNDfMuMFsUiQdavNuqermNNqHZO+CuQNLmLWT8BVIp
	K1j/XFFhdGo75IJl7g/q9xDE86WBUNDvNGi9Ovw1uZEtwvOV6mrSsx6pGMUjprR41Sm39eCSYa6
	GR0bRI4GWJnO2ow7Yw3jaEe1Ilg4qomZlcNkO9TXpH7aUd4l5qyDayxyL784K/dOGkwFA3F3vRS
	vo/2G2EomuwooxZ7n3ewagx9q0CudjBIHgtH+g6npfi7wPPsSCbUF6oO9BFMtGjkhuiOxVfClZw
	2tOlpe5Ie5MjqDk9+ePiovFQmEp10y/tuFvOrX2aVMb8zEuq82ZSB4bRM8I23ofazffGC/RMVIA
	6HIDyamDgh37JVbGuataiSIxgieHKVNFr+Q1ie/605LVIcLtm21T9Xz5AUxtzYe89/1ZlkvXQOC
	g6erOSsoBHalG5hVSSpLX5X/0+o895MdWADuZr24fXMS7jQxIA3A63KZSISEvOLuBuKN5a4SHP6
	874Z2afIJAFDwtT/fy5neLllNaPyOpQ/H4DyIXJZtxXycfj6qTatndd8c/KKTHcGQ9UcrfUv
X-Received: by 2002:a05:7301:2f9b:b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38b27894a29mr6437eec.16.1797893136437;
        Mon, 21 Dec 2026 14:45:36 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29789595eec.12.2026.12.21.14.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:45:35 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: danielmaraboo@gmail.com,
	corbet@lwn.net
Cc: rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH v2 0/3] docs: translations: pt_BR: improve formatting and wording
Date: Mon, 21 Dec 2026 19:45:18 -0300
Message-ID: <cover.1797880598.git.lucasadramalho@gmail.com>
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

Changes in v2:
- Keep the bootconfig command line, the output of id and the example
  commit subject on one line each, as Daniel suggested in his review
  of patch 1/3.
- No changes to patches 2/3 and 3/3.

Review of v1:
https://lore.kernel.org/r/CAMAsx6cAzRaY1xU+PWq1KC6+xkrZa3NaFEGBe_D-a=fudUU2Gg@mail.gmail.com

Lucas Adryell Ramalho (3):
  docs: translations: pt_BR: wrap long lines at 80 columns
  docs: translations: pt_BR: use sentence case in headings
  docs: translations: pt_BR: fix missing negations in backporting.rst

 .../pt_BR/admin-guide/LSM/index.rst           |   2 +-
 .../pt_BR/admin-guide/bootconfig.rst          | 172 ++++----
 .../pt_BR/admin-guide/perf-security.rst       | 221 +++++-----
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
 .../pt_BR/process/maintainer-tip.rst          | 308 +++++++-------
 .../pt_BR/process/management-style.rst        | 263 ++++++------
 .../pt_BR/process/submitting-patches.rst      | 378 +++++++++---------
 32 files changed, 788 insertions(+), 734 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.47.3

