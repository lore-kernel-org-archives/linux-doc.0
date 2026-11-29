Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929114;
	b=gu4tMUnlhtHcx9mGbscu3vdsjWXt61enhq41wThR22C67V7SUvHxk+immdCrlx+7Bm/A
	 pOwlK2OBlda9ndSFCleWTs5JO2KVmhmsP4dPxdUbMYpmeJA9AhnsKiH5dnn4x2CPCOXbX
	 NCxVxhR24KFRbLfZXVvqXEu5P8y/mQK8sKf+p4/wif3cvHuMXeAq7/UAj6j6SWpmJ/nWC
	 V86h37Qrw86+oWbcVcHZ+WIYEqmXKUIftTjoq4YFdZfEJ5A1ZsU+F8YD6wxdvbX/JFPrU
	 xObxf2rO3GbtKjqQ4z20ux1yaPja9ULBsG4BwvVmMtjFPwVrcQTKmR4fxOiKpbexPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
	b=iU2aeJhBFXkzBysLHotl/n4yPvDchT4PiQ0lV1FIEIqEmvcJXdBMKjA2NUwIoZsXQuSm
	 +01bJgPPpXhVh52zlQSAqeMRt3KhSv/B2HDS1Ah+6B90aCpdok3IbBWMKcBrD3MWO+lW2
	 UdhZbOUha/NSEsRsYCsOmUNRVVW7yqKBROSR/+WwSdR9e55kas+IzaPtV4YVfMol89tuI
	 V7jOYmxkdD9eACbXFubOmnAizDlEIs1BuUZ2wnyz/oiGawuKPO0WWjP7JIKepdjwba0Qs
	 ML0mRimzRWlBCMqiyJUUmrloE8pcqy8VbQw7KmQUPG4bdzq1VmJRFgJPGCINx3eG2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5BB606A323
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5BB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso3563223a12.2
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 21:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929112; x=1796533912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=pquOkONKkIyaLTb1sbFgzSXqJMBFQ+RUsVsbwlK8iK5RGYNbaoGjwcl8GQuI0okWWm
         1GXgOHBF2vjjpZag14jUJdXl8STGu7sboAVpGJ9nvOoOBYSktKl+UDWfRG7iSTr4SFvN
         44HzhaY5vTnN8BiKyV63YVVHNj733jLNC6pFO5vxN8l/Pv3FDoY+GtsvJsSMPrOI4c/a
         kIJnZLCmCFIhNTmcjKKPbeJLyF8EgoL0r27GF+F4XkhaZLl/qrorP0MMHn2YYKDNj9tu
         NVErFkR9XmFbwTpwNDYyvnOohXCKwHyGAr1vFLaWqE/2pEZHFq5IiO7PSvbR8O5VmOfz
         K4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929112; x=1796533912;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=1zSDZCd/CujtBf2+JcUHIBMiLoB6OidUt5ysO2WrnACnjw+FEk462qJS1X4s9FFry6
         QQO3pVzTRfl9yFOitpkqX1GBOkLmrWbxacntpQvvoU49fTkCFliozi5oeU1SABZ36CCh
         gmm/Ze3ee0XFqZbvQGSYx4YZ9+55xdRqdnG+P9nAAsP1ZyMsmF4Aymlt4LU+eU+PEQrw
         SbZrigYNkMvxRpSHvfBU5PySstkme6Elp2KDIp2gyBnuCcaq4gxtOtntYRTC9p2rxhGi
         oDhOTb2YN+niGRkDL2DDQ3oKndX1bmC+GqM59x/alL0I7D7iANNckH5F/R+yigPB9sUE
         dALw==
X-Forwarded-Encrypted: i=1; AL+hErFs6MgSXoIRDoPoAouBumRr5/RBGwj10NJplR5ynWgdUuQLLeAbGzEu1ikqhMKLaGBs8sMexOB7HGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NG3YH7MqGbkh1PXuD0hBlp/0i4jj9ka15FNOgVZgoVcf+L/Qk
	esOIQFu7V5ZOqptQibTbSciBinaJ9dobFg+5mbxtBxmxOYmU6KucHesP
X-Gm-Gg: AZFdTZdMbtIoPiBAWZBfJoEkvjCKMXjEYX5OEj7j1mK5RomMzJhkb2DtfQbgBjnimwT
	J2SEHaO73LAedg0gLzDQFmBBbBXt7RFRBPV1btuN9fCFAG5O3FblGLgyjAbqj4kNnJ46UHXjXON
	FRs7IEcpEyOCNmVGKP+kUq8UV0JH57ylMJFhXt723nvnOvv5zRAlE3hsdoZhIxHqUDkU3/ld9fs
	0Wl9fHEQNGUmH2BprkbZxILs16D2VKcW8lkiN6wtKsIIu8QX9kSAH4CoEnSwxPJBOXzP6SC6Rtb
	8xV+qMTr+5LlkuKBKV5F2dTTM5Hut8O2hba7kyFixfR+K/6pIqCrBp0na6yU1+eyffxiUPuXco4
	4HCNO799dKkOAFoe9D+mA1O+K+YT2SZqRxN2HV4AG07pMgqqZGJziNoMt0C4s4z2Niyu53xA9HU
	0MfYhN+j6Lu9HPczEC4X64Tfl9nrkQapcYUVspkZKcN/npxJSNKhj+wwT7IBWWRjaPN3stYtE7g
	RYGcZQn0vfOE6sTvCgAydWOpuAYIIHw9zW/G7Sl5oxW7A8uOnb91AuoNGZ4FNMQgr8ZwprDZIId
	tO79ft/vrniVGHZcFatrMvoEdVAEPTo+inR+6JUyF5hYARcIux2ajYt7qfIO5AUzoawSQW++TKX
	scAfvkw==
X-Received: by 2002:a17:90b:5407:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b41c8fe453mr31375337a91.29.1795929112439;
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm48993705a91.12.2026.11.28.21.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Guenter Roeck <linux@roeck-us.net>,
 fuse-devel@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix spelling mistakes
Date: Sun, 29 Nov 2026 05:11:48 -0000
Message-ID: <179592910887.2222.8084251064997207106@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Fix three spelling mistakes found while reading the documentation:
two in Documentation/filesystems/fuse/fuse-caches.rst and one in
Documentation/hwmon/dell-smm-hwmon.rst.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
 Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/f=
ilesystems/fuse/fuse-caches.rst
index 0778dd3d..de1a452f 100644
--- a/Documentation/filesystems/fuse/fuse-caches.rst
+++ b/Documentation/filesystems/fuse/fuse-caches.rst
@@ -156,8 +156,8 @@ in several occasions:
=20
 - When a new file system object is created (e.g. ``FUSE_CREATE``,
   ``FUSE_MKDIR``, etc).
-- When a lookup is sucessfully performed.
-- When a dentry is sucessfully revalidated (``->d_revalidate()``).
+- When a lookup is successfully performed.
+- When a dentry is successfully revalidated (``->d_revalidate()``).
=20
 A dentry expiry time can be set to 0, indicating that it is stale. This means
 that a ``FUSE_LOOKUP`` will be sent to user-space then next time it needs to=
 be
diff --git a/Documentation/hwmon/dell-smm-hwmon.rst b/Documentation/hwmon/del=
l-smm-hwmon.rst
index 3e4e2d91..243ecd2d 100644
--- a/Documentation/hwmon/dell-smm-hwmon.rst
+++ b/Documentation/hwmon/dell-smm-hwmon.rst
@@ -180,7 +180,7 @@ models/BIOSes.
 For performance reasons the ``/proc/i8k`` doesn't report by default
 the AC status since this SMM call takes a long time to execute and is
 not really needed.  If you want to see the ac status in ``/proc/i8k``
-you must explictitly enable this option by passing the
+you must explicitly enable this option by passing the
 ``power_status=3D1`` parameter to insmod. If AC status is not
 available -1 is printed instead.
=20
--=20
2.47.3

