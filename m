Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584348;
	b=NSppkJI+B8XHUYHLYXlsYound6J2P9OZkvIfFpUnVetumE+vYvYSCAROGkpn6Z+C4GqB
	 NHXEat2AQ4u+z25kZOjz87UqYBrKaTmx+EQv+2WjOZIyNYSlgFw6kBmG1nYNwe/hM0fQx
	 8/8az0UV4TyjsyyaU81dMnAqftNE9u5Eppqdf4itAh+Xq3U1EHEJYd9dRdRiIH1/cTR9k
	 aWCog0ClhMVWuzWvxhikeT7hEpZORUQx5i4+x0Nw7Eiw+sXdKnDgPjS6bIvEzqmnb+tOd
	 o9jn1Pzb//g5PRQ1pZwhvH0n1yjypRAIvbeXphzuerIcrqC5thNgF19hB9CqG5w+VLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
	b=bzkD0w1aUO/FtbAfxCbdw9erccGbmMYUXkguM70HEca9IwJB0M5ER4nXUGpbUL8PcOZW
	 nv0SllyCs873nAQEwUCJ0olW2ZOHAPytmRsMdPEFFWIS1013rxMEdvlh4GHCKR0dTSzdl
	 YEMXcpfLPYpb3BwV7WOtHTeDqpeRW2J+XPnQ6lW1qewij2fsE54f+7p9VuGKsMuiD4HHT
	 h7qf3gDtR3wn9EnS8cUJg8Ux2fk5vDPLCALvHH+0LC9cBV4b6TRbCN235EtoBm7oDfbA5
	 1qU7yOi7yz0NU3i8StxX5NJhqk5pYje33gyysz/HUjmokpBWVeF+D+Nb+0sxCpvLbqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0556606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0556606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1152237e87.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 00:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797584346; x=1798189146; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=d484Rpc82nXYuGFcI7nEzQ1dZb9Cyjy3h0FtM50A1+SpM3i9G3bcJ0uTJPLYXYkzlk
         uCcanYv3w9lJSuqgTuFGYMTEdbasAEze9G7DGMd/UZw5Vw5H8wEsrhD/O5ipu+iIOYMc
         mCl5irnrQSP8rAc2cNKf/PJ2mQN9VnUNxxG6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584346; x=1798189146;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=WwD4gBkBB78kota622aPfeD1DnmJMqhyj4eogP6knTUUpeFQA8wrq7Z3qtCVKBrf1o
         7zTZLUgpuIU6Yi9hySMuF8+72QH1JhbxMULaH2SYJmxMOX1DaZtxETN1Dd5gX+6bryud
         V5XBsJPNmThxWyAEdUTLXhQoofsc16qBJtGu++u6IU+xH1LDwiW+GIyzQ3H6pXJdk6qV
         c9fJQBUaoJtkFMs5OyH0VWW+EDJsqpNSWaGKBbzM/YAuuTtY+ciJomL777BZAVtxzwEC
         E3kLjdBWtcIE8VU+TlGmNklZPDP/yrYjXayJ2ZKS0q+IJg51E8fe0itPZx96SfYcXpY6
         EhrA==
X-Forwarded-Encrypted: i=1; AL+hErFaMmE8e+fEbOQGeFoOM/OB1OwAYZo4TXD0YosYPQCcue7DNFGGKHxiK3a7ayQ8nq77to0FaaEhl64=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgsXtc7m1fN7aXhQk/vmqnM1OW/r+3yARSAVoxtWTGdu8HpsuI
	sS5JTl4MULmSqFaKW5oskPoEXzn1MqYDe3qGdKJK01IRsTTc63gYY07ksdrJNj+FPw==
X-Gm-Gg: AZFdTZcGvNHAXhJ3+sJFXs6w4ECIun39M5eqM9mVDUCFxPZRYU29EMM1ANKU4osY8Bf
	QGyciiddOutcVAOvjLvnhJgIUPBCwh2CagwqWdQeQgyC+433auMNC0PqtUusmyO5jbFzVXNSUjo
	0D5C/MOiDBWovH8KMR69lSYEYDnWj9OHwQwUrGegCtKbGM6JJq7WMwpFm6XXqjoOQl4ZFWNFjfG
	1K21YMZybs30OOD5x4C1UAcXSigy3Y2OgmFKdF8la2WR3tBYCxx0dxKvGCB9xwjKTp0bFoIaGvw
	VnrIwUP5hntFtTY3fyGU5iikTXGNSJq+2tuBYKLOFVUHVQ/HlLyEpbR4NpCOlzPtY5Bkjhi6ltw
	ecRLxEdCAex0F5pJM+Re+4ahXrMF0bzi0CRhjhZow53TFy8AAC3owybDhEoA/VIHXJfS92kYXq9
	XjFrpKkQPhyDe6kEO2OadOd95LwFzIU+/yhK57zOkaSzaYKghXG64gktSMXap21EAwVLmRoSfn/
	XNfN1pFM/HSlJ6tdla8gkc9RXQIteX3VliysL84K9CxniS3AwACkyBh84XdNKAUeRshqZw74PXX
	XiUTjrReV8EmEenkrN2Sns3wOn6M4sU8qQLrSv8KwrcW/z2L3DgjUvxWT/6S7jcL+hI10+3qZpr
	VVtNc5U2f46eb6IyxKiSSpkk1Unz0QCI=
X-Received: by 2002:a05:6512:108b:b0:5c3:8fd0:4b09 with SMTP id 2adb3069b0e04-5c55ad8b70emr1232125e87.17.1797584345974;
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm18725641fa.33.2026.12.18.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH v2 0/2] usb: don't build of_usb_get_phy_mode() into every
 DT kernel
Date: Fri, 18 Dec 2026 08:59:03 +0000
Message-Id: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANf1JGsC/22NwQ6DIBAFf8XsuTSClZCe+h/GA+Cq2wRpQEgb4
 78X7bXHSebN2yBiIIxwrzYImCmSXwqISwV21suEjIbCIGohueAtS9Ew653zCzNDKxt1qxulJZT
 BK+BI7zPW9T+OyTzRrkfhMGaKqw+f8y3zw/sbzpzVzCg7tkpqVFo87By8o+SuPkzQ7/v+BTItI
 kq5AAAA
X-Change-ID: 20261215-usb-common-bd56384038a6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Make of_usb_get_phy_mode() build with CONFIG_USB_COMMON instead of
CONFIG_USB_SUPPORT like the rest of the usb of helpers.

Now that we have an of.c file in common, move the rest of the of
helpers there. This does not give us much besides nicer code... so feel
free to skip completely.

Testing
-------

I have tested the following configs (on x86 with gcc):

1. USB disabled, DT enabled (allnoconfig base)
2. All modular, DT enabled (defconfig + COMPILE_TEST=y base)
3. All built-in, DT enabled (defconfig + COMPILE_TEST=y base)
4. Built-in, DT disabled (defconfig + COMPILE_TEST=y base)
5. PHY-only modular, USB=n & USB_GADGET=n, DT enabled (defconfig +
   COMPILE_TEST=y base)

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Changes in v2:
- Add drivers/usb/common/of.c kernel-doc directive to
  Documentation/driver-api/usb/usb.rst in patch 2 so the moved OF
  helpers remain in the generated USB API documentation (reported by
  Sashiko).
- Link to v1: https://patch.msgid.link/20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Ricardo Ribalda (2):
      usb: common: move of_usb_get_phy_mode() into usb-common
      usb: common: move remaining OF helpers from common.c into of.c

 Documentation/driver-api/usb/usb.rst |   5 +-
 drivers/Makefile                     |   1 -
 drivers/usb/common/Makefile          |   1 +
 drivers/usb/common/common.c          | 160 +---------------------------
 drivers/usb/common/common.h          |   4 +
 drivers/usb/common/of.c              | 196 +++++++++++++++++++++++++++++++++++
 drivers/usb/phy/Makefile             |   1 -
 drivers/usb/phy/of.c                 |  43 --------
 include/linux/usb/of.h               |  15 +--
 9 files changed, 213 insertions(+), 213 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-common-bd56384038a6

Best regards,
--  
Ricardo Ribalda <ribalda@chromium.org>

