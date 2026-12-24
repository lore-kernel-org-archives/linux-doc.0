Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070880;
	b=Avuajcpf9hUOvO6vqC++DDJE2XvzQ9OQVUL2VkdTgSZ2ylR7q7vnKrpVOnz6BpEHSB9c
	 28i3BYemVqsByoJ9dISP1nj3z+GqUYeMExS8RbYlhGDsvaHvShCvTk3+xmkazu7mA+Lys
	 0eZB69krqLt5271a1FAS4qqvol8Crb5GmRwU1RH6DJJSWJplV+mo21f5MsU6j8fHILLN3
	 955F0bJUHdM9DiKxBvRh4ijv21e57F63OBfHSM/lQpKPRMHBm/BNImeVJOncel2paMImI
	 dvcrp0RZK0GWv0cOJYV5zMHzkGoT9jwvheYs/BRCjyiuFAXYlsSIC2LYvhtIvzMKamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
	b=ZpGKjysnK9I+2BkWk298KMOn8C1XehLQLWhtV3t0Z5dDePwkg7Ourc3SycAQHOwMtwvT
	 WsRV6oNmaFXBnTq8ND0nj8/aA5REIEzpXcHT84XE04BUtx0kFlqAQK0yaqhYa+sawbswf
	 YoDr1KENJl5Oa0m5o+scGtxFfgqsdYA2rSTIk4goDn5siU2CseetgIJqiKEXgHsAYCw0d
	 JhbG9vxt7DoKu3+VFM+l3hAZT7RKHDzuBqzp4AypAofg3rRtL9TtwNS1CI9y50zKRH/Us
	 AkYS3kP4rUAhJI2ALF2lHyt9cf4rWS/UEiI9tHjKL5clm4sYfahO1lbGYKT4c+U7+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tB7KWI/b";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A590606A31A
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 00:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A590606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tB7KWI/b
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71d900664so21479015ad.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 16:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798070879; x=1798675679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
        b=tB7KWI/bzbD2Ljp1uVa7lCVkLmop7K4UJNFJXzE/sdHa9Af48MKzWBEgpT0QZr1+7S
         jw2x4PJ46C3sAnjUMtXAlhSrMKF2Bw3nIJ/Hu1Y4yHEF08engUya8chuJPb+p0Hs7UWQ
         F9BlSpbVH78T2gTkw4wwZqZXDGQ5dX2D9Pu1oRC8wC0iQ42SdyWDn/r59lp6ohn1d9Wn
         IP9cItsn9mc4lQLCYZF06O2CgQvBdQmLqdvZASn8aSCD1GtVhHkes3YYQNfAPLgE+/jj
         9lBKxoI7TTQFRJl3rjw7xe2gaFIL87qX9LMBERP+fFz7H03pNy2xzhSNPsxe3dO5d6Gj
         FEAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070879; x=1798675679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
        b=chKMhKA6XeTwzfCgk6v4FmYvjMP0eBWBfClQCwTQK5SLPoowuWEAteYkA7Yn+jtIWz
         nsv29b5rmpU/GabPrMCrfL2jub4YISJt9HKrqVuXGmPOORYAW7vCurHb6OaRS6IS8muL
         YKMXGYE/PLVtfc0rMTOc9JKcn5UHPUrnvw2SVp4IdAQQJrsFlEmuFNcAcOKIKYzG2Iq/
         jIxd/RpmJm3rNAQwTZ/TVLrB1aEN3mLsUlbTEBwMe/yUkCPFvLK0eCoQLqJmaVW/ZeyQ
         D7a43LeiWTEu7fdhkJXN0MYfpUjtV1vusQKQPGO9Ff0iHLEGUxzdqbbOL9tOFpQe4GF/
         lT9Q==
X-Forwarded-Encrypted: i=1; AL+hErEmxeHHnVa8RFCG8qQN9hpdO5xTWXyc+WTFOTAuC1F5+XGL6sGuxW9hqkd1WW4YG/iVDczWurw7pls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtVboFa5IMvQqEpeTg1VrkiC4ONfFggHOkme6xel8gfsJb7i4g
	xTB5AnkdBThqSWvzFqTaNCYfG4uvH8b1ZpVmRuCZZt4EgUITCHrVQrGC
X-Gm-Gg: AZFdTZcwABcgv6lrnb1YSIdWLT2yuza1FX+5KsSZJ7Qz7cxKFBYjZrWJHv8xQFvPuXz
	ngxewgoM/uLrES9O94jxA9midL9M+TUn37Ory2A3Uh6PhsSCJhezJ31KshgescLQ7okvKqla6w+
	0tdXquzTbvfCazl0mK99XkjmNzzh8F3T7DIuzzYp+9cJmiyICUl3wKuyS7D/cFoT5bD8qZCXSkF
	FQQ1wRtFxfPF6dmp7uU6AmqUSnW89taIB2CZ7c02WjZ1YKSXwuxHXZLktQCP34uVOgzadi0ru2k
	tprgKtjyI3w5UNw7lNwoHOFAc89hmrbbhKSUx79dcdUoGMUqRzwD1H6gvmP/ekGDDCmw1Ps2YSB
	9KZC2gJpO9cE3dv4l7/+AhB3L7Z15nXoeq76h1+0uRKZrMenhU5dq0HjVu8D/Y1mPMUM2LhQxpl
	dH+OYRg/fVdzDUqW4AR8zoYGumKVMrLIaGwnc+o2fJFAKjFq2KVsn4wdnxI49ndJriMgcYHFROS
	+Qr3M66tRZjC28r7dn35fXzKYrdqYUj7kK847wPnGgFqGPaT2a1p7ZgE5HbIfragdOOk6rOPR+T
	/hquNUreoISf/Zl7UpZeJVjkMh0CU6meZ3NIRZzFzpVf8W4WDf4UHLEYDjH5FxLHqeGN282V2Vr
	95qaIIOSqfZS1tuZu
X-Received: by 2002:a17:90b:39af:b0:3bb:7669:2256 with SMTP id 98e67ed59e1d1-3bbbb7dc1eemr5301403a91.52.1798070878896;
        Wed, 23 Dec 2026 16:07:58 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:c31e:bd72:69c5:c218:6f41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm25352348a91.12.2026.12.23.16.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:07:58 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 24 Dec 2026 05:37:39 +0530
Message-ID: <20261224000739.19686-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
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

Hi Vladyslav,

On Thu, 2026-12-24 at 00:40 +0100, Vladyslav Karpenko wrote in the RFC
thread [1]:
> Keeping reporting limits separate from manual-control
> constraints (or gating tunability on Fan Test Data / module parameters)
> avoids that.

Ack.

> I have a local
> v3 of Full Speed with Rong's style fix and small documentation
> clarifications (smoke-tested on the 82XW); I can send it over if useful
> for your series. When you fold the patch in, please keep the AI
> assistance note from below the "---" line.

Ack, please send it when ready.

> Happy to test your series on the 82XW whenever it is ready.

Ack, thanks.

For v3 I would change the last sentence of the commit message.

On Fri, 2026-12-18 at 14:10 +0100, Vladyslav Karpenko wrote:
> Do not gate writes on the GameZone thermal mode: the
> HWMON interface does not depend on lenovo-wmi-gamezone, and GameZone
> still reports custom on battery.

I think both reasons have a problem which you could fix now:

- The fan curve will ask lenovo-wmi-gamezone for the thermal mode, to
  return -EBUSY outside custom. So the HWMON interface will depend on it.
- On battery, only GetSmartFanMode still says custom. GetThermalMode
  (method 55) says balanced on my laptop. So somebody could ask why we
  don't use that one to gate the writes.

Your own test is a better reason: you wrote 0 in balanced, and it worked
after switching to custom, without another write. So something like this
would work:

  Do not gate writes on the thermal mode: the EC retains the switch
  across profile changes, so a value written in another profile takes
  effect once custom is active on AC power.

I hope it is good?

I tested your v2 with Rong's 2 changes on my LOQ 15IRX10, in custom and
balanced on AC power. In custom, writing 0 took the fans from 1100/1400
to 3400/3700 RPM in 25 s and they were still going up. In balanced
nothing happened, but when I switched to custom after that, the fans
went up without another write, same as on your laptop.

I also have 2 questions about the code:

1. If a fan is tunable, the switch is hidden without reading it. When it
   is still on, for example from another tool, pwm1_enable reads 2 and
   the driver never turns it off. Did you leave this out on purpose? I
   think a dev_warn() at bind would be enough.

2. On the Legion Go S (QCCN17WW), writing 2 also sets an EC bit called
   CMFT, no matter which thermal mode is active. In the DSDT, only 2
   other places set it: Fan_Set_Table, and _Q27 when it changes the mode
   to custom. So maybe the EC starts using the custom table in another
   mode after that. Derek, do you know what this bit does?

Could you also upload the DSDT and SSDT tables of your LZCN45WW? I only
have LZCN32WW, which is older. There is an "Add a machine" form here:

  https://github.com/Punnay299/lenovo-fans/issues/new/choose

Please don't upload the full ACPI dump, the MSDM table can have your
Windows key in it. You can also send the tables to me off-list.

[1] https://lore.kernel.org/all/20261223234024.1422864-1-karpenkovladyslav227@gmail.com/

Thanks,
Punnay
