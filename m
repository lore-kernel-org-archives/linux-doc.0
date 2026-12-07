Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667320;
	b=R/uVk4QZxnAPvklZ0UK5L1SJsDgvf9DJ1rOQjiVE3TvDHASlyHxMv6pW5R6ctGRvxBEJ
	 uKSt5gDdXofg7JLzZ04CSlPzm6uq9bOoWk7q9Za5Mfu89TYDNvn1YInzqBrEpAofr5J/E
	 Ta5r5TK0p9i4jPKrT+rczpQCldmh1vZX0y06UFs+EphMnzo4UUSNqbcOTO8RI3pVsbbsm
	 aQECZJZeZkiKJEWXldzIlhbDk+HNExEME1YDr6AJBPy0crJWJ3BvSmKluBcHU21x2XIxr
	 XEgepwPmn6R8AFqtjOLASW+PuusMkcouovdXZOnct/5YlLpsSk+0PfQ+A4B5NFpb3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667320;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
	b=AqIDWL6/nrWCkgvS6H6s4UgwJrVXvrEHO8iwJKZ+ArUQNFDikPljmTmSXhMyK1BDVd7x
	 28vcZSHuxcm0yp4qkiCPD06ex7auzFnlh+tqZM5n+yssizlYDOvsi/YgRHkCNvV403bO3
	 ceMfjyHbZ4/HYGHTzZ+EmUqB4hKfdpazS+Uuopumr3YrKk5RFDjiJVVnHs/RKwppIKtK5
	 f7OZgIkilSKGfxrrQJh0CubAQK0lcftefY5GDIqolBx/4s5gceD1TwlSaxWI0OnBzYDDC
	 zKNOY5H/7pUf/pwnLDNFHGcPMLveJ9MP1Knq75GRZrV+FQuh5N+9jmM/J3ZY07arjsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48160606A682
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 18:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48160606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LjSVrP9M
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce12248de51so1468542a12.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:15:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667319; x=1797272119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=v8MWOPzhn7WDqOzGFGESFKDXw8lp54IN6yfoOnMR7R+tXb3DbI6RKJjtb8Mg4xGPlN
         vXAn/QNfqkDTksQfER7Zee/y8+0ozHVu+tmokdu1gwBI822jN/My2uBq6dzeN8rkEMsi
         EN8V2M/sOFYGGlNiIQC3uuC2Bu8x4vx97p4hMMivi08AyjUYBFvP+cQrrqlaKNT9+n71
         TqSnY556MPnKDVPxandkh3FDy7oSagOf2Pa8I+rXqkLOr2bXOW/BUqREq3EgPIoH0cdW
         RFNJdyW19YkDlKtnVaQYqwv4QAa4AvGbuyAiPvHAdNmsSM5YLsqwey6RylwO0q+OZTWS
         guhw==
X-Forwarded-Encrypted: i=1; AL+hErEbD0DEUk/jkd6uzeUIkoAKQ0/Y8LJdg1OMykx706EOt3OUuPOPXHxX5vZexsIcvZfUP/KiYkN/BYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw3nmlD6fdl/9xdxy0BhP69JV6NqXNwJtMkByZ5fKaMMqQekxZ
	NG2xfe6FK01E6/0AQWCyUhQxgAJ7WFs0DFlg+PJ9HrT33nEYOqDFDtqnz5MIeP2orHEg/Zuky76
	7T68CuNHLolaOdcBUCGTaAoaaA1NM6iWUC7kMV3EECffCK1+QZqrZK6YWjwN9tPFs/OruTG7pVi
	dggNVSStWb+cw+CzfMPLmhlLcrw5fdBJuWnsAbhvTvhVo5hwDQCjg/FkDhhXCtiuUZVLVgCjp1m
	Pwdt+V71LW3Ssew57Cw
X-Gm-Gg: AZFdTZe+jXcH67ys876wTHNeHiOVvuGT8GovhS2A68PbUaduVU7pnRFRKrtXUL8ZjkS
	gJ9B9W8hZSds7lIhQf61mqw7vUWd4AymTjP5S5vVDvn417uHhdVcYEILjg4YA1wM56DEjkhhllj
	mS3kP64JtiNMoWDSRCSY7dFw6hqVSdhl0dzjMLVsbyBNMAKETgTwwALNBj1hstsihgnxoPuUp0o
	9rFSFDjiK2rUZHUu+AQ8ox3HhxQACkw2jUvZitTqpVx13owH38DH4fE9PXMtyDBMAnKArIzOysD
	5+1WJfGFGNXMs9bJcqQ63QrJJcaLkeZ4TzJRc0Guvszl54oua3L3hvTscmmZTxZGcnh8rtgn+GK
	WfUoi3L41v9Jo8owVvUMDqIj4CTtAMf8O0iHmietipYU0JWjlS5axJJtPv2lV2/hQ6Y6VkSNNfG
	vkTVsvg9wpuF/8EoPu9gNn6oWrJ3q7AU0Te83OANP/
X-Received: by 2002:a17:90a:e18b:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b5e054af04mr10493150a91.8.1796667319214;
        Mon, 07 Dec 2026 10:15:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddce9asm124507a91.7.2026.12.07.10.15.18
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:15:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso3416782a91.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=LjSVrP9Mc8gLkdPIO1Up2VftagJgD/8aFDNYaIMcfkn9mErogieeCmoKUAknkyxiQo
         ILzyR7EoaEIsnwaVo4hkZp30tgodOStsIDvzEKm2Pl+AXdIv8jk45ClxI4mXRCq+uwMJ
         smD9LbC1sPq4NbqjlW1CIcnto9eh4Lwr4mlEo=
X-Forwarded-Encrypted: i=1; AL+hErFHbcGlq7+bygyvmS+dmEcX52H7GLaUSxZ8kMvlBnmbFPdUnWSTyJ2f3qh6DM57jI/9s6+VZx1WG1c=@vger.kernel.org
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996402a91.0.1796667317117;
        Mon, 07 Dec 2026 10:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996358a91.0.1796667316454;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm320267a91.16.2026.12.07.10.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Date: Mon,  7 Dec 2026 10:15:14 -0800
Message-ID: <20261207181514.768432-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:53 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
