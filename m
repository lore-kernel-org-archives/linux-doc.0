Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223561;
	b=kINtj2ZbN1a1KgluW/jyp2pqN9iiaABzzWWdbJkgH5RW/deM0tHQ2uC1UQ6Zu9bATA8Q
	 E1lz0NuLkUUM95y/V7HdeLzr4rv6D4p0dSOVDwny5aPw6s01/CVYmP+hFXuqMCxFx33Sg
	 m+Vw9Faua5w/OwkUwBYn58nhLpL6utQLKQOwF+f1nU7B9p9T9ZCM2NPSI+gD0DQY1w9/H
	 ruzK4K+ukXlq4rBs4bZWQ4RpCA3eqVxOcUlKgOsp+mI36gELr2rQKrjU+4+NJN4Rqp4Hs
	 BmVHb80JKTQKJMBac8HsVH5me0EcVz+ygclW5ne5wkYZkp54r5iRf87GbWhdkRc/eFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
	b=NsdCNZxSw6cvFpJZl2Rsqe7srGclRAlkAlCb8GMyANQD06ZNKEMn3UvvYBprt8czIzmZ
	 0xyZFw16XhnKKSAzCYwJwMYtUYELSGRMPDSTIgxnnFrR8XLFpI7ids/LBGJMJV5x2fuQT
	 r7hzv/Y1+shAJqnJs/77/DiPlb8q/gjg/IJ5bO8z952VZMmZcyiZFFGs72myd5kPHBnE1
	 L8fKTJpYxAyEsSjpFEDhXxnyW+KwCWDPcXFSn4mR3TzqkKVDc9QJeXL3BCc9vZqy2fLJE
	 fcDcuo5RKyY0s08Ct9PTiovJJy/0o12dl9FZsG5IDQtgv5IihpIw6O8gCnCdJ41SteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377A0606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 04:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1964426b3a.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 20:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223560; x=1797828360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=yWBh+iTMtBmU6qtFrrK7DyAgS6rRHRBRepvAjDjyO/cUHnb31jojS5shjKCRQec99F
         Nm1Y0VxeXOHPZLJbrVKWwavwL1NeyH12wu6C0KkDChuuchprPmu/Rw+s0e0cnN99jsIt
         8BNApBNKjYs3WS5hnAPg0zgarBFh4mDfMBi7lPlz2EwKP90bSd/ns8NeQrQf1sxnrDUR
         uy3K54outf2uu2qKdphhwr4zZlIsXitIN1NZhWqXBofkd0Md4hyHrCdh8gS7s1ejgvq+
         D84xsMmAAY2+/rpTYwCV7fI4mFnTaUANfrpiTIVp5mNtDnKb9caqAm+HLTv+BwUhtFjT
         XkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223560; x=1797828360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=mED83Sso1awVx/l6s3BrBDNQhu9uKfU7pPC1+7UK7qFjruAgOI0Tn6EfSg/W5dDra2
         /uM5tPkQatx8MR/Fnvk4F5/+AaIUNre/Bz3xfF5gsvPemYEwmco0LPdekLDKFcfsSIi0
         r3xEG6XIF0VOwyxgwZizv7wc6iTfq3jd/++n9VhIxRRWRDsvcef8FDRurQIbAcLyZEYK
         9Wru18v4L/w+zpGhb8QSFFX6T11971kimJjp730Zo7A3TDzpboqmpQf5AcqsbcHkf9a4
         CiQOXRsqMXWTe3nkXYKiJTpgGJuwXOKDB7fHNvKl7c7tMehVGdfGDCjM5jBwWL0T3q3O
         k3xw==
X-Forwarded-Encrypted: i=1; AL+hErFN6sjrNiXu0wEWgGzsjXrM+sgDsJIs/Rss8m82IDzrvu9NI4QEo5PRyFaQMruC/uXBu9Wrvgv4bgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI6jUrpGv+frzos2yMYfd7YuYWpKs4NP4a40/BIJxs+WCT04iT
	f9WMZQecQCXiOkKLfuaOC28Vld8Qe72zy+HFtOAD7KiatrdDZJ6UeFgM
X-Gm-Gg: AZFdTZf26oIFakw+eTghvsEdng+oVTYhLoRB7QCKycmT72S1MVeYZDjigQwpMlwEk4P
	F+4AnW4spdmcs5uk5+zqWfMVQqvvSLWieva4SXeOT8L07AQagWy+louvyLrqTM4aR5jDVIPZaQv
	h06IzqlCSVbs3hZmrfMYLogHLs81oQmX8+W8vEPTEmG5KaJEoZA9MACKMoANOkl/2IfCF/s7y8S
	8ojh7Mv8u0kKNSZYS88XuMb47GUV8/USiYlXpjuC7ep6p7qoudIASKcHCrj7dbnv9yHjWisW8ll
	7SeGkf/EiPQhqUtg4zt5c1Cbj81d5gS6Hf+ZBNLQn52DxlcczVBoYxakWZiaG8XHh0HvVCmNyr0
	OeWHiai2xLYO6ygx9Iaji1E4+fcvSuJE/hpHXQbIL45eon6ZGPL/wzWQ4FNwrM6FHqpp222PhmB
	YqAOvTSbaxSn6SUDrW9GTpUKo6wQf/al/FossuaFtIBSMNiP0pF5jQrD+iXTbwpo2F8I9e2ubvl
	c5ZB69iNcoxjsB3gbVRpiQIpbuGeEIbAA/r77xJwrGpb8dVH2yHortsC1lCrRzlH7JiiTXVb2oV
	A8XFy0y8kpICBE66yP2ZVrMydItEMkbpP5Lahb3WaPS3s036AcpK2TFm7pj82RHJJeGBcNjmDX5
	H42jRfY5UG/+hUWzqzA==
X-Received: by 2002:a05:6a00:1885:b0:8e2:5619:fda3 with SMTP id d2e1a72fcca58-8e9ea5d81a3mr3696657b3a.26.1797223560474;
        Sun, 13 Dec 2026 20:46:00 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e53dsm2372190b3a.28.2026.12.13.20.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:45:59 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Gabriele <rocchiagabriele@proton.me>,
	Aditya Dash <mradityadash@gmail.com>,
	Antheas Kapenekakis <lkml@antheas.dev>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Mon, 14 Dec 2026 10:15:40 +0530
Message-ID: <20261214044540.215275-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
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

Hi Rong,

I'm working on read-only custom fan curve support for Legion/LOQ
machines. Your series overlaps with it, so I'd like your input before
sending mine.

My series is based on review-ilpo-next (98cb5733b225). It adds
lenovo-wmi-fan, bound to the Fan Method GUID
92549549-4BDE-4F06-AC04-CE8BF898DBAA. It only reads the curve:
temperatures from Fan Table Data (87FB2A6D-D802-48E7-9208-4576C5F5C8D8),
fan levels from Fan Method method 5 (Fan_Get_Table), and the active
thermal mode from GameZone method 55.

The series modifies wmi-capdata.[ch], wmi-gamezone.c, wmi-helpers.[ch],
lenovo-wmi-gamezone.rst and lenovo-wmi-other.rst, and adds wmi-fan.c
and lenovo-wmi-fan.rst, along with the build and maintainer files. It
doesn't touch wmi-other.c.

The overlap is with your patch 6/6. My driver exposes read-only
pwm1_auto_point*_pwm and tempN_auto_point*_temp on its own hwmon
device, while yours exposes pwm1 and pwm1_enable for the same fan
through lenovo_wmi_other.

This causes three issues: the curve points and their PWM controls end
up on different hwmon devices; your PWM scale (0-255 mapped to
fanX_min..fanX_max from Fan Test Data) isn't available to my driver
because Fan Test Data belongs to lenovo-wmi-other's aggregate, giving
the same fan two PWM scales; and in your manual mode, the curve is
inactive but a separate driver can't see that state.

Derek suggested putting curve support in lenovo-wmi-other:
https://lore.kernel.org/all/CAFqHKT=ozs1i1GwTwhh_A3DQauvn78cL8GHvJJGz+arRsZ=1Vg@mail.gmail.com/

I chose a separate driver because the Other Mode dumps I checked
expose no Fan_Get_Table method (newer ones handle at most 17, 18, 19
and 99; on older ones, id 5 is a different function). So something
needs to bind the Fan Method device either way. Antheas also suggested
a standalone driver:
https://lore.kernel.org/all/CAGwozwFNanrMj4TG1LuxQmRzVXfqc-3Veridf_Xy73DeOO8k8g@mail.gmail.com/

I see two options:

(a) Keep lenovo-wmi-fan standalone, with its own hwmon device and no
    pwm1_enable.

(b) Expose the curve as auto points on your lenovo_wmi_other pwm1.
    lenovo-wmi-fan would read method 5 and pass the levels to your
    driver through a notifier (like the thermal-mode path) or a
    component. Fan Table Data would join your aggregate too.

I'm fine with either. If you prefer (b), should I wait for your series
to land and base mine on it?

The work builds on Aditya's RFC:
https://lore.kernel.org/all/20260821214728.87773-1-mradityadash@gmail.com/

Aditya's family survey:
https://lore.kernel.org/all/53842308-7AA5-4885-94D9-527F6140CA6C@gmail.com/

Rodrigo's method 6 capture on a LOQ 15IAX9:
https://lore.kernel.org/all/DS0PR18MB5477DEB7537E814909B41586DBB22@DS0PR18MB5477.namprd18.prod.outlook.com/

Your RFC reviews:
https://lore.kernel.org/all/f0a05df88c4e0ea2f9b7680b24a94c227e5375e1.camel@rong.moe/
https://lore.kernel.org/all/3dca1e1efa285d8644b8ac681a5fb41742ce06a6.camel@rong.moe/

Vladyslav's series:
https://lore.kernel.org/all/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com/

Thanks,
Punnay
