Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667277;
	b=2n8g6A+fV3F/sRCKUoQoAGct+U5ODsMdlFNVpDzGE75FXjCgD8zF/ywPo2vjLl5RHNov
	 tCeuHuIw+9P52Aj9C/EodKUGrIQOVHAhCFuD3I/x/AOxqRcZWrPngDJbi835A6DL1hVIF
	 7vz0D3fS76dixmopBI2TmgP+MyEa4/YdYc0DRbBkp1T0KsWBOpFAg/9Kjy+DvhzwAWpen
	 /OpGgME6P6lFZ/398D1yaAkKokWxGA3GYl8CV74bwuwJLAd0bLBLOg92TA3yUPRKKf7bi
	 DvN+Tt4/V1I+RJv3xFl/XsOymF+rS7qzSS6JR/pXA+3VywP2rL/jTxU5swMnC9WWU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
	b=nLK78pd4zafzMmNE/g+RoiBXsFZ/ogmlTam1FNxP85XaSbSB9fdmI7fMsvr9/E3etwI8
	 XGhbp4GSSbL0GsTwxBoSEE4bAii9ge+gntSoTwfzTqLLp5PI9DZXpAIkcTkQGXWrvZ4Os
	 MbFwe5dGaA2Vi8HQeKLdTKEJ520S+AgD7G3iHT4W3NjWPexxkgcBdY6sR/vL4lcdu5ymR
	 iwx1gD4rlJmemPyDcq/M6PqbRfWvyiGop+I/iuSFDZkp05+VYUBKXAFAaaqlf5l0RCAtf
	 b72EEkRKBx6uBTH3CqH+dXOx/tA9CYJdyHATKKfooLsaLt8QFFDlDRhkLidJvjB+nzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B10606A330
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 18:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHq3awHc
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-3282db206d3so4112263eec.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:14:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667276; x=1797272076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=qP7Pfuf48ytT4iDTN2CfSLqFqq2pPGIl7GCp6EPLCOGRDuN9nOLSUgsLyXRSQ4Rouf
         5rE01a/3XmOx3wCkFHqTnCwZ8Vxge5ma1cL8oFCMPr+v8Mod79Z5ktSAdeDnoK9z8Qh1
         EXPiZZykHi4BshqVbSGaGsM9Xdg0tP4AWmhaBNDsY7EJUyMnD+54MvH7JNO8+hbbKY9y
         oYp5GocH4BxPBLUrOzOejSLWaWPZQmOVwhBNntwSfgO7DbD8+JQqvGA13fhCvYu2KwU0
         4SsKf1x0MBzmdqxrCMzidlMxdr0oa16i4MjH9TlGK0qUD4hLHRp8gSIu0OqdUUaMZCE2
         DWMw==
X-Forwarded-Encrypted: i=1; AL+hErGdjP74GK0QRBEDAsSOulzffPWUNMbg6SF8CJm7EKEGia8VOkRD9E31RLNyYFFJtayVgNVz7hJlxao=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmSLZYy6g0kRnVTOpoQCpgT1SXZEuIeQa1RjpNT03104YqG+yq
	+FHpv6If+cz8wGSrCTp1Iv8/UqNTBJ9NjO1trHO+0DpY7UTQJpfql6ZZk8/VW9TgC89gvBKBr4J
	UvLrpR120EFeremcaHR2cxvB4RVVmATlwGf4MUQ8IQtOxBc3Yw5Df3o/NByLljeZj9JUPyA8tso
	xbsq4xsZ05Db9U36YfHuwLeCgCYfJvvSdZ58RGTamUQY6ULPV/Daqfjbjg810Vrw8lQJNFS44pc
	4JsR0e33ZxfJUz/+Aco
X-Gm-Gg: AZFdTZcYimAgi7UvzaKbpW9jSScEeFudc7GtZXlCdYyVNfAA7cQsAmJWBam4UW7t3fS
	XCrw7GU8+Mibm7wgzDwPnfuOd9OYJtqodCL7yWKryiCpjHt9FqwGhzs22/X9tTyLe3SNif3po4b
	o17/RTdk2dkLkW5X84VyreYxWJl1IceICGV07pQGzdNonh6Z7cHHLxTDHELKxRrAg0uSq7D1Snl
	xAwi9RndgFu/hCO42kyu7A0k1Go9O3MA8RPTDDb9rAzxZpbasjjIyaaECT1nU7ghcj0S6ake8zK
	nZWRQkmabxJkN7TXjfWDFQrunZxcpc/PoKMBjylNv2YYr4NTZpUwKHQ0DrkP4IKmuAMkeoNdKZQ
	N20FZLoo1Rq9nm+wwBPznJrt12gKUfW7yoZEe3jmI4uIll/0WYz0LQXKgjpuMMVggg4pXuVcdBs
	bOJLBbWzpC6aWhs83byf9jowvhKkdPv4v6/EM4W7u7
X-Received: by 2002:a05:693c:69db:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-387521b31e4mr11433817eec.41.1796667275576;
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875223453asm1866685eec.29.2026.12.07.10.14.35
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5635672a91.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667274; x=1797272074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=UHq3awHcIZKEGi+zOzgG2cZYDam/NkdXrCiCsPaymiQCS/4sj4mEnwaqG3OxFmKwHw
         ed75pmfqdMyc9VSg15o+ydqQBlJonT/iEhvYYAQomYhBgdq3M0fB3Ak6j6IvFhg3hjCa
         gAEBqJ4GqFxehF5OASS+ccPx2OPJ2mOTPZekQ=
X-Forwarded-Encrypted: i=1; AL+hErH/XkQte10jf1fhg24Htg6eT5cRcLJ7YvFnOWE1rzEnX7oYAm5ctK7ioCJ1LH/HSdD95tyJU61v+n8=@vger.kernel.org
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850652a91.52.1796667273834;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850641a91.52.1796667273383;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm357597a91.11.2026.12.07.10.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:32 -0800 (PST)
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
Subject: Re: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
Date: Mon,  7 Dec 2026 10:14:31 -0800
Message-ID: <20261207181431.768214-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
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

On Tue, 01 Dec 2026 20:40:52 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
