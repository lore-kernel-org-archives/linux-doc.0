Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916476;
	b=0p06RcG1zlBgzTvUug3MymdrVYYqRZYXUXX7ZC3SVOSqAY4AVJgTBZGNaew8//pxvb86
	 YMqKRR5Zl0/X30mefTUbCasyUBGw4O3TUSQLV/7PdaMUDQYC/3fehJBiWUpIqFwdE3PIk
	 E67FzUc4XJ/3a2B87eXgNW1EW3j4MyBLCo1fSn+WHJs14o4J7oH7oUFo0Kxt9pIF5dFDK
	 1X2A2Vswlng6lrfpJoz+HVfuI8gVXGO5ojEQud1fOPuC8CRfEvB73f0w6/e+9GnnemIlb
	 +d8yVXDx8h8YRDsSyaVdrrcDZq5ZJQ48ORxYhtGctuNan1Q/6oSh4MXwl36a3xpOYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
	b=k+3oRGNe5wPgzptnFBM1rH4fbnuE/5P1noajjPGnc7RUS4LX7OWif4qE/JMZ2UKiyVJs
	 uYCSUz+7YF7lOFnzIhV3wLFi80WZm9qbuERoOrtP6JfQ2hQDXrwK4lKT2lelJWQKvvE8k
	 sSGp2OUpPUHJt52Ryclh3cIh/C6cVwsDghiS5FCQbQWQyRD02Q9dhRZMXGrn3q6rs/Gi2
	 B21pkBMAqRr4/oastIk4ew/LorAiPZCjzF485B24n9+4YWo0NZMIT8++M6Sw4djyED2Wy
	 R0XyoSM/TMcvKNT69UqY8UbjxZgzO+4MRymLNRCBctseCYGO1jG2AyrPqKlGs96QQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92844606A685
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92844606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f20b304c0so841299985a.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 17:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916475; x=1796521275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=ABIjRcotmqV2HvCpRDSTCWf/yBpO2a+90YF88DNdr5O07BAYqKOsxLETomLzCD8pp3
         0fuRHXZt2hYnBidy0gg4JOWoL5nhC3b2ww6H9tX+tRpYrShBsrzzNRgB2YOhu8CpIP07
         jkyTox834M0cHff1vR1EKxkZlqfbJ3FTcfx1SOIynpKkLSFHllpL7JA30svborM1x8Mx
         xkKkPndVukX01PrzhK1Olo+jeMDHY9zT/35465BmnyEWCZv+MOXfaLGcdOeCyxsN0/es
         qzb/Kt1yXMuEvMeqlh+voNR+/ECph26qQvv1uJKAUcfsuaigWTFj1StwC4O21fjTROnH
         TYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916475; x=1796521275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=P9oebCQFxqt9zDn553Xq5ZGF08VpKYqlA+U7KbLqm7+GcCe2G5gHmYhvbKV30hBsGI
         HADDvwsFuA0RaFkcsp8zgha/l4wp4TqCXImYcCoagbRJ/QgQSLc5GzYHv43ORRC+5IMI
         tNxC5Eahz/jT/SbMSzKFiKL27XaO0o2kVWd9fAMpK8imNIhZSR0YSHX4CYNpzBHnjdNc
         AuDfWf9FPN8JbwvG1DKBlJt7vEMKxgVHXuqbTOnXm9wHb4hd//v5kq2G6IMuwKorI0ME
         mSK/xuArOGXWjXHCWfBsXFFmDP2aISaZh05reZ/0FxFKIjxl7gwhWSzvbnpjlmRTyzHl
         Azww==
X-Forwarded-Encrypted: i=1; AL+hErEdS1bx6BCirN2VmqSGLw+adS0Fdne1YJCnPK8H0b5wWNm2Lo73lreXSONpQ7DOcTf1dljhrQ4h5nA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pzz6NJZodaAljyITuAYFNArg4ry7FHkQGgA58foI9pcxgUj5W
	fqOJKG+b22DLZUEgDajBH7xt/wXBDbXH7P/hblteGXEs6kzJA2l58Xxd
X-Gm-Gg: AZFdTZd7gbveMtuFLBrOqJ02jdV65xV2yebSicHf8E+2pHHxbXzxpmv8nF4Anh/MOzM
	x0z0wD4cSzal+dxFRwgzIi+ixqvNjsKMgwLO8zH4IRYI4ObEvy8CGRijR8YtO6fh9Z7inrzJNhh
	fiUu1MGlKISHG4hS1u01GYtH+QcSS9WqBUVoLp8toGL71X5YOxhkz2yU64NBk+xjHsvDYTj7og4
	VDHUwztft9kQrVo+MfqpLk9Iz7mptQEzCkY2xW63LGd2lChL5uLVnq8Zm7PfWUv8kVilGjilmwy
	8mifUorK7WvcuRJvVbvnpDi0N9X6kFrI1KHVlop5K4LfpCwRgtro8fXZYefgmHgYmLMSMvNb6tP
	x8FS9CSgYBMo4DIsEd0dp4vCaCjdmdkxnGH+OZyT2U/Y4XFBJTtmRgUfeQyUkxhWPqYhRah7Y83
	79Oxl2qZY8EoQrEN/v3FwthacZbL11yHO10k6uAL6oHvXn6Ma1L0M/joo4jwyfVmDqJE+wvr9QQ
	2Zv4S4LVtDg7jmsv7d8z9z9ZobYRZbIBxmzW6sPil0t4Qld21OJuu655lDAvDIl6VMRKS/1A0hH
	84olsffPIQdEN9hsi3rMbT1dol/YHDxvanSGB5o9H+vYKBWS2cCtx1R0HtcNRiJKD9qrzJq+mJ3
	sXNTc
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5236024885a.39.1795916475510;
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2016757685a.34.2026.11.28.17.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cachefiles: drop the remaining histogram documentation
Date: Sun, 29 Nov 2026 04:41:13 +0300
Message-ID: <20261129014113.57320-1-ndokutovich@gmail.com>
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

CONFIG_CACHEFILES_HISTOGRAM and /proc/fs/cachefiles/histogram were
removed together with the histogram code, but the document still
describes both in a "Statistical Information" section and lists that
section in its contents.

Fixes: 6ae9bd8bb037 ("fscache, cachefiles: Remove the histogram stuff")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 .../filesystems/caching/cachefiles.rst        | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/Documentation/filesystems/caching/cachefiles.rst b/Documentation/filesystems/caching/cachefiles.rst
index adfb7d079027..8c3c84350a16 100644
--- a/Documentation/filesystems/caching/cachefiles.rst
+++ b/Documentation/filesystems/caching/cachefiles.rst
@@ -24,8 +24,6 @@ Cache on Already Mounted Filesystem
 
  (*) A note on security.
 
- (*) Statistical information.
-
  (*) Debugging.
 
 
@@ -423,40 +421,6 @@ for CacheFiles to run in a context of a specific security label, or to create
 files and directories with another security label.
 
 
-Statistical Information
-=======================
-
-If FS-Cache is compiled with the following option enabled::
-
-	CONFIG_CACHEFILES_HISTOGRAM=y
-
-then it will gather certain statistics and display them through a proc file.
-
- /proc/fs/cachefiles/histogram
-
-     ::
-
-	cat /proc/fs/cachefiles/histogram
-	JIFS  SECS  LOOKUPS   MKDIRS    CREATES
-	===== ===== ========= ========= =========
-
-     This shows the breakdown of the number of times each amount of time
-     between 0 jiffies and HZ-1 jiffies a variety of tasks took to run.  The
-     columns are as follows:
-
-	=======		=======================================================
-	COLUMN		TIME MEASUREMENT
-	=======		=======================================================
-	LOOKUPS		Length of time to perform a lookup on the backing fs
-	MKDIRS		Length of time to perform a mkdir on the backing fs
-	CREATES		Length of time to perform a create on the backing fs
-	=======		=======================================================
-
-     Each row shows the number of events that took a particular range of times.
-     Each step is 1 jiffy in size.  The JIFS column indicates the particular
-     jiffy range covered, and the SECS field the equivalent number of seconds.
-
-
 Debugging
 =========
 
-- 
2.43.0

