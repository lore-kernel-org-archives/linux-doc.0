Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260980;
	b=kWfwWEP6DN6HeQTKQc1v7G9IwYEwXQWTVpjNMKC1mpeHFCGr4d9lOawLuwgL4Xo3ZSCM
	 OTzTAPCW/huHJjKjcMfoLlS89mfW9lClCzE6f7ItRP56QEY82wWcuW+xnyZeWwmCw6mWg
	 OVf3iNiBGKJDxOKZtxqYoN2dAKRMQy4wLIn8EhbgBYr3ns7ESiYd3ech2NhRob4l2Yy3i
	 kVASnH/gTRl+0vQPHLj9sd2r8JTkUjJQBkXKK61geKExARLwJseteOfhK8ridCjA7K/CA
	 MzMyMygGq3+9gNFiDKH+7jVjyakbGSlxYwnoU+w3hGq7Org8uYt7MKm3H0mMXmN9REg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
	b=YmEjjIWCy6o1mivDCSDYVojVR8aHgkvgOpqFl+ZroK3dcKD+r9Yr+S3p1prusDKm9SHZ
	 dHHSoXAgoBdNOUFrqBd1Ps0h2+RqFVC1cD1XTFpCIODirc0qxTKytNefr7Rz71YgV3R1s
	 Lrl/M9dCB5YM1sO41Ng+UsxeUc6i6Juz639+MDtOihVK7ebgRBy4Ew3TkhmIId7Z7isUs
	 sRgl+laRKfCSymuTpbmKgmCOdX6hPSZCX2z54la2+fXxS9KAksdvxgKjAc7zlxDbJPEaS
	 KNcgFhaS40GHI2TcRIZicz4kMdDLBNXzOl2jn6EazPTvHHv0yDKpYCx/COUMERRpn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n+jlTDB6;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C7C606A32E
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C7C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n+jlTDB6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso75168f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260978; x=1797865778; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
        b=n+jlTDB6ICfXDOTBPVhPIdwhoaEcXNKB7abIa1ukr5grgSSxLkSkl6sXbeyANzEP9d
         4757TUSx1EQqoyZU6ksyQaAkpzYWigT6CGympk+2TsMA+aFGrjSomaKf1Uhext57nRGB
         /+vzD8R8dlJMCQMta5yBF/WVmk9cRzKFwIZMw6mKnVbieQTx6IemWSe3RkGRRn4+2LDk
         l8UaRNJAgVaEiSOu377cUB0/Z+ojqIUKGyha3owPL0kEGEzKLJ1WPzh6DYQa5Owb4IZk
         TmGMKd8YChascZDMOEDG8rX6p87FIb8JL030s9ayr8EnVsetsN27TJF4NbTBeVLDMSY1
         nMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260978; x=1797865778;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
        b=mnsSGtTRFutO/I7GqVHEyf41RvaOgUOmFRN7uz2I38UwhEi8z2ZRBe7GqYTXBLHNS0
         1K2f9TtDtEXE8B6i+UutoBmpaVy0/F85AqJKf7Y8OTr01dHJ3yICJt8xROfccOlE19fi
         dfOg6zg75p2B2xR9cKUuaKeQRgZWn8LCCLNv476OXuwQYMjCU9RL2b2tsgZACXrYP0tW
         xEDQ2/rr7dX9F/h419YMsKuIAMOHlhkrSS1eYnvrh8i5WVLXaudNq44VTIzOss+tmWTy
         ADfujYODXLp7Vf1pb8RyC5NZmctunSKDn2tq4d9bRgjjzKcKewqn3qPdbmhygdKz0PEg
         w9IA==
X-Forwarded-Encrypted: i=1; AL+hErGvU1Od2pqLy1tHih0NpUZiJcuVpPffhBSmz0W0ZMtGU27Yueg9F+ZprpeFbhPOzAsgIy8ndHGaF5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2vWEi30KmB504TX9VZmh9YehmgX1NmQ47jy3uiC9uRdGpxE6C
	hjKWflPFp4tuRf2yeJ0m8JU2KdqKjTBXWTuHjCxrGKKmHDZJSq/a+iaQZWkAYwJ2sTA=
X-Gm-Gg: AZFdTZeJ7+VzMnUm3E1Zr/UDBYML2vp42Dbq4hsfmbB0Wvny0lE252q9keChpJXLJe8
	5pF5ogf/uW2qr3uxvculRcc1zwiY6M+RDMXNDg/cuahiU7Y9ukzgRCweps67QFeQuvrSw8W0uy0
	+2XR8CBwPPRtMc4lH7PCbRwWN+U74cCeD5nJGUM1TTv2Cb1iP2VRvtUMij+izIy6fg2HsE8Qb1D
	nx1ZhYSKPysTuxefORB2X6eGO5eWMcG5LFP+p//3FB5Z4zV+SW4QDOUkwtb2hNoidYvPIdxlQ2Y
	HzG4/9d/YViQY+Lwf5oge3zIqgOx7/3fQTimcQVBR+dbMVQwgYjmN2vne/WzRHvTK8XK5qyn5Ch
	OFM6JDM+/LsQ9RJrEa2W0sO5UGZoqEOq4/B6kKgvpjw+wO0rhy6R8ahpT4v+KHelQ1hN/WhuKlo
	Ryrbf1Xk67mIwvc2TC/9k2yvLgfkwHA7lMVgnaRWNTfMR+3kxquPCzhVeHTZFCwN0wXFXAz5c4p
	/C6YgKEz+tfakv9dzOOFGdYbajhDr8aOJu4RsV9a7uL0td6y9Z0agSvQtCOzV2p1n92mED1zpTF
	ey1OGn1YhtYjahx6SwpKN9ABevrs+06kLAtVVgdxR4qGi4XwUC8B/ELni8FP1pxKB/YtitHo/Lp
	KlCRkSvWhubC/lFEnBMeLHYgQkGUq+lfF
X-Received: by 2002:a5d:5d0b:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e8a4ee7e84mr675247f8f.1.1797260978442;
        Mon, 14 Dec 2026 07:09:38 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:38 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v4 0/5] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Mon, 14 Dec 2026 19:09:29 +0400
Message-Id: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XP3YrCMBAF4FeRXO9IJj+l2SvfQ7zIz3TNUmpJa
 lCk725qL3RZenngzHeYB8uUImX2vXuwRCXmeBlqUF875s92+CGIoWYmuGiQo4bRW6PlDXoq1EM
 iGqzrCSxZ2zaShNaO1eMxURdvL/h4WnO+ul/y06ItjXPM0yXdX8sFl946gpJvjRQEBGtaE4TmO
 lh16Po4jpT2A01smSniDQluNiEBHLznSqIzqlX+PyQ/IMRNSFZId/X34L0Lwf2F5nl+AvuJXTB
 iAQAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6090; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wxrfLXw4KSuQLo+FkJHuGPxnH4sdyqpo/mlDGlIzCwM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK377Hnt1MbrrHoLlFY3tE0u8HRKvdhr0PTcLqmZY
 /0Nm6+CHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx12m2G/95XhaIUXRVPBramFz3+YX4lTObjB8/U7Urdn65t2uT01pPhn23BFN5
 ZkxrrXR36NvVqzdLT3l2Wckr4XeK7M0zr+evucAIA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The pca953x-family expanders only interrupt when an input changes, so
the driver's emulation of level-triggered interrupts misses a level that
is still active once its handler has run, or once its consumer enables
it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
USB PD controller goes through a TCA6416, this loses messages in most
USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
thread, the driver stops getting interrupts altogether after a burst
of USB PD messages.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Patches 2-4 are the fixes, all
candidates for stable as one batch, and patch 5 documents what the
emulation can and cannot do.

The rescan in patch 2 is deliberately uncapped: a consumer that returns
IRQ_HANDLED with its line still active storms on a level-sensitive
interrupt controller as well, and a cap would drop a level that is still
active.

Known limitations: an expander nested behind another one re-checks its
levels only when it handles its own interrupt, not on enable or resume;
one sharing its parent interrupt with another that keeps it disabled
handles its active levels once on resume; and a level-triggered wakeup
interrupt enabled only after the expander has suspended does not abort
the suspend. Of the boards in linux-next, only TQ's MBLS1028A and MBa8Mx
have a level-triggered interrupt (from an Ethernet PHY, which clears it
in its handler) on an expander sharing its parent interrupt, and only two
Facebook BMCs (ventura2 and rainiera6) nest expanders, with nothing
taking an interrupt from a nested one.

Tested on Flipper One boards:
- With the FUSB302 interrupt going through a TCA6416: Ping floods from
  another board at either power role, and suspend to RAM woken by a
  single Ping and under a Ping flood.
- With the interrupt of an HD3SS3220 Type-C controller going through a
  PCAL6416A as level-triggered [1]: 6800 attach and detach cycles driven
  by another board left no interrupt unhandled, where the driver without
  this series left one in 3100.
Hibernation is untested.

[1] https://lore.kernel.org/r/20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v4:
- Redesign the re-checks without the per-chip state they needed, and drop
  the patch splitting the IRQ handler and bus sync into helpers (Andy)
- Patches 3 and 4: no longer lose a re-check to the order of line setup
  or resume, or a record of active levels to a sibling sharing the
  interrupt, as there is no such state left (Sashiko)
- Patch 4: abort the suspend for an active wakeup line that its consumer
  has disabled, as an armed wakeup interrupt would on a level-sensitive
  interrupt controller (Sashiko)
- Patch 1: restore the registers in a helper, plus a comment and style
  fix (Andy)
- Shorten the commit messages (Andy)
- Link to v3: https://patch.msgid.link/20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net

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
Alexey Charkov (5):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Re-check level-triggered lines after their handlers
      gpio: pca953x: Re-check level-triggered lines when enabled
      gpio: pca953x: Abort suspend for an active level-triggered wakeup line
      Documentation: gpio: pca953x: Describe level-triggered interrupts

 Documentation/driver-api/gpio/pca953x.rst |  24 ++++++
 drivers/gpio/gpio-pca953x.c               | 139 +++++++++++++++++++++++++-----
 2 files changed, 143 insertions(+), 20 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

