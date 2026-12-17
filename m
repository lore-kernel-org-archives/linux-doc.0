Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528716;
	b=NXUtkPZcUbm7+0JwSJHTtQtOjrlgz87AOruhFi+UhvZorVrYlfoUQecIVM3kvxwFmEbC
	 2j9qX0zvS/pfR2+PEyF52jErwiMZCEdYhLVTNXUUFkVOtz5Yf1xYMoZxro6++hLdGhDFn
	 oRfU5PNkgbUnFrLCiS0AIqYYFwunMiy8F+rjfhkQtczwNFDcoUFfOoWxBYh7k5thbEJlZ
	 Ct14HlNdZUUSEkUtYUcWSxsiwh4vM74vBWVutg71yVb1wQLmXphgMJ4mU1UJ23Q2BK9Yk
	 X3Awp6eplmsi9X70Qs8vcCpTa1j6MVwYBH4NutNoBjceHP22WCDCzpoAgCbLQmyP04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
	b=IengCcP8euOoQIYXOQlHHfh2qcDZUrXww77+782dKuVCPhFjH1HwrDCq+PO0t6NlHKcj
	 vlx86KUkvlY+J3IVn5gMvmKCj9yJtHM4HKJBB8CaE8bmIfFv1q5YlFV8KRNESt9Y/eGq1
	 4SH3f3pd6nNMXD7HouXqEZs3d/65rLEN1ur+1cpx5tei4LDSQII3HHlwxfB4Je4CzKArQ
	 YjWPoPTX5yGytz5Of6bmk1a8su2gey54dzsTymhb0bwXG9vwAKY+/zuK3jlPT9RKBdVmv
	 GNq4X8GRP4Fbz978aLsnWh9PHDqI8Gd1qCedRhwgfgay13XAPF6lhmkmi/H/iOp1hUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A458606A68E
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A458606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so656825f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 09:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528714; x=1798133514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=rgqveNuWEqxQRwT/s0v9+VQ89A6/3+XTVurEJcUC/aeLDSxODfdcNJw7iE12LcXoyf
         iSOfI7yehUC6NhYd7DskLHtOmgXpyPzFTTEviXipw+moPZ0Udg1BoY2nKlGqhXakhA/2
         8wkW9hkJKO4Vky9KnkTcQKJF85n+xu90NRg7qMO3deDH4KW2eWtRkEvVtipZvxdsEmuw
         FCnrJGuUY5u4/keLxi3+8yqCX5y6bWreViO+u8H1+VFXL85NZEG+jQKVcF3hVMBWPEuF
         fIpnLzv7CRPd1+LaLEUd2JzJvQnaIIo0t/NQIrYWIX6LGnlBDuIAMX451sbHpJrdjxkI
         I+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528714; x=1798133514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=vTpkFkGhqs8JEu1fZk80PQcMiVx5HKhCzDeyXxksihhs7iQpAUkPIbQrJMnT6wkA3t
         cIUDR8nlHhhDRcM/E2btSWXPEbHjt9DsdNK5T/HYOIOEtPyzppFtd/sU0dnv8qQEiGfC
         qc19Z5ZsaWhI5bq+wGpHpo4dCFs2kI3GgSwB3X99p/iX9l7OabNJbCzaQ/bzw/wBMW8V
         J2BlfR+uhWyvd/i923Tt/kZ9iJKKYzip3oCEY2Dd/Ocdn00WNa/CNGxw7OqwB0yA69QP
         SK1arC5r1fjw7VkcXLF/gIe86xy6sGK1ZZ8o3EdJyVV+eQpGkGx6pylACzXzsjgJaXlh
         yCtA==
X-Forwarded-Encrypted: i=1; AL+hErFTTy8XnQFd4lc2DIGAH+fiZjd37C84sg0UroeG1Be7aq4pMCth/ZdWr8T5lyhxGGAv5YLF/qSJ1Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx02VgcHYvNJ45/11UsXvjisX/ngHXKT9IWDrSOw190QWKfIYB
	sFofQwJE4lyDHje6cTlxmOCMHvLSZd50Xiq8rX9xVDo+YxqG0hH+vbYH
X-Gm-Gg: AZFdTZe+xeFBMk6wIzVsUdX6E/PjlyVI8fEEHJg/P809vLO/nij6WAkMUZB3ocPl0Vl
	CUh8C76RN6T6ziefq9gn+zgznToa7c7c7MkvNJ3FwGPohmN9paxY49nFm0Sv5jwLiTcJ0nnNFf1
	k7C5fdeKz4QMshg0FYa7lFU6qtKlwiDI5IxmLCHYfwCDteWhSnKkL7Wjz2EohrsQprkiV1aPZOd
	3y1JLDgH09ULVFcVRAaWp8EJLghYADf0rcc37v2w1TtoyuhBguryX1xP7ZO2U7jk8pFIUjE+iYR
	TAn/cFiq+to9vOZwz49Lz83aGLutnGo8whW+U39CTlrN+mMfd/AY6bN5bSYFIW729lnqjOROx2m
	z/MqT51eRJ/wGMr+n6rXsR8ZmYfcRV/tAW2UeuuJ5QnbVpoR24L5mL+po4MejuUCY+o/vS5ettO
	DOOtxt6ZptrZkHq8KB33/c+E9CUkVHPE42LSUnjcU3p3h13OBIn4chHJ2+RE8x/msifFqH9O/O0
	JVGpxfkLchoUsv8bc3oTFq3O0MxY01nltT6Qe8kgL6GSurJmA96sBVS00XvwMngs99TyqulUpaP
	6f7oYRZs/TmIS2o6ILWZ+ExPJEL5lcl8U+qVd4cV8dK45oLD3QWtkXjvgkx0iVywcgi8vnMC0n+
	tNR+dSAzMOFCl+dOavPDWi22KK/EPvtQpO4S3LDdquJI4PfPptWOo/RXtoJSMxOY=
X-Received: by 2002:a05:6000:45ca:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4ec1e70a006mr3584009f8f.15.1797528714052;
        Thu, 17 Dec 2026 09:31:54 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm13927914f8f.41.2026.12.17.09.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:31:53 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Punnay Sharma <punnaysharma805@gmail.com>,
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
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 17 Dec 2026 18:31:52 +0100
Message-ID: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179752762327.969794.12324754289861664185.b4-review@b4>
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com> <179752762327.969794.12324754289861664185.b4-review@b4>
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

On Fri, Dec 18, 2026 at 01:13:43AM +0800, Rong Zhang wrote:
> The timing is not very good. We are close to the v7.4 final release. I
> don't want to introduce more non-trivial changes this late.
>
> Meanwhile, Punnay Sharma is also working on adding support for Fan
> Method, i.e., custom fan curves. I'd suggest you coordinate with them
> and add Fan Fullspeed + Fan Method support in the same series.

Makes sense, I will hold off on v2 until the next cycle.

> > and pwm1_enable works with lenovo-wmi-gamezone unloaded.
>
> What if the device boots with balanced mode selected?

Then writing 0 still succeeds and reads back 0, but the fans stay on the
automatic curve: on 82XW the EC acts on the switch only in custom on AC,
and without lenovo-wmi-gamezone there is no platform_profile path to
select custom. In my unloaded test, custom was already active before
unloading the module, so it only showed that the HWMON path itself does
not depend on gamezone.

> I suppose the limitation only exists on some devices, i.e., not all. I
> don't want to introduce more DMI quirk tables, so it's acceptable as
> long as the behavior is documented.

Good, I will document the behavior without naming the specific model,
and drop the first .rst hunk once your v2 is out.

> Why two flags? You can multiplex the same one at probe-time and at
> run-time. Let's call the unified one "expose_fullspeed".

Will do, and I will fold in the switch-statement integration, inlined
fullspeed set calls, and the comment on the valid == 0 check.

Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
devices (without Fan Test Data), so I can test your series on it as
well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
and send it for you to carry in your series, or post it on top of yours,
whichever you prefer.

Thanks,
Vladyslav
