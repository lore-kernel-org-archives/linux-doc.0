Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215134;
	b=nXiPzpdTkWCgOYDc6dTr2Gapo9nm9lpwz6PrR2VzUKpyhYYK47z0lVgx+xRXJZcoORri
	 uShdI0LNRFBWpZsSEIv1dpT8zSRuwUYmk6MRIRF8upVxjigMUbXs+cIS5O/CrpbeG5fu2
	 P7HPVgF6TIyxxv9YSYgXUiIR1UZQ/csJBKQPXvi4DHPjLj1xMPN/1MD/ZJNpe4VDJqXia
	 fp6uv3i4Bbv+gu4L3TRLpRbMEpzSMLCU5iWR104Kl3C5mobZQJlgDfdKMVoeoDcVx5uTE
	 RHBXGytZNVZEx3mKBX3Myt/J5+DsUN8ydzsdoSkqEoTq8/fv82rhueDU0qhbd7azJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
	b=HnRvo6eoD7XW85tY6BKU6QlhQ/z7oCvR7P+3PuLQmOQu4MooIq6/dx5ZQUdpHCwPbzhJ
	 NLQb7Wq4212S7qO0HpoA1uh+vpAZfYrU6ZWrc0V8EfkCavVDMiehS3VRU1FGiro8Yc2Hw
	 JA5oex2eYvNUE/4vtO7TszMNo/ZkU7uEv/BhqgyRHoEbURTAFogo8C7vH+XdTHd5ZJ0N+
	 Zw+svGB70x//z/4hF//J6wKQY3uwWK4kbBrq0350MRHizATBFh7IypibeBEyIp3mOzj2W
	 KKbj2yLDm5COHJfZuAnOTgJ9QGTiHPFB00kwXzm7jtXcVemRQdLPrVFm4O7WbLrDc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08A6606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so7225416eec.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215133; x=1797819933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=JmTT+9s3bgg20Z9+2hpXjBUTK8YRvI53cA136oir5zACcAL+QfcRv3wLfVK72UTPVb
         apOMqZqxDNq6QSC+kBbLVkZZDCl9U4XARHyg4zJYv1mI/dvKRwrtrSSQkSPmxYEyy9iE
         uj2l/AYvPlMjkqhAZX6lggvJnJrMNGHgWzJP4hD+VtVLWd13dSV/jrrY8rqeuFKZbpjA
         W+46PYuUbAhCSN7cMxrrKTE0GytABJQKIO1xp6PiZdn94QxFNckzEVxrBmaNgT1MNm7K
         ZWG73RoE6dauRrzKzYNOyy+4hX5p2ec47fI/Kb3/k0GYTlFVVdiayw2F6SrI4Vq+hAEz
         sf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215133; x=1797819933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=GOlVpaS3hJwjTzV4k7mD7RbDIP1zwtpWmcl27YojPFZ9cM4LIFIy5h2MbELJYwLJ2/
         88FcGFm9O9DXVIfJEORStF86TfDqtywi7aufJL6YUS1kWk4yFUD7KXwdzGN9OLOSpLo1
         P0gZuEwc8UXYvUWuabwyCbBaBatXULeBEDzwoH66aaIeGKpMbjnykxc8fpeo63uLLNZt
         8bgctcNpBpR28P1IDWOUImC5AA4B96n83FQwz23ixQIW6cElzgcdEYzKFSl/SRqnt/EA
         TqXZTB3Qhy1w6Y+SlkZK4bE5gBfAnrizsQIGcNTBpga7Z90z/pSHeonhPpunznh4+8NJ
         Fk1Q==
X-Forwarded-Encrypted: i=1; AL+hErHgHEs7hWuZ+Nu/mCifN3NJYjSjbI7Na+JQDGPW/1lux7GGz/heEv+OFOf7Vp06visNzVK3E9qn138=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFfs7kfvCwFbFtQcdBRV9jK6doHlWi+CWHixpYoI9Il4l5LI2D
	OBcVBPZ5Rxib3a/68RJlXcTf7mDUbLYGCB26Y9kOY2APt4Do7S9iIltd
X-Gm-Gg: AZFdTZfxaiOcs9XVEqy2zDXIE49hmJ2seyUH22dm2zXRrfiFJNFSAP6v5CA2URC0auj
	xQbXhsAuxkGEcVSVwz6G0yZ9DuIttzTih2251t1SDrfHK+v5XqFc6ZTrYDqD4sPym2qgVyl2GQZ
	jQJ/q7qN/5nVE8KLJBmRBDB5sESC0PW6MSbau+gboDRVIoOYJ4PcAOoh9rfa7+l6/1oPbMg32aw
	6GZreqP0BV39WwsaeHFaW+K6ONjoZpsL4U+TfhAmb6WOCTH7zlDZ5PD1jUppyIIrm6GLSRQC9J3
	1s4uephA1KZFh3bzVIJ3oRKEMb1dFFAJiSXyElnOcy9l3SUaQGP3k0TECp85wWh3CTm/17Le0Yr
	uVgqTATDYi01vQ+b6iY9sKCoJEZVoAjQBx/2E6F8/7cOYyxOETizVhZjD5699DAZDlcXEUJknbC
	GiS2QprIm3mgcnlQ2o3T1oVIZkoFtkJsBTWwzafHvF4+gtEqq0+O/xf6m9XClWhZAx7MisbDhVq
	0jZXOnZwD/LmJovdf6Mhw8UTDpm5398+3Lg0fAB+Uw2+JT8UxPXFJX9KkCv/wW4O4uqBNHsdqUJ
	HaxnJ1fsZEgtRhjS42QmvZm2YrTQvD5KF7V4L0X3Nk8LU+mjcbmUW0EhEok4EHgfutUr6KB2XZn
	6YXi5SgN1ps5+KhQqQ9/CscRaf3AvS4UNwXw/GquvAP6hseLeiIpqEzRL7M2h
X-Received: by 2002:a05:7300:b214:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389fc912834mr5926861eec.8.1797215132689;
        Sun, 13 Dec 2026 18:25:32 -0800 (PST)
Received: from lenovo (r167-58-115-135.dialup.adsl.anteldata.net.uy. [167.58.115.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm26966749eec.27.2026.12.13.18.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:25:30 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Sun, 13 Dec 2026 23:25:19 -0300
Message-ID: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145730.1770845-1-ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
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

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 281 ++++++++++++
 drivers/platform/x86/Kconfig                  |  18 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 896 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

