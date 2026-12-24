Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097610;
	b=PLsUZJmvs/imsBK3eL5z6WoZxrg0JX6MFis6MNYO08hCGsNDAw7xh65kgF0eaDbI0cne
	 4nxj6rU83+GpqcKPco9LCTWIHuN7j1AUTuwUue4SZuuRJz98f2WI0R7oEUMKHCoXg9UcX
	 NrdauStt22N55c17Mh+JqkVlHWGbOy+T/wKEFx+UoUwXTu1h1sd5Wo9RXNSSs0SEQmNAg
	 DRAi9mi23aoe0h+5bMQblWYCoen4E8ZT3VGDTkUdpTVQNgGSti0Qa/mDVkMSsdptdP3d/
	 e8CFrZmgYmIDxJIR4spx0fnGp6EOIz+ExWhxozCAF8vXTK6TkFSM+qIyiUjXnENpcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=xi+R2Q3z0wIDMSEst9jmheg7HgtcDSb5PRckBariyKVsJnb0aSUZStICFT+2rAS7+Kd5
	 J4ljDNhJOCqSd3ho7UiuuXHeHwqImorOCarOttAw9o4Fx3v7enHvhzvfwLS/lMym5iSmm
	 ngK8gbSN6P9RWa6oDMAtwmsDXGwRcIcXmTDGw88Oy1x/QzRj3tGxpSkuE8Ksx2I4/dt/6
	 EbMYxsySKoUx3IFM+p8ZG46cIjhEVO2V0T/cT5WpISKOKYf/kuFSGqtFSedqnauQVS3Ag
	 OxrD3loWaERlaLHFOGy3GhFaJ9jDlvKCyLYlTKRcGNc3lS48I6tbsmmwOk2queZ4F/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DFA606A31A
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so3106289eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=uHZ5l7J3KaFh9lKdiiUMUJcQxWBcWj7Qsfb4a9oBRtIHFk3Izbb4ErpFIAkLAM676z
         86U//rhZsHf1B5Z88XMWMYTzHKy+1WeSZrV4id2p56GhNISKMxVPh0sxOLWs9cr53zUt
         ehk5lFuYRpR8W51LBjKp0CPyz/JGOiMTdbL/6VqHA6zevPXR++8Xda/pm7MBljqDp5Se
         AtW7E/51kqUFtA1pas0QxSPK2JdJNfqIjOZmM2sstxrZWcwM/BwQ/YmRiaB3AaHEaNfo
         raFBRrAL6jDV78/a7CyY1SA2t1Tv8JzuEWJ/Rgs+R0u4DWDPVX6QGK6USlONpDkuhOsW
         Rodg==
X-Forwarded-Encrypted: i=1; AL+hErETqjJp8u407+NkTHrG1TQq+Pvu8JH3+gS6ntt4X/50kxsdTFISa7mD9ap/knDg7rOUUhLggmq4Veo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFymaqVqM5MqY5NyLxQazjRfcz8LD02qCdEVx8lh5vm2Q3hK8jO
	hQM2S+AhTtdHCxX4Z6yVAKFdpWdEfweA1zcUzUWdAGp1AtF/KsWOBC6Y
X-Gm-Gg: AZFdTZdDOVEYSOcQOap6iB2nyt2QUOLFvpxVmd3gpeT1o9PQywiBhs0ZVwGHINSSQF1
	3ChHSCS8eR1iu07nlXp4cFwojnn7qkabsuUttkpSsSGQzV48fq8xsXXlZtxvjXbSFGT63opuX2l
	yvZoBmqkxsXx4gnF13Yai9Pp+vThRnRO39n3ffXMZf74E4mPCk8fuV9JG+6EsCsQcbm0X50mgEs
	WKpKcgjqgeU/LNE0Gffk4TMdSY9ZAg14hCi+m9CFiVCiIe0s2OL4YSJfmS6kIFBB0gQaRvxUg0c
	3y+sTbNxvO/RQcaQV4Q+KNA0S8c7UphwdnKhT08W9v8yol+UvuTCYNBYNoB3oCXdebXIvNFvlmD
	Ipwwesg5/bu76G6hJy9pabObsZ5q9xqWzZMsseYKUE++Kkq7J/4KyWgHeEJKZAcPwuQSyzmIctG
	63HPbjsdRTC/A4X9JuxkT5DrKkepZ5I0RxP9MeUp1WaPm/XhNnMhVP4TlqJ6VY4D53R/25+P8co
	K5tD306rC/3qTgTY3p53flzZsZ/JYsq/FNdeIqOisEA+a2aulox/DaYuuyaRvfXzO56Eq4vlvfe
	TL0WzTxLi33dx8SjuvQSp9VKmPLcnQGRvwSsdMjWfU8WGfqTcyS/7M8uDb5IWtCfyN4E5OvlpsR
	+kqX3GZdbEf7k54OEfCizO8DMOdt9eYJJK6eCwoTTE8tytq0G3Y3ltYv9qXi8BPLfHw==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

