Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496855;
	b=ozjO23PjdzUXIshYco6ZgRC30JIidGXgI/EQ4oYGUej55jSda6Gk1AEwlohGwbkQbwD6
	 lkE4RtgcW6lYUKHTvhyh5GN/S4XirIKVuaCNdHh3mRSulv2blbd2/JnaTQAwEHukIM7Cd
	 61m44dKpi+FjFAUT5S9KBXmA37V6KgeoCdPZBl/IribEhYGEW/X7FU/XmNtFU6v4r/Rsr
	 F0MpHP9aJsY/apHoLnyZN7JsKRMt3YRKKwLD3GhLxpofrDB6RI9bepu5o2Pvg/6o26JyM
	 8mlo7fLRkA4sxkBk6qvPjEihWEPQM6agYYmIzHPdQ+6+Ey0clHfo9NVgJYRiyDoMaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
	b=WyuwG7UjMgWXy+1TLqRFdMokaRm8Bjy0rT/T9FlRExnUPk0R+TJd6xAmcioMbaCiQWkv
	 M5+eZopNOFtwAmdWJK1H43CcJx6Ksk39iIoDvAbQXZfdNdxBztV4Ot14CbKU7/X+cKePr
	 bgUNLQvoeyFi14+8W8Hs9zmWMMkEPeRsKssSNC6cE3Vv0GhfK4ciEa96tFhSaRBXFdpXi
	 7lsUGtropAZpSt4UNciXvHuWgp2vKygi9fjrRwnaTxx486mzK8rbM/hVmZg43jovXd+ei
	 EdSKdgBtYO+rUHoWNVuLFoXm7DPHpVv1xZhd7REV/jGpxrUavjauBdV5I87OzejOp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/2IkIWw";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1A8606A6AA
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1A8606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/2IkIWw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4206965e9.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=k/2IkIWwF/T/57VUtymau/ZzTJ1ffx1mQuEvy1zplo8HGBcr8/3MNVfdjQhZJf/Ozm
         t/AXiG33WMcGhhikCwrht+NHOC7Z4fwort81v4D0qbUVTioeXq9eknSGa8/Ovlwa479S
         F64a1tYOX1kshc9dxhzYUoKc5lH9xt/P7LevHbFfUvx9moGqzav2T5cIDi/fMNCQVXGQ
         5A11ZRRl9T31XU+uuthOlUUPGgo2me8O91qUghRiBq4KMpRwntvHkZhdyHZ5HfL5uB2O
         Dbr/H0tVPzKjWZi1MExiQDKQ4o47HjMkouH/YjMkl/67vLOT/v/wQmHmZJU4eS9bJlza
         0bwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496854; x=1798101654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=IH4gNslY+RpsqHTqPBnWcCA2GCdTO97XXw0OBle0jHO3RcM4pchvTQAHItahzdbx+E
         CCE2doZ2UTOmA8Dha/KI71n9NnBMJaLcEHAtHVuwOBYyPQWz8N+1OjyjlBa2rMEhyqf4
         3mXvJrHwVgj6zpokQNuuegG1yvpvZKJ2Ro7jYZ/12y2xxGA+B5kDuzMhhHayASR/o7JB
         whb78M2TK/JRc3izWPXUhcFa+GYMwcojoRo2JztfXL5XjeHL4b+3rCTcPdpqghhPMVgY
         SiP9QK5hGywonG4x81S2TpOcocCnuG23WjVTc1QCKrAZle8yMrojw7jLLnIQQ60U6xGh
         a+2Q==
X-Forwarded-Encrypted: i=1; AL+hErFKlEDAWnQomdWZbhH83aOR5eQPPKaO0T9FD2+RnE4IqSDEGIpXwpkkEEFQuJ/aEK8ofUv2vSe+Ny8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtjoMpL6tKLqSykLPxWTdbq5KZTa5lm2a2lvZ8AI3n3kUJ8DS1
	O5Xqcj5HrO6RNyyPkdXDmv3Ddianlr+lGqKGoADZY6Z6Ln/ZAS29bBdd
X-Gm-Gg: AZFdTZfvXY6QmFo97uml/PtsUBSWo89eRygMhlb9HfU/j4z1Mfl3InMsZSZSu8lQW/d
	Gg/YrGO5SwSRUNp1dHNoYXb3w6pce//bK92nTKQmMwMryQEyPyS+/EQ96GE+mo8QPb2z+VTFKq0
	0YslFzK0iVTnRY8X4iZ7kPlDMAYXOsaO6JrNrfspPPxsjlfEzUCkLF+x4y6ToLzm8bgcPpFFKWx
	YwS5l/lqZXgTjecaFsxUDCCU6p6mZWdxxvb7H7ekhV/SAO1zREiMpmn6v52hHxFeCP7jZuwbgj8
	k9ON2jGWmTDvChM/bkIa0/jo/dHzj4bd81bL0/0kliCUa1v6dZ3VWCJEC9yZKViQY3H05iQGKlY
	j+QO4BRpjEvrLdnMlVmjYm7Keaoiu1IQ+VGNzLMGcqZM7YxTg9WBGTMyxc8rOpxBocMF6mP3LMU
	mqMn9im6keW01zM0TtHHQdhURze0/NTBVtXjijmPJ1LeySUtXGekifEc2PcTSj4ibC8TeOtjdGM
	4zmyOlodLOemRTmKB+0sIhJIyNeHVhqAq+VaKC9nEX/PzseQ4Su4Vl8Y/FfUtHvYm/EImBBY0kD
	Ey7nMLmiPAG9YlMTSQGuaRqhzmRlKvKPZxpL8+kqjwY8l3B6O51X6vncgJOlHj/bQNCjOLOQgVB
	Bwg==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754;
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com> <20261116002156.1027726-5-maximpedraza@gmail.com>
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

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
