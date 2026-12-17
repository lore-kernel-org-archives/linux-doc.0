Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536600;
	b=o9+eHHEIxNvWy8EzvAZ172qn1qavoKBy/Nen5C+h23+rSA4QpEXJfn3WlrGGS2Cvbj6q
	 ra29zm04ZNuC8t7WxxCs07/ofzfPM9Rsut1ZUuS2wnxvqHq7G590l8SvMcoucuaTV3VKY
	 B+N/IrMLVw3rWFV0V9L/m+GH8Vsx3MKkfZ0w4u7c8p+nzYvO5qckuX9WYvLDLA0NWAR3x
	 fAy9TsH4eZxOapqGQmzaQB/68PTsAVqGqKJaqdr/cJHAsPZE0DLi/J8UoGwI54vb51A1R
	 uGi1qD/KE9wGK2Wab6R+amAKYhCufAoDInsnssp/2xBvEywhaMit6m+a/aH8fMuFJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
	b=c+y0PAGUFCrFjsMbcPj7tS1eW2l6QO1y14DOTjx6oDrdmc1PUtGKIc2a3/0HbIuXm6qG
	 LYNoZy/E5F0PBuLwg/GajVRW0uTwHxyHdkWc1ChFaRm7GgYpmtkKYfZFtx1EqWNDeOjyY
	 odhF+NryrehqJ3lgPrYDRzBT6EiyeTHyLbAZqtMIUNG4nfeH4e3KlKbUno/Dihb0XtCbU
	 kA4BL1oeO2Lsdpe1JNs81rckizToDPrRMfLUdq/NJYpQ64F4pDAeUiH06f/1G134QaDz4
	 G/QEHiKFrOPsJKNMqXf1rI10rvt+kuV5lgQ34f+3yT0koF2//gXmu135VhNAg7RLDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dLr/qwLz";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDEC606A331
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDEC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLr/qwLz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so626543f8f.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536599; x=1798141399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=dLr/qwLzZOdggsRNFoHpG5LpTrUk5SZNFFDrqmOpBs+dBvi47S3/LQI98uED1rLHz6
         taN2CNpWBX3dZkxTZBpkoXrdebKgFEJHoeHC8pIx+PSIxKirat3VwWG1s+P9W9Dot8gz
         kQwIaleAD1AlfypctpgAf+5+lfN2X3l4XvoWV89HQBksxi89ruoifhXF0Vst/lYpES5F
         N3GyUvNG4vJQtmFabTtTcazdv2c4jsglWAtQLlzZXcJJmVLAlS17XIPNQU8hbRqgy70M
         F1EMXbQS9OFrf3R1Oqo21zOM3iPglYAVwrXkNPcgPjv0b2nmga07cyxZc8q+nVvB/unt
         Kc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536599; x=1798141399;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=hEou3/BFb5J0utTH+pjJJ4kvinuQHKEt9yhruv7SktPqCLO6s98tj31qvJyBgrY1hR
         PJllIygm5+KVQ3Hu32k1irb17afFLdDQmXx7GcC3p8avxpSkRYy6HITu9vtzJa87cb0o
         /7CdPM69Lo7hT/gjtlMTeUUw4qrtLnWAAt8yRuT1RNI3lwru8ZaiREAJou2yUN0E+cLV
         DTGFzsQ76fdxoDln4vSVR8RUARwko4k7Z+B/bQ3OtpJ0+/22sovbczTI7r3lhDfDUwwF
         E5H9jsCfbnz/h5JHoZvBnjXecc+vBt25vmnLyanBw/VipYKq6nhAfbkiNwhXawK63lpX
         iDLw==
X-Forwarded-Encrypted: i=1; AL+hErG0w6lYigoflyZJ+mJjBaX0Tb0HKgxmAeCdHSqG8A+2OFgVKDxwUL6JfQsjb7bxYXK5hsUVlThkA7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8jmofzAuIrs7Skt4dlRr3aCMgOtYicpPyzaBe7cVUiUfrZ1SV
	jnF8on+dMhroLBKl4NfMlWz3yhBgtY03E5pJG7FPsT2pKRa3jHADay21
X-Gm-Gg: AZFdTZeHDQ/ikc2KVbqO8dvTNCO2MwPtos2PeaKXO9rcfMRjasjoDo7LiooQ94LzrFa
	uH4abeu3sA8oWIY7hfqgxPqD5fDLyLwSYQVK6Yeb7yvW1XLjT0h/IbV8iHAo/wxpTjPqXp8/T7i
	ke9uldl00QwDzTl7cE64ZGRJF7ctNzsH+08/TAxIWh0WQ4ZuJY5dDLnymlQQu7PXYr1GH6EdP+k
	MPS+X49xr1GYptP3z2utqPC54Js8HMwt+YlmJ7P6DEGSfJP6aPlyGYzctTkNiqzrTbMbMVhYUIe
	VGs0fmP1ZW3jsPn35pyl1AGkj0Xh56oYshAJjjwsbCLZpSWkBgWIIKR7Gh92dN0fWMvDjuKyyHL
	cJ+oJEvySgW6XpGb2Lw5pLrmmaIaBeIyfZa2TxFtjRNEIYW6FpjG3wj5VeS8LAxeSm+GsUpMr49
	lRcvT3x4nSdJvrX9EdzeHHKuA6oU3G0WssFeNiyWITb7mvtwrxX/UAWHNUYr6Fv6ij9vM67RSgu
	EKSn6ZK9ZJa6FJ42wD4v76YDnrMPv5T9/nqb6NmkXn5IXxS0L4Irkr6nDa2nQEH/Rr5eqb8z5X2
	n8o9/6/XhuMDwAwL5cc1jc+UinJ6LqmhkWAVlNjUWamg/NAhquBRbMu5Mz+B8s+qeWXMFAs4iC7
	X6WIiooz9P1aGcY7G3dAujc2IhjKosgAiljNDz4BN5ng9a1oBCIPKD3XxURkbS9MPeyQvRlG2rz
	uNnhIvgR9SE8ThZ+Joa8F35mD1oTeMkrrEtIl+MoNSpUOndg==
X-Received: by 2002:a05:6000:ac1:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4ec1e238218mr4261470f8f.21.1797536598887;
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/2] hwmon: (honor-fmi) Add the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:14 +0100
Message-ID: <20261217194316.20917-1-christophm30@gmail.com>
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

The fans of the Huawei MateBook 16s (CREF-XX) are read with the same
\GFNS method as the ones of the HONOR FMI-XX, but its firmware needs an
argument of four bytes.  Patch 1 changes the size of the argument, patch 2
adds the model.

This replaces the hwmon support that I had proposed for huawei-wmi [1].

Denis Yakovlev and Eren Özen have tested the four-byte argument on the
DRA-XX and the CREM-WXX9.  Nikita, could you check on the FMI-XX that
patch 1 doesn't change anything there?

The DMI entry conflicts with "hwmon: honor-fmi: add DRA-XX fan support"
from Denis' series [2], which adds its entry at the same place.  I can
rebase when that one is applied.

[1] https://lore.kernel.org/r/20261215232341.2420890-4-christophm30@gmail.com/
[2] https://lore.kernel.org/all/20261216134211.61142-1-denis@mfthesun.ru/

Christoph Müllner (2):
  hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
  hwmon: (honor-fmi) Add support for the Huawei MateBook 16s

 Documentation/hwmon/honor-fmi.rst |  3 ++-
 drivers/hwmon/Kconfig             |  3 ++-
 drivers/hwmon/honor-fmi.c         | 17 +++++++++++++----
 3 files changed, 17 insertions(+), 6 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

