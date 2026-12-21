Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867100;
	b=bDsyKCffA3OD7aPJhzHE645uw/AWSVUJeG5/01tzQsoPIWgM+kUJLh85RkS8jeFzTLo1
	 dCDg5csHVCAAHwZgfsAGeO9CjEV5kDEoehmj7nJkehvK2ToHbhcHb1Q9F6l4+rutC7Fvo
	 zfZ9eES6nCgCEidO09y9zCNp4reT0M6Ygm37Gp5WwXLT7gvKdwvT6v7Ga+qIswB2ftRhj
	 57kOppuIxtUP1ODmyA3vlYBZ2ZXy9Uxg988KtyJLu4SRj1eS4OrPZ81YHM5g1YPdLcSkg
	 jSp26hE/KE7DS7FTCQ5DSw5gBd66HEi1pon55h+LCIqxAhkaZR4mTBsUwXoEWWf4kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867100;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
	b=y+SnXpaa00U45PwFFPmcu7gKXwrKbModbd6qaWMtW8m1IZUFoxtKgpKnLM7oDU6k6KPm
	 D2Wykxl0w01Q8ixHfFjoW7VmDLOgDGprecEj9r+AkXtPC4kftGX++P8dYJUnmwmCrFRVi
	 zLWhg5Us1Z9omIqfHqDTX/glzN2u0K1ZRliWOE/yGEubRDRntNU0e/liDT8kySHiVZzxe
	 FwsWzhPFmUdOm99bezhvc3pokK4tbUyYqhzjjjIweRpiNuiorqdU32xbE9IsrhqNvBhg9
	 RywJXwWMmA3USLX0atiI1b9nT4fvNeu3qMpQ0EQvatiOAWGMRS2oaS+TeB9PhMYhBQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CCD606A334
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CCD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so33372315e9.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:31:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867099; x=1798471899;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
        b=ZdK476rXQCHd4ehNWFgJIE4O6+dZiqfse4p2y+dj1uxC0o+Y7ZrgQ/rXaM2fqQHTbT
         sMed43lEm5HLDkuEqzO+Bo8E65/di1ynx5Kdc53B3AWnD/L5BPmWouATRFbSyosVQsu0
         Sg9UvVMOX5TgWJCcaU26KKgBHB2MKOjVHZW/QMSIyo5CU0IgWIij/rGMufMVsN37X6el
         uz0ZxhFTrVYXvHJ6U+VOSx5vMfYyNI3y1VvjKo9ez0HMbRUzhvt4YZK3Oo1I72kmCXXK
         eAQ93X9SKE3i4N10yDeTQx+E30ESNn1gpNxvSVrG/MY6cH2wRnumUE/Awn9LVq6rJFnG
         2jWA==
X-Forwarded-Encrypted: i=1; AL+hErF4FrxHMsGIKuD3fEARlACkTwQGTN6LIxmXVVzDTvinSFOBlwC6HK926Sl1iAo02Ysk7XvSwZu5moE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfic5+oOqxaXJ1rE7H4UrpTKNaM8PW2JSbM6jEiHnoIFmX4VNm
	qpkRvOQGaXrjh2t9SXZo2Anre9L7XHJ+3zpbTVVDBbtJLmXiIWncMkWx
X-Gm-Gg: AZFdTZe0y94GbAtpqjcYoe0FHvUtJ0T2O0bUbVbzntv6utz51LyYRqVuFtpx8fU9JXd
	MmN3nF+uT3Oyij4Xb0aRP+xjAVJfrQoC1jEv15SV9bVideHMYOsZFWQB1JhnVX+RFlJARXDXEuh
	EmVbnPQ6fz3ST2pVjIsbhnkQbZletv05/JPrfPP4bbMkXTeTbFPFrDfe7oGO20EV5SQH20UBf/1
	lxTdH+8y9V4h7G7SQttQn+NRmG2ZqXcfaz91APeVXViUzs2/zjqtsDxNClVKMXeD2L2k1ViTW+N
	DWtZaejJXuWm7C7/j5CWCuceFt0eKyFFKcXRAnvMiHxqSPnnahWuXpNvgQsEZ4imeWHtPGm/0q2
	iZemfut1zUn6ced6DB377aKXLsv6ct5kvodka/r1gBJJIDTYygMtEuB23FSFRm1WfkQm3CkdzQR
	8mE2eP60gWQ0CyXsRUVOEuXm5cJD9NpFuOATJKm8rbgSlm5hjN9FWm2gcoKBmhC7EkCPLXag2LF
	36oroJKzdzE0uzoNE5FxJhgwoBN9jrruLHryCNhqyDMvWPBl/mggvC498L6MbEsnAh+CBALlnPI
	6ygIqLZH1UCMcXpz8okxpRKbwrLUsNDaXZ1O7KCcUUg7jL7JBjKfhJ0fc4zwjRHg/wIfbncVVkJ
	lzjVoPqjD1uVzsORCwC5CoTPo5BrfRHxXRI//0IY38C3FxmBvLArG9/nGlrmxPyFpmK0TjkZ1Lh
	5HE1zHSVZ0FvwKR3wh6VjDiw==
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcc482724mr18598735e9.15.1797867098554;
        Mon, 21 Dec 2026 07:31:38 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:37 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	ismail@ismailbahloul.com
Subject: [PATCH v10 0/8] ALSA: usb: RME Babyface Pro (proprietary mode) driver
Date: Mon, 21 Dec 2026 16:31:28 +0100
Message-ID: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALSA: usb: add a driver for the RME Babyface Pro / Pro FS in its
proprietary USB mode, as a standalone driver modelled on the
interrupt-streaming design of snd-usb-caiaq: PCM streaming on the
interrupt endpoints of interface 5, the cached-state mixer surface,
the front-panel poll and the hardware DSP EQ.

v10 is the v9 series re-cut patch by patch for the v9 review.  The
fixes reported there are folded into the patch that owns the code,
so each intermediate state is the v10 code for that patch, not a
v9 state with a fix-up patch on top:

* core (1): a URB refused with -EPERM by a racing kill is the stop,
  not a stream error; a failed probe returns interface 5 to alt 0;
  include guard; the 128/256-frame periods split into two URBs with
  one and a half periods in flight; the handlers copy at the
  hardware pointer without reading the application's position.
* masters and crosspoints (2): one bf_master_write() helper for
  the four master registers, and a failed write puts the cached
  level back; file-local helpers are static and their prototypes
  are gone; the cached controls' get callbacks take the mutex; the
  cross-register clear is dropped (the crosspoint write already
  sets those registers); the crosspoint controls are named with
  their destination ("PB1 to AN1/2 Playback Volume").
* preamp (3), routing flags (4): the get callbacks take the mutex;
  DIM step 0 stays muted; DIM goes through bf_master_write(), so
  the resume replay applies it from the first master write; there
  is no stereo-split control (it changed nothing in the hardware:
  TotalMix FX writes nothing for a split either).
* suspend/resume (5): the masters are replayed with DIM applied
  and without the cross-register clear after the crosspoints.
* front panel (6): byte2 with bit 7 is the OUT counter, also past
  0x9f, never an IN position; SET toggles 48V in IN mode only; a
  SELECT release, an IN-pair switch or an output switch in the
  same poll as a wheel click drops the click; the wheel and SET
  helpers lock before reading the selection and the MIX enter/exit
  writes go under the mutex; the OUT resync tests the dimmed level
  against the 8-bit floor; the fast-poll and alsactl-restore
  windows cannot reopen after a 32-bit jiffies wrap; the urb_split
  test knob is gone (it is in no patch of this series); the "Front
  Panel Button" control is enumerated (None/IN/SET/MIX/OUT/SELECT/
  DIM); "Front Panel Selection" writes in the re-probe restore
  window fail with -EAGAIN instead of being silently dropped.
* DSP EQ (7): no left shift of a negative value in bf_exp2(); the
  cascaded shared gain saturates; 0 Hz is an inactive band and a
  band past Nyquist at 32 kHz is held below it; a failed EQ upload
  after a rate change is retried at the next hw_params instead of
  failing a stream that has already been re-pointed;
  bf_eq_band_words() is static.
* documentation (8): the design doc with the review corrections
  (caiaq, the class-compliant mixer quirk, PipeWire versus usbfs,
  the URB sizing, the hardware-pointer copies, the OUT wheel) and
  the MAINTAINERS file pattern for it.  Disconnect sets ->shutdown
  under the mutex throughout (patches 1-4 and 7).

Previous version: https://lore.kernel.org/r/20261209172901.61994-1-ismail@ismailbahloul.com/

Testing:

* Hardware, Babyface Pro FS unit (firmware 322), module built
  from the final series state against the running kernel's
  headers: tools/kernel/regress.sh --dur 1 --mixer-restore
  --disconnect-test passes 41/41 (full-duplex sweep, 9 rates x
  4 periods, no xruns; runtime period renegotiation; start/stop
  stress; mixer cache restore across unbind/rebind; disconnect
  mid-stream and rebind). 21 Dec 2026.
* Each patch of the series checked out in turn and built
  in-tree on the base commit (x86_64 defconfig,
  CONFIG_SND_USB_BABYFACE_PRO=m, clang, W=1): clean, no
  warnings. The seven code states also compile clean with W=1
  as external modules. Sparse is clean on the final state, and
  the final state builds for i386.
* The series applies cleanly with git am on the base commit,
  and the resulting babyfacepro.c/.h/-ctl.c are byte-identical
  to the development-tree code they were cut from.
* scripts/checkpatch.pl --strict: clean except the known false
  positives noted in patch 7 ('ang', BIT()) and patch 2's
  MAINTAINERS warning, which is series context (the entry is in
  patch 1). The documentation was not rendered (no sphinx on
  the test machine).

Not exercised on hardware in this run: S3 suspend/resume and
the front-panel gestures (wheel, SET, SELECT), which keep their
v9 validation from the development tree.

The resulting code is the development tree's final state; the
v10 changes above are folded into the patches that own them, so
the hardware run covers the series as sent.

Ismaïl Bahloul (8):
  ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)
  ALSA: usb: babyfacepro: add output masters and crosspoint routing
  ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim
  ALSA: usb: babyfacepro: add routing flags and varispeed pitch
  ALSA: usb: babyfacepro: add S3 suspend/resume
  ALSA: usb: babyfacepro: add the front-panel poll and controls
  ALSA: usb: babyfacepro: add the hardware DSP EQ
  Documentation: sound: add the Babyface Pro proprietary-mode design doc

 Documentation/sound/cards/babyface-pro.rst |  228 ++
 Documentation/sound/cards/index.rst        |    1 +
 MAINTAINERS                                |    7 +
 sound/usb/Kconfig                          |   17 +
 sound/usb/Makefile                         |    2 +-
 sound/usb/babyfacepro/Makefile             |    4 +
 sound/usb/babyfacepro/babyfacepro-ctl.c    | 4102 ++++++++++++++++++++
 sound/usb/babyfacepro/babyfacepro.c        | 2085 ++++++++++
 sound/usb/babyfacepro/babyfacepro.h        |  569 +++
 9 files changed, 7014 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst
 create mode 100644 sound/usb/babyfacepro/Makefile
 create mode 100644 sound/usb/babyfacepro/babyfacepro-ctl.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.h

base-commit: 07538242a33fe14b159cf484896eaca7558173a7
-- 
2.56.1

