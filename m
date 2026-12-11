Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978394;
	b=NBpM6EeKwmF+0OYYU8IeeYrqoYdgkWXTABB3EhLsB4lReDxOfyb5I1k2S2Q6h9Z8A9LN
	 8bCmJ9dpwvyFaF4o9eaYizWv3N4sLQNLgWLXCqxkbwql9MP8SE/hic6kdMgNtfQ+qtbkP
	 p4Nu1xH9XkyXKB3RD4zPzl+8EbPU9hrHkp5hdEDkITzWUqpexLlTPmO53xmbLpMyF+YMt
	 3i25AgFv71nllXg3mm8Q3KFxBgbTyMozFdE3codCFVU/dxfJxZU/Imj3jPS/svdhS4zmI
	 CQ3vVlQUMa2IYyn0E4IkCQxiOt0Jvf5qe2GkYserFH8nHfCXNfbAAhjQTNCy+napkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
	b=tierQ/DocrXjXQfyXcVEG3Sqtv/YinWxVnjrm6NTK6QowLHP1CIZl/tWGt43cD9B/NNy
	 RHgIBYDCxgvecH4fbOBpF6B6KF4KYKcOFVOySyIiflqi+JiVJWO0ClOYUTby7m7xThloK
	 BZOzfF/ou9v3GmKQIFlHnYs8JjLtHhd36+SY3+oODstHV2pa98T2mehoW8Ldrp7Tj2qeK
	 0OX2g3LkbXmnJVuenA50P5pNTRaSjR75YoMCa2jSfvVE045zK6GWh2yaWiaqrlDyzoAfo
	 +h07umV8EOj2ZU2pkuQXngSY13ylgBQya8zUZffmHCpKrCGYEVuPmhT+B9m0Jr5/oxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="mu/YR8wq";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06A2606A6AC
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06A2606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=mu/YR8wq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6589965e9.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978390; x=1797583190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
        b=mu/YR8wq6JkqGlpjGRaL7ETLz7lSS3NyFKeUS58PeZaqYRlrIWsMtgWg8dt/QH+R+e
         iWFW3yfv5dLPGLXeccvg4oqsiw5N4qXN8heRn8lZLITUmDdREP0w4WS2FYXbRq2ZYu6P
         889loCUBrkfajsLqVKgnutc1N16jLiGAisg4tx7r2U2igf+NuW4U10pvkzoz5d1AeE0M
         M7RzVCfFaNagBK/e+nng6Vx/wNJAmNWO9HUpc1XIJIdFVGzInIV1WhbPuhGci4NP/wIM
         7bD1wDATj/jVI3NnLqRujJ6lxD+aZm0qP/vd7oBN5SX+df/APPA/fCB4c6itVwJ5iH7F
         Qedg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978390; x=1797583190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
        b=LCVJcxk0KVmNYbpI1yG3shS2akRpCJ6LJZuGf9xwLtMAAQGg4vbQkGpe+UDq2o/6Rg
         wXgb83wBCymBoKjGL/7s5q5PozNLU6OIbZUwG9GYGVvdNFOGMkiDjMUsmBa/NpFBOnIE
         D6DVlbHOaEpJHJRgNvX+CtwW39P7MbCFpxZSOgMfzP9sFL1RaEHxEKUjwNR+g9ry3rvd
         nFA8IolEkmi5P4dAVHl0eCZZIRlYJ427K7tj3wuZPsi/XiDE6aiDr6u+sxAUer+74Ilp
         B5dZ1z1v/Ubpk57fVMSagqfk0vLydDjjvV6yg9GqTsbcoSAiUmdvJ1xHeGkenzwbfQm4
         TT0A==
X-Forwarded-Encrypted: i=1; AL+hErFlQpTXZq0uLMxKAs1fBeFBDW5bQGpc9upn8A9HoP4YS8aEY7WDLMVlvqrfYZskR3+6rnwEGnMtX4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z89tEgxe1FOQgG70XpifShhsSk1kpB4OxR/RgBC8tuacb7wGuub
	sklq3NBGmeY54MuQ4UiSpvjvRd7+4kJ6bf4yDzNZLxHvhtw9NRSP0CnakRBzzSX9WAc=
X-Gm-Gg: AZFdTZfFIVmn+Gm1sSdflj+o6sw5yTXemKDcHfRsiLRXrjtaqWTY9371CML5ohD++C2
	gQeMseEfJM8fNjlupDC0m80PqWwn+wFu3XmzDD6xe/KlipI3rtisWOT5eb8KNpywtDtp9oM13KL
	B0H0zpyyMeUNW3OXjTTFFUHyt365CzpGHwBsXX8/IUhzGQ+QBRLaZ1ZaVl7N582jAfqXho5qEei
	ymChkBQQkD6Fvbua46RFLFO9ZjJHjamhRy6PCniZHRh/BXHgq/e6zhzHplLAPNBoZlycJWKXfIA
	nDQh21w1w923WyMB5LT0URh40ZP34mfQzVwp00lEPcLfccN+rjeO7VQ1CMY45yQkADwTFwYujB5
	bnu6akC5QveXxH9HqZMVX3EBy63cRDCZtOznR2e3rspaqtz/FG6xvh10gofK+ncznSjv0k551Y/
	AHqxlcAXfJN6TBkvJwQyfFl3kKkWkZElIwnijHUKj1ZlTe7Vu1j7Yks/4DNCpixy97K69GvZBdY
	AWdpIKRa5Mthl2zEIcyBPSmPP52s/NmcLJnaNpeZWuCSIsKJtEUUCn0Qf3O89RBh2vxSldSqRW4
	P1l5yOcnqsgSnHoXtGbTAf3Hfqt/p33R4R3+bHTr+i1jrzeUV+38b6Pk3hLd/IQsVMBD8v/nfrv
	2VNF3kTFpNfuiegCf2CP0qXMd2umdmSM=
X-Received: by 2002:a05:600c:a013:b0:4bc:2e1b:ba05 with SMTP id 5b1f17b1804b1-4bc2e1bbc23mr10560685e9.20.1796978389602;
        Fri, 11 Dec 2026 00:39:49 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:49 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Fri, 11 Dec 2026 12:39:31 +0400
Message-Id: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBQFf4V07TV9EurK/zAuSrlITYNNiw2G8
 O/yWBgXLCc5Z2YiCaPDRC7FRCJml9yrX0CcCmI70z8QXLMw4ZSXjDIFwRqtxAgeM3qIiL2pPYJ
 BY6pSIFeqJss5RGzduIlv953Tu36iHVbbuuhcGl7xs5UzW3d7hAl6FMkMGBhd6YYrqhojr613I
 WA89ziQNZP5T8SpPhRxoGAtlYLVWlbS/ovmef4CeNGJEBkBAAA=
X-Change-ID: 20261015-pca953x-level-reenable-aeaa863e255b
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5700; i=alchark@flipper.net;
 h=from:subject:message-id; bh=s8Ugx8bHl+aN5+qKSjmC05Z4LXpF/txrmEufl8cGZSs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLbztTGyr6NOSmldDLxzsWSm/ybi26d4vf+CWz39zVc
 vYB6SezOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZhqYT5Ghk/Rs7ZcKPzEsu7/7ku1G9RyFjXLus24PmN/bGiDxBnV1bMYGe42Sa1
 t+vrMQsJsx1/LPM4bxYU/bi6t+segmN97NXhbMisA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The pca953x-family expanders only interrupt when an input changes, so
the driver's emulation of level-triggered interrupts misses a level that
is still active once its handler has run, or once its consumer enables
it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
USB PD controller goes through a TCA6416, this loses messages in most
USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
thread [1], the driver stops getting interrupts altogether after a burst
of USB PD messages.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Sashiko found it in review of v1,
which made it far easier to hit, and the rest of the series relies on
the fix.

Patch 2 splits the IRQ handler and bus sync into helpers to make the
following fixes more digestible. Patches 3-5 are the fixes themselves, all
candidates for stable as one batch. Patch 6 adds a brief doc paragraph on
what the emulated level-triggered interrupt logic can and cannot do on
these chips.

Note that the rescan in patch 3 is deliberately uncapped. A consumer that
returns IRQ_HANDLED with its line still active storms on any
level-sensitive interrupt controller as well, and a cap would drop a level
that is still active, with nothing to retry it for an expander nested
behind another one.

Deliberate limitations worth mentioning:
If an expander resumes while another one sharing its parent interrupt
still keeps it disabled, it handles its active levels once, and leaves
one still active after that to its next interrupt. A level-triggered
wakeup interrupt that its consumer enables only after the expander has
suspended does not abort the suspend, and is re-checked on resume. Of
the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
level-triggered interrupt (from an Ethernet PHY) on an expander sharing
its parent interrupt, and a PHY clears its interrupt in its handler.
Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
nothing there takes an interrupt from a nested one.

Tested on a Flipper One with the FUSB302 interrupt going through a
TCA6416: Ping floods from another board at either power role, suspend
to RAM woken by a single Ping and under a Ping flood, and USB PD
negotiation with an iPhone 17 Pro. With a 50ms delay added after each
nested handler to widen the window, v1 hangs in suspend under a Ping
flood, and v2 and v3 do not.

[1] https://lore.kernel.org/r/20261127-fusb302-getsourcecap-v2-0-6770eb1e7945@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v3:
- Refactored for clarity into several smaller fixes, each with a shorter
  commit message (Andy)
- New patch 6 documenting the emulation of level-triggered interrupts
  and its limits (Andy)
- Place the new bools in struct pca953x_chip next to wakeup_path, where
  they take up existing padding (Andy)
- Patch 1: enable the interrupt on resume only once the registers are
  synced, rather than disable it again after a failed sync, which left
  the IRQ thread a window to spin on unreadable inputs (Sashiko)
- Patches 3 and 4: have the IRQ thread clear a pending recheck as it
  reads the inputs, and not read them while the registers are
  cache-only, so that a recheck racing with suspend is no longer lost
  (Sashiko)
- Patch 4: hold off a recheck only while the expander itself is
  suspended, not while its interrupt is disabled, which another
  expander sharing it may do (Sashiko)
- Patch 4: wake the IRQ thread only after dropping i2c_lock (Sashiko)
- Patch 3: check a nested interrupt's descriptor under RCU before
  reading its state (Sashiko)
- Patch 5: abort a suspend only for levels that a last read finds still
  active, and forget them on the next suspend (Sashiko)
- Patch 5: check for active levels on suspend only, not on hibernation
- Note the limitations Sashiko raised on v2 that remain, and why
- Link to v2: https://patch.msgid.link/20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net

Changes in v2:
- New patch 1, fixing a deadlock between suspend and the IRQ thread,
  which v1 made easier to hit (Sashiko)
- Patch 2: read the inputs again in the handler itself rather than wake
  the IRQ thread, which would deadlock with suspend (Sashiko) and does
  nothing for an expander nested behind another one
- Patch 2: do not re-check a line switched to level triggering while
  it is disabled, as enabling it re-checks anyway (Sashiko)
- Patch 2: re-check on resume the lines enabled or left active over
  suspend, and abort the suspend for a wakeup line left active
- Rebased onto next-20261208
- Link to v1: https://patch.msgid.link/20261130-pca953x-level-reenable-v1-1-a989d2505da4@flipper.net

---
Alexey Charkov (6):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Split the IRQ handler and bus sync into helpers
      gpio: pca953x: Re-check level-triggered lines after their handlers
      gpio: pca953x: Re-check level-triggered lines when enabled
      gpio: pca953x: Abort suspend for an active level-triggered wakeup line
      Documentation: gpio: pca953x: Describe level-triggered interrupts

 Documentation/driver-api/gpio/pca953x.rst |  23 +++
 drivers/gpio/gpio-pca953x.c               | 248 +++++++++++++++++++++++++-----
 2 files changed, 229 insertions(+), 42 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

