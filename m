Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774677;
	b=l3hnAzl6oqXMbVVsT6IJMlYFBWiZKBD4is3n4imYtaHVgFAlal1JcR3K0/HoPXEQgNNc
	 hZYuL4PYZp4eoLX4eap77zRi31kW7Q3y/O2OCGXy+AFtC3BZ+21GdNlQWKZUYMx8+LReh
	 s1OakwINuXuHpT3cbO+3RXBLNnPw82FoOIW/vvWAOHslrtR2o5wUYwUgkT0PAQw2qQT2s
	 Z1VtG+FcljHHwZDyH9pbicLEacgmSctFdMAxbuLWSTkHY6EOgflBWobG8xiOC/R0pDhao
	 p6bUsbLD2mrK77YdP1CeDzBOhf66CeCDMTU/wSb+lEI6Y57pOebAhUxeJTFfV82Godw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
	b=L37r0pN+g8eJl7GfUJDCl7P44OQkvNmfOaq0VDNaoVbb/5FD9HFDeLOxTElBgIPm0DDc
	 numAFnKZ3OvPJ0gE6nFEpr/RN5m4kNIeaUPN3UeRjWubNfQRKfZzFU4TlZfvXe97CTDiG
	 J7rzYxdaRRdD/SuIFcEAeuMvIkIEU5ObjjDDKbv4oPLgxV7M8bL9hfNtpUUjB/CsIahlb
	 AZLW98tXUdtbJgfc4/ZTFCB4Zsz5ESM2aUgKYx+wdFESFxuhIHLM8Pmf2tAbQBo407loi
	 htlOUpW1AS4/eIfR5mQomS0dJ1Z+T0LNya27abdv46bO1dGfx2swpHyEfAB90ltb85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8V4cf2u;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B603606A325
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B603606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8V4cf2u
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1993733a91.2
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 05:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774675; x=1798379475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
        b=f8V4cf2ua8Gvy+SYyp4k+70O7talz3Nt/haSluUTsLtqq7Q6MOXcfwRMw04TJYMH5l
         KGJdhHSLr0JfPI6p9MFTOIF9AWFd4Pf05OscRxE4GrX6XQY6aqdqKn2xz38ov2pd0YdD
         SKdLSqnKiLJSqnfponZemAB69AX22QB0Ke2oMr7QYmMtUSy3XvaC8fCeu3dZyioYh0Va
         /nKJPslazOsOR5FOA3Y9SNZcq5LnE0osdtWN807uApppws4N7piUIoN+kuN+pH1z+v7p
         c9Qnk0vLCrzUrESdk6rGUwd6qS+YelQeux/03WR9WLmh2/v4FBSV7z5THYcAbyhUpKxr
         aZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774675; x=1798379475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BydAvSDLs8KNDiNhLvAxmPKF8YKop/4sVe42m6S2qxQ=;
        b=uv+gbIsR4ldkx+4Hd63Jav13njcYpJ8WbdRkiXg3FeS4jn8VtPr3V79ozGUauy5S0j
         AV/a+hYOYMFrgGfGi9V8DjVujuB7ZPBg9F1XhhS9wKvQ66z/kwgW5jR+S4wzLvli9Scp
         NnWk4rrmPi4AivSUY7gCYsj59+VbvdIN7/gLoPnaIJYTZdfqCvU+1Xzyu9LBOFb36vk1
         DVt91QpfUoF6+EpMkBHNuyPrfyqMRC3t9lBgpnEvRiduoq1IJHjO3FlZCDiMiVLyvALt
         MLGwTwO9tN10+kekFKFCd2XO0jwxlLhNLjOiih7rGS78NFB/vMByJbx7WQ6rSVtbMvev
         lVtQ==
X-Forwarded-Encrypted: i=1; AL+hErE+ThIGdjqITsLN1Svt3SvL8BDaawiaG4ePNbvDkXFXQ9KgSRXbpIZ+BAj9181FsAHLQYaXeEjspwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj88k8AfHfQpOOp4tlLbM/1aMZM3cI7BsNeMyjArn8UXXFiIqx
	ZmMqritWcu+bq6bVwHgnCHl/1nG+hroreFeKDCA2xdnxkmACl5TS1Nf4
X-Gm-Gg: AZFdTZdv0dcePCwuUf9kt0eHBqhZPKEpUwMWJNrnj27OwspJfxOswh9nw4dPHMudwhq
	SO63Xtf9E5UOcC+pTtwwPVdajrJOzMcBBxk7Gea/bebgRohQEP4dxa4qIayXfm4YWx6z2zdeC7g
	vBswwP4oV37a6TqPZ+JAWl6wOXrhaE2FUxH7SMJYp7gByEzyiYD+xpll+LWIRDtV//poWh1ICae
	WAvXfyNhN789P8rCv4v2TtbH/Yo2vK3bOMqSR1qHOm4ghmXKbRwIM4dlxAwfJRQWBpeoGMAwzep
	WDdiIzDjWc7AbE/lTUjCQLOol3I99BOcrWeAfc02WFedu+6CBEQd1LvzpG+c80dKSLEU56G9KbK
	kKg+gO1zDk1F8TMPWSREXOOzqGzkNzGYTkIPU3ssrZgHC9yYigfZ/fs/KH9f2k7v2Ios0dAgWg+
	t73goiv1KdXcmiiKmLYuoIakjHJk9nzFp2Tg04z+W1JzPqLozR5jZRojop2UB9Z7jfbzfTTlupR
	k5ceVG6h8c2gCixJMu87cRI8sYKr7Ht+VN+MO2EYXJ+BtdckvkBdeaQhiyvD5dw7w+SmrP7SXl1
	HQRafnXnWobvjX4NTAoKtcKefnKt6DQFG8IL3PeM+y8OIagtjA==
X-Received: by 2002:a17:90a:e184:b0:3b9:b75d:c4b3 with SMTP id 98e67ed59e1d1-3b9b75dc4e2mr2735499a91.15.1797774675519;
        Sun, 20 Dec 2026 05:51:15 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm5516857a91.12.2026.12.20.05.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:51:15 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	gourry@gourry.net,
	anisa.su887@gmail.com,
	linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] Documentation/cxl: Fix root decoder sysfs read examples
Date: Sun, 20 Dec 2026 13:51:01 +0000
Message-ID: <20261220135101.462328-1-gustjr7297@gmail.com>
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

The root decoder examples pass an absolute path for target_list,
but use relative paths for start and size. As a result, cat reads
start and size from the current working directory rather than
from the decoder directory.

This can either result in missing file errors or silently display
unrelated values if files with the same names exist in the current
working directory.

Fix the examples by changing to the decoder directory in a subshell
before reading the three attributes. Use && to avoid executing cat
if changing directories fails.

Fixes: 2e2865a1d0c5 ("cxl: docs/linux - add cxl-driver theory of operation")

Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
Note: Used an LLM assistant to help review the documentation and draft
the commit message.

---
 Documentation/driver-api/cxl/linux/cxl-driver.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
index fd17ea5c444f..05837661829b 100644
--- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
+++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
@@ -603,17 +603,17 @@ would result in 3 root decoders presenting in the root. ::
   # ls /sys/bus/cxl/devices/root0/decoder*
     decoder0.0  decoder0.1  decoder0.2
 
-  # cat /sys/bus/cxl/devices/decoder0.0/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.0 && cat target_list start size)
     7
     0x100000000
     0x100000000
 
-  # cat /sys/bus/cxl/devices/decoder0.1/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.1 && cat target_list start size)
     6
     0x200000000
     0x100000000
 
-  # cat /sys/bus/cxl/devices/decoder0.2/target_list start size
+  # (cd /sys/bus/cxl/devices/decoder0.2 && cat target_list start size)
     7,6
     0x300000000
     0x200000000

base-commit: 6b178a07f250df126d1d2f156e6918d6bf166321
-- 
2.53.0

