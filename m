Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287645;
	b=DxHtbJn8Fr8CFNH80wqXaFsCRptBwP8d0IK8quPDF78GwubdqrWaFjgHxOzvRFVLhQq6
	 4iFq+w5kPz6zSSoc4gx+UN9xwFaCT4Sl80jH+jMCgrxxgHluOhzJ911gkcNfNKwqJU1/F
	 1B/wFJboK4hjRtHTsGueDIPr2iFM5QSAnmWr8Dx6HQOOWMugdLyrX7L+rQiIWj5jI087q
	 yNljOm6krIp7kgYueugITvbK+jx+drXu+itIpWY5gQADbgzaB32eFlTLRsH2wYL2UKMZq
	 qFnBT2yDm0z1phjeV/ITRhzN61uHYPr9swhkO6qQWg0+NDuwVKRHY9d24Sk7jibLMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
	b=0KTskxBRMY4h5kbSKNbwIrL59niyYY7zN+7YAqISlWEX3lFmoicUAnONQT//581GuQ+C
	 ZpUEHkwPwtIkag9MjpV8NeRhSUzmuIwqm0YjcnXrmxW6Pve90sWRotkWvPYzuT110MWh5
	 KFRuPW3Ppm0mcHZtH0LoSCTTcVvpKd7t0vZ3tgaVRU3zLTFfj2FTx07mhkkYfOEvp7tNB
	 T/Dfwf57/I3xlq6z/kG+kElbwqK4KdRH2xEwOxBtiSjhh1/35L2UGZ7bBqmbQ2EQQZLtJ
	 7W1yPfoQLVA7K3EFj9gKhrHrLmbzy3WR0XHMpj48nmLwOxe+i5gsGuuBER7CMYyTDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D95A606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D95A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso6160503a91.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 00:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287645; x=1796892445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=UpNWa6Jc6KzjPvLOGJsEIN97x3unEJ7mwYX189zsqpcM7nCLRRLKQt+i91ajY0wNxc
         wchGysHEI49y8E4vNGWL7HeKwmHyWKXrSppPp4Zty3w1t1izD04Om+Wkd4OwJe4XxW40
         9qlLNdkiTbMJUz9P5nYkkpflSFUli75kfFqqJ2Df1Nsm2ZVX/ABUrv6y0ckbYplO2xUK
         F4z9JSBERXtAsLl4dtQw09mUR0vXQDUbFzaqASLVyKSNsmvIGxB0zf6NkjHDGiaBlIKj
         aEcL+GgWQpRfmr1L/KpC/a8h9OS62oaETJWf1OOWMCMbxrYtelaAU5f8EDJnuhMK1//d
         kiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287645; x=1796892445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=M//GIEwpp6Mch39is2h5bwxTfvxWptR4bkrhK8wmEcV2uBTc5xPzVYBnZXZE9+IPkI
         jlGRYGoEB3NY+dp8H70lWyaUCv8WhCW74PO3wS8ZdOPt3to00WvM0eGp2EMrEa8VM2YL
         xSk+c57WP4NGzyuFWUs2ch2sGgGKpTVGBoobctUr/tPX9sAd1iPBvyDVenqenv4KhGtU
         EpzBEfNqDyHWkynWntbqLGYjxpsKbeN52IT1qkh7gussVjFI5RRfebCrN1yVGcT7ltWO
         jP8F9CAIBgGzPPEuk+gePMWty5ExsVEIdBLvZbu9PPLllAguQa0yMHM/EMDlix3bEi2C
         B1TQ==
X-Forwarded-Encrypted: i=1; AL+hErGDycJFZHi+M4LCVNZdFwlGvAkTj/oGZtpWTrmP/5b4XxtbjLltpsuLurbczzUDn7vlgtYjPNTSPJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rrBo5RRlx3R/AQLSwcm3/iB0Q9WsMTmfLxj7F3P+yBFI0mEYK
	MuxgGzdzqPJ1Pf/uwDY3fFca1MElB6g1j/YiAxAm8scTzXIo5jvYcMHz
X-Gm-Gg: AZFdTZeaWVizkKpQ70MQsvQW/D8RF3C+OyYRbmZssBserHJ1UXTsMTCO11+K4eXhSx1
	IU9mR3SX1deDXCxbrtqclbbfGo8y/59xXl9KfXyIBWAgEswGJyb2sc4FaZ/+TA6xpO/teoy2N1S
	BMlA/ZtUOiXRxm4VhQnwwck9/5bM1h1Jfe8jWCcNMJgW10BqL6gzS6mOHJxHqlps+LdAWtrFxm0
	/3hzykegK4q9KeJbzYy1C8rSdSe1nsamPKZ6NG2vk3vACBynMcqPkR7zTaE32ZyLUsF/0My3+/e
	nQkb57pcfeYBFkSXbZoG/ScJQfEwSNUyw1+f+caCWcSVxGqmte9droTviSuGH9o+vBKDw5YWiKA
	8sap0wn3ncz0Ga6tbSc/Hu+O+zymzuXM6MN0AYMzgcHmO/ooZKs9kx+VUqAV7/rlWU4xsS6gMXZ
	VJ85pg3a6MwfU3Z9A/WeTXxA5/3KYf94m+gpRz0nT9b1ERAmw5DPxkexynE7ZwA57prvufWRwKm
	mexGEneOvOWgFV1mHDkS7WH/0j+dyZlGOqO/q0P3qNfxao0AIt+RWALIWrzw7py65IrFrwEfNxq
	E7aFxylp++6hycDbMv5F8hcc8tXPyrGDOLYYUK1y+hW+xjfcQajiSzVOiNDvCavVI844YJmQPzr
	WtF0jF7nD6IC+jeDEVadmeOC03E6Obwrr
X-Received: by 2002:a17:90b:5109:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b41c956568mr43067738a91.50.1796287644709;
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 0/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:33 +0800
Message-ID: <20261203084635.5694-1-syhuang3@nuvoton.com>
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

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add support for the Nuvoton NCT7719W, a temperature sensor with one
local and two remote channels.

The first patch updates the Device Tree binding. The second adds
driver support and updates the hwmon documentation.

Sheng-Yuan Huang (2):
  dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
  hwmon: (tmp401) Add support for Nuvoton NCT7719W

 .../devicetree/bindings/hwmon/ti,tmp401.yaml  |  27 ++-
 Documentation/hwmon/tmp401.rst                |  14 ++
 drivers/hwmon/tmp401.c                        | 213 ++++++++++++++++--
 3 files changed, 227 insertions(+), 27 deletions(-)

-- 
2.43.0

