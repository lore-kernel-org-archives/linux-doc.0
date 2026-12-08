Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700984;
	b=SyoyWVXZJVToFGfNMbeu/oNttcpM5aFrpDvpqnMrXBErwdL+NZ5WBAGMF4wiR7vVJtLi
	 W1p80gZatN9TnSb1MqvXQtuJhb5uijJzaLflOSlq5a/zPT6cv0vnTA7je9jh/AdSStQEp
	 RMlApn/kXv028y4ZXJhQrVMeK6JZKbPo56fgw3SRiBDkRyLhcLKeaIfOQkT/6DIbGpwZR
	 nPijv3pMpVpu9WiO88sz4ANxlqs5v5sgyjlFXhUJH/eNZ0q2ozbEoiIEMskrAnZDgk4/S
	 2B1Kfp1dQC5pRXYxEipUuuk/YHBS4yCdj9m+gB0ikQAB6BsqwgMhmgQKA27/KBrN+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
	b=Xml+EMbv+vs63xTJipvikMxOC2n+BSUvvu0iXGorWOFhYnCiZDqk1lyIdOhFxKzfaJ1c
	 ViPxDkwhq6j4VDDVSgFihjVrFiu09Vgh7OyX/K8Har68eWCe/bwv+FGBmjfaVZ2GB5nR/
	 iakVkv5Yg/86sOy9Frit5Ab8mWjVa+FhCjz1shRHrDJlYgByo1KDSf1+mccLccELEOxBD
	 ZOWmPlOKHrylrn4MzVNslPxYrPj8bYS7wHeqEnJyxZBxt8icKESjrnDuJ+K/17e0oS8oi
	 Q7jg4j7Iff0JYClVUkd7IVfEX6zf7v12GB3XVlIWGxj6DCaGIg3Zwa6b9j5zr/Adgmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733D0606A688
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 03:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733D0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so237630eec.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 19:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796700981; x=1797305781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=aMJ651pUEY+b/6Hgm3VdcfDYQs0bdHgoboVULJDdBoSbQtHGnd7EM2kjVOrx6Tm+yN
         XzCbneR48kYOgrv4YYK+VOnfmUcE9kl7AKiaEvmsbPhoFJPcZv/sMePucinaDm0Nu26C
         J/MSqqVFvpYwPJKo7PSZGZIpZr1jGqGOMMKS62ptpVfntlacld8E47aXVyTlPvBO9EG7
         m2pSIW9f5nYGD9RTDMTWU8M7a06qmBMZ0FObpkb6GKSaO0B41Ks0+BLDn/EC8LAOgtaT
         Co1MaS+FKw33I0FSnJEPdxuML+y0r3xf6noSYO2gUDrYxhddBRcTcyJjPio55Mbh37k1
         Vy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700981; x=1797305781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=gpHeq/KJhkqpugAvdSeyjCwR5+YL6sEH6Rxvbg/AszI+bjdPL9BfvDGM6LtwacTwPi
         hl+BChCoHYyE6+QTWjYxB1tPlxJWrkpGt76Ex04EYQYQjN4CmTJv0uMP4/vUx37eQPoL
         2EaOeW0iXDWlQi6uWcZl0NLY03wSFHvZk188+T8uQTBtW57YoOtWP/uLLE5KpnDVmis0
         cekk4pZVcfYa6tAGVMVRVVPOmr1n/Ur0VjONiiQ6ajGuvgLh+2jovq5A3xS0RXnXuAFm
         O2ex4UgAvvfg4iTLtmQmNZmAAsZ1sC5av6qe4yP2cdxJgm2m3lfuwgqeoplLhoSqDyNh
         lOgg==
X-Forwarded-Encrypted: i=1; AL+hErGkl7Ch+SZCP6AdOZmIlc3W1QZ+B+oCxBBiym7gPDd9Vbtn8w+x6PXIh05nwvG3+iRwYIYIXP/Pv04=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IGj3ZIeE5LVG/+bnsVgzhaV5Uy69R5zbjc0ZpEqKOVDP6qGLq
	L1Wuat13Nq7vA6mEKXDeLmZx+7VXrczRwZFgXAzVmgsPclLpb3ae3YJr
X-Gm-Gg: AZFdTZfuQ440NrRtn1mG+mSteCuenME7Q0eGHCIctm3R7t63okhn1wrBsl4v2e1OZ5o
	qoUUhJLpPdJSNtl0aVwdnYjzK9a94kWuRuZvFk8KfL75t3/+0cXkzt3QtWnM9NtzLbLI0Xie44P
	wB7KTmPhqGaRph9bgQ33QWVHWdUzoAaBfmrUt6J3Xbue19mYxGA0BbY2T5w6i3iI97YxYBwWf09
	Wn3BvljOTnlG1N3No/x0IxSO/i1VNk9ANx4zkl8kseapPyTPRUA85ls6noQP9NYKOk31nIyCA1V
	BKVKPInNS9+afdwxtM2LVgRtdI0LvD2BjovOF1xnlDyUas4bRgdyaRgFM9lYLsxlHSxNMTuJr8D
	s3bdv2vi7aHpWzDOc3Po/gUxPbWRbSyFwrOoOm5GmQMpPshYXpFp3h+fzhwVuBI4EiVczhC+HqP
	3nCNJohEje7eh7a8T732lUV42CnIGMn5j16GibnNCiIbRIv7rVGRhx5Ea78IRG6lei1MJ1wKfCe
	uGJJQHE90di8pxAqwnZEjgBISCQCyNUdkHuJyIs7UbsHiH2ZpDhcX3HwVE7zbw0yydbTNgoCkJO
	xev4DmmJPgx/A4sAkp3Ykwto1oEy32KCnQva8WC33pwkdIWvBE04vydAa+7howT+KeY7oMIEDms
	T1a2FBGCsQJ9It+jY1U7GgdaL1W7r2gyrSqbXMQnF8COzENBI5etAF/gvtxMNK9SI0I9OZ7tLhh
	5hFXY/GmvIF+052KMZ1rg=
X-Received: by 2002:a05:701b:220f:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b5d7104ae6mr11494617c88.12.1796700981391;
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm37345803c88.12.2026.12.07.19.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Wim Van Sebroeck <wim@iguana.be>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	stable@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan Corbet <corbet@lwn.net>
Subject: [PATCH] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Mon,  7 Dec 2026 19:36:11 -0800
Message-ID: <20261208033612.54289-1-enelsonmoore@gmail.com>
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

Documentation/watchdog/watchdog-parameters.rst documents the parameters
nogameport, nocir, and exclusive for the it87_wdt driver, which were
removed in commit 1d7b80394c48 ("watchdog: it87: Convert to use
watchdog core infrastructure") and commit 893dc8b5c978 ("watchdog:
it87: Drop support for resetting watchdog though CIR and Game port").
Remove these parameters from the documentation.

Fixes: 1d7b80394c48 ("watchdog: it87: Convert to use watchdog core infrastructure")
Fixes: 893dc8b5c978 ("watchdog: it87: Drop support for resetting watchdog though CIR and Game port")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/watchdog/watchdog-parameters.rst | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index 348229ffcb43..140cae872cf2 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -267,13 +267,6 @@ it8712f_wdt:
 -------------------------------------------------
 
 it87_wdt:
-    nogameport:
-	Forbid the activation of game port, default=0
-    nocir:
-	Forbid the use of CIR (workaround for some buggy setups); set to 1 if
-system resets despite watchdog daemon running, default=0
-    exclusive:
-	Watchdog exclusive device open, default=1
     timeout:
 	Watchdog timeout in seconds, default=60
     testmode:
-- 
2.43.0

