Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416193;
	b=zGI2nbm38E/HeL2WzHLlb6bumSnQsxP40XZPSkJ4Mf+HUOzPmh0NUJXiVt4GUcEIUXMf
	 PfozUJI+Jnjyjh5aQeiCHqYrq5CBaT/7hHK8aJnhANYcjrfd7RtWsS1tXrVnXAp7X09gw
	 N/PPTwC548SQ88JjGNSKBV/jz/Cw3aps67mrN3xTT6jDhNUrFBDaHmWM/6rI55fhEUyM/
	 pQ+WRfhb+xrxd8WPTa11lqcJ3mnCMTH1DzDiMbmkTNLPnolREG/GauoqYI3ctnFd94hDE
	 pClzJI5CEDdcyRByyVjr9Gc+U6KcJ2hW9lFAdokXddstU+kngfrUAeYa+oBF1T/CtRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
	b=cQ5sUod1ZH2A3JHj81f48Uw4NAIMh9vPHq9Zrx4uigQzEo5NpdoKDQsI8jbEwZ2A3j/w
	 PKz6XrbzmsUnyFFeeW3x7+JxaLP55kcA6MvBdTxMwMjRdONaspRKTfnQEMOWwvmdtnAHb
	 7kzOJmQbW2UGfQ9F0Aa1kr4dBPi0is0SDYv+zPipFYC1AHpVgNG0DCf9ssw9FncHNVkgi
	 gM8j+BbAVKbz4Yggay2gOIBOSpfE55mXPnTsUKDwjek8cnsI+1J3DuJDUsuTfEHnakmLo
	 OVmsm0GheRJa5EWq0vKGG0LOGrk+JRv9qV8Nga3aboef7ysyrr4tfMxjqVvKFx1EL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/+CLix/";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66C6606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 00:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/+CLix/
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc686a79fcso335666a91.2
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 16:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416192; x=1799020992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
        b=L/+CLix/zExb/ReTBtyy4sC3fyHkOfLKTsPTXYZ54kljqsRRnJ2c98CEQtMtSr8q37
         xkvg68JbKTAfv0/3My6xevUB+g1fWjA3H7WeJQX+eAauN211cM6EzsEc6NXNwidvuZjt
         ZZYY/bUYlJKaOVq8jTWH+6RjlOIQ9Kx1HLvh+pvjBtw39fxr/HsOvrriOH33QDdOOYR2
         VL2LSWOWXHOcfq2d9ykYqVyL179UFDUu2nN5j2SywfWIVQhu5opeauFQZzDtS12DEmcm
         fRMHsMUz8pf/L9vbiI2J1oQFgIDHANK5YKJ5ByO9UcRiJCX81wn8LZBaSFqtToFiJy3K
         2MdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416192; x=1799020992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
        b=cKFtW9BZotr/ZzfljaJEmm+UgPSFCWMmFgHEmrAhOMOYu7n8YF1Bs5JfnIwhwotIAU
         08ig6XifjTSFrUgO2JTd24lRIq/TawOzZuqs+NGzZmIzr1N+0pr0NLH9NeD0qJCWmG1b
         mcSWtVB+icyk3Jr0C0MMval9+VI2FLZHU2wZsIeO8n+jDqMWzxGnMy+xxCPQjelVPDYd
         b877vO9mqesdJo5RprcjeGA1GtSlANM/LMOrEKiKm8/5Ytb7jymetcVUBHfgvtrc2gYB
         5F3TR4EMUxVazrh2l2S25Pvq8YHdADhiIMNGkPT4T66dH6kG6AMoRnZOt1VTHe5ylcrq
         A7jg==
X-Forwarded-Encrypted: i=1; AL+hErFsk3yFrqfSJCunusEFEJe5WYOdbelSw5+Uii6fm/vY1JekKvcFSBh1WdDNYHzccKIfROB3LLe92yA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEExk/zrn+y7q5UrdK6IE4MZyJ6aNPrdidix4N+/tqdY5zaEWZp
	Xl+It+03XL7nG7DfBlt8HsRd3Lx9b4gHWJDunCZeIqBTjzqIzBwWp7WH
X-Gm-Gg: AZFdTZeZl0x3F6nlz+bXj8792mTETvzQF1YEaXi6YcJN/eFnpa2+6AGQ0AYKfWjkWM4
	LRaD4YJhcOie20Afch8UJQXq64aC65ThtiiQ8giqeOSnNnAuxvJRiZeEPpA42FEgjL3oP7eQnNv
	DlokwqyHmopemoC4fHhNkHdpzBvra69KsGOhXzRv9kzb1dWrlWcuUso0RrT/lQmSwsgw67i7iVu
	/UPaOuzqjBPgBY5/E59vlouIvxkO4Bw+i5pG9o4WppmBxeA4GguZpxhwYSAHlKucSgTdy68P5+q
	Ucg7WYbBHSQKZif6T3nVaRmziAGXen1MKwM72JAJisWMyYIzXUbl3Oe9eetnn/1AsWUzEIRwTkM
	tscVM93ctc9XmG+PtxOPqvKnwtORNCu1LHkT6IkvuQNulI8uTAcY9+0ucN6wLIMXVabaA0ZM0E7
	r+l4OdcXxljg1AyPuKjPyWpyybAekHjLhsdJjFrGCzS9jxIo9+FcWhI3q8eZuquMpCkn68+1z6p
	4oDeX1aFRZHTjYTValq1Z1M5FKixFIgKMoN3/+6mfI/947lpDmXcNarDz/bpO5+OsMnJqsOH7QM
	BIK/1ANr/4T1bWvyewNaZqF09UzyEtUdC5uAtMScfYP7fEAKg0wQ9zpFybzULiw/MfaLgJql19h
	iJI+ghbG7J3WGzx1lNiAXZSO/9bRPfbe4m1T0fKo94/pu2ObDShAGrKpOs3GRZRMZkYiXqLitRA
	CIEith
X-Received: by 2002:a17:90b:4c92:b0:3b9:a80e:6c45 with SMTP id 98e67ed59e1d1-3bbbb9d8e2fmr24168324a91.5.1798416192003;
        Sun, 27 Dec 2026 16:03:12 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:10 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 0/7] docs/zh_TW: process: add translations of 7 more documents
Date: Mon, 28 Dec 2026 08:02:52 +0800
Message-ID: <20261228000300.3179771-1-chenyou910331@gmail.com>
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

This series adds zh_TW translations for seven more process/ documents
that had no Traditional Chinese version:

  - botching-up-ioctls.rst
  - adding-syscalls.rst
  - backporting.rst
  - debugging/userspace_debugging_guide.rst
  - debugging/driver_development_debugging_guide.rst
  - debugging/kgdb.rst
  - debugging/media_specific_debugging_guide.rst

Each patch also moves the new file from the TODOList into the toctree of
process/index.rst or process/debugging/index.rst, in the same position
as in the English index.

The series is based on Weijie's branch that combines my previous two
series ("resync translations with the English originals" and "add
translations of 13 documents"):

  https://github.com/kernel-zh/linux-zh-next/tree/yuan/combine-two-series-with-tweaks

since both indexes are touched there as well.

Cross references point to the zh_TW translations where they exist; links
to sections of documents that are not translated yet still point to the
English text.  Two places differ from the English original on purpose,
and the commit messages explain them:

  - The kernel-doc directives in driver_development_debugging_guide.rst
    and kgdb.rst are replaced by the names of the source files, as other
    translations do, so the same functions are not declared twice.
  - The DebugFS prerequisite in driver_development_debugging_guide.rst
    has unbalanced backquotes in the English text; the translation
    writes it as two literals.

While translating I noticed a few problems in the English originals.
The translations keep them as they are; I can send separate fixes if
that is welcome:

  - adding-syscalls.rst: "exeveat" should be "execveat".
  - backporting.rst: "-strategy=recursive" should be
    "--strategy=recursive".
  - debugging/userspace_debugging_guide.rst: "/sys/debug/kernel/"
    should be "/sys/kernel/debug/".
  - debugging/kgdb.rst: "drivers/8250.c" and "kernel/kgdb.c" no longer
    exist.

The maintainer handbooks under process/ (maintainer-soc.rst and friends)
are the last part of process/ and will follow separately.

Chen-Yu Yeh (7):
  docs/zh_TW: process: add botching-up-ioctls.rst translation
  docs/zh_TW: process: add adding-syscalls.rst translation
  docs/zh_TW: process: add backporting.rst translation
  docs/zh_TW: process: add userspace_debugging_guide.rst translation
  docs/zh_TW: process: add driver_development_debugging_guide.rst
    translation
  docs/zh_TW: process: add kgdb.rst translation
  docs/zh_TW: process: add media_specific_debugging_guide.rst
    translation

 .../zh_TW/process/adding-syscalls.rst         | 570 +++++++++++++
 .../zh_TW/process/backporting.rst             | 484 +++++++++++
 .../zh_TW/process/botching-up-ioctls.rst      | 187 +++++
 .../driver_development_debugging_guide.rst    | 213 +++++
 .../zh_TW/process/debugging/index.rst         |  23 +-
 .../zh_TW/process/debugging/kgdb.rst          | 792 ++++++++++++++++++
 .../media_specific_debugging_guide.rst        | 180 ++++
 .../debugging/userspace_debugging_guide.rst   | 260 ++++++
 .../translations/zh_TW/process/index.rst      |   9 +-
 9 files changed, 2700 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/adding-syscalls.rst
 create mode 100644 Documentation/translations/zh_TW/process/backporting.rst
 create mode 100644 Documentation/translations/zh_TW/process/botching-up-ioctls.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/kgdb.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst


base-commit: c6a423b512571a2fe82c376dc10bff016d30e038
-- 
2.43.0

