Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634694;
	b=FI31AgZ5+Ij+1hWKWQRhHpDZNYk+emjlRys2bXmJy37lt7uI2ABqS7isFgrTmvTLvcSD
	 C1q7G2KN7meO4V7/NhCDJRNZjO2Ow1vy0fHPFXnJN4Lc/JnM9kXFt203yzZjmYjNhUO9n
	 pDZjGLw7cKYfAS27uBQtbh2h3u0SGdAXEB9EBn7bFZuKKXonlRu2c/6LLu5+d1v8nsFor
	 abQX0jD4ZJJybnGhDiDbqMD9q3viYzOSR/bHqA6ckscODIYVpoIxXMImPHVU1X8/zx/R7
	 UW+256V0yP3g//0OOpOmnJwYeo1+xM8As4eKqZOHjS+8PROaYn19dCxeShubUb4i7ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
	b=HQbbbjoBx/oI/oY7YeGwF7/x8VDDO/cmBBpp0JVzAXEEr1jCbhhDmhr2o6ccc2PQAQWo
	 DpMjQdW90D24PwJ9+LrP8yGkOjlDZLiRUmQHsmgGoV3EnpVHpGisK7ZW05VLoRjkhBJdM
	 Oaople4zpXAsUUbCp5zoQ78k7gpIzF2ACsW9ZkzmJ640BkmzoPDqtXaFvbzlIDzhOupWM
	 yf9/Fh6JR4z6uxEmrr8ACHEAdSRw+fasMOuCT4OuM7IWMT7ZiDed2LPVQ1h6UlNuD4We/
	 ODP5bQDz9JghO4waZNCkFroCJHCBNSupNhv8VtPh4kiZBiZghutOfDoY3Wpe25WV2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9AF606A689
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 12:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9AF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so51254955e9.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 04:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634692; x=1799239492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=w7F1Oted1h5n7hXNercU+vJXSTLiBD3zY7v/2wNlcjkz9uZK6SXiCwbqPaxYLs3QvI
         IjCp5YKPsEinpkcY74fMzycgw+L9pBeferASabPrBdr+9pcOExD3AVvppg7QaVghn/qi
         zJVhQbIsyWL5ByIj01KQIMFZ4UG9Tko10NKPNj2p5bkGUCPoafBI2Q7XsheDR/b+Ngxi
         7jr4wRmQ4p/xHNcqTea09Zx3uyYfJT36V7DQDKVkUcE1fFvNqpQ7hiXbQiOxd3nXqnBT
         lhWPLkFHC31FUl1ifOqZzAtLsPae/I91yj16FQfQIkjG6YQE5KEhBQ5m05+FcQiJ8uxz
         uvhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634692; x=1799239492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=pcoFzu7Cezy5LmrxFoHsx651/3jM2aSZvc98jJzJ7gkHYINySjpFF5DBSXexKW8lET
         SVfLzw20dqSHH25FJpKdGpnG6l5vfoDvtGIpts0uplU+KiHU6NVSIQhrBHxaw8sVRSk0
         xUwP//0SdQRcfdmbHTHbXWd5r4xVTPGu6yqFzCGxf3LXIrCkD7e/JJg6GZ0xY0hvHCEm
         pG5WBgGqJ5npKmjxnk7Bb41BRi5NrXOi2gipMx4NEFEAC935N1naip5T6xUYVsM6s8sl
         1g/kBtRuK1bZ0zofAarEiKDVSDb/c4W/+HzdqOaCUY0M1JR2yncNn89gr7JRD7sl9z+H
         yndA==
X-Forwarded-Encrypted: i=1; AL+hErEKSuRSx/t027UOZ8liMMjcUq8j5x499Q1fnfRCW0BFTlwfoEXFN4HM5giXo5rduOecXC6nE6dkUYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPs8l+q6IJ5G02uJ1cUIEQVBrX06OSsQGKjnChx0YxlqMl6mvp
	eglrSLTCKhmrA+D2u3WUUx0wzAglQZEmm31JzjaU0VJcHZMWG3AasZeq
X-Gm-Gg: AZFdTZfWrJBF5K2SGBfdeI/DyLsK7ke3touoVjrzRTTYUMBJqwM6Zh39aHWkS+LrjUS
	Et8yE/pEfl/LoEg0afxBoPFDOxwyh2fXFeHTUDdHJQV6xo2oKzglNLBohn6Rm4J16i8vMZWCVaS
	BjEEouaA66m0PcYPQurCUBR1IZ2Y4I05cFQZTfAk5PEwQ1iQ/lsfYk5wIHz2JTUbYEjw2WzQ46X
	/P0SdnU/duT1PMot9h4xi1jjRPO/ZZ2ZZfQ0vovbLpdLAQaWKfg/LNbCc/c3AL/zZPjfMUrqOjo
	6pVXRoeEqhNSa7NoibkunBDoJV/Or7SNsmAA9S3pRN6+ANR/eve9Vx9vKiUbghqrbFFccGaVRE+
	lg8/tyOa8uRVjVcoOxoqXDbPUN7XUnX0qxlutgQ4duo0RyJsjOsS2UhXCi2f6B/lRAuic1/GuTg
	fJYxNqCuaW3Z34uuBC2rVDFwmX2nm/vxOocxaKSHlr/Z50fAGZyI10Oo5lBk+07glPOfCBYUfXj
	APJRY3wg059l2pHhiaAcpbs9Q5pJa9GDINJL+Y02OzAdI2HkXZrMUO5JpRDNeMCFBp+QnYn4SmR
	2458+L1iq4kMtq251/ZZljAP688tZrcHmVX6P9TgQ3Te1mW484xwianMDPxesGNyZTyNZJfZVTF
	K7YDFwS/oFRFW3nKokiVI42+wM2dv9Gqppw/CJ9njPWq0C5Jigtm3mR7578KozkKaYD2j6J9mCg
	==
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr436394025e9.30.1798634692120;
        Wed, 30 Dec 2026 04:44:52 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm877398345e9.6.2026.12.30.04.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:44:51 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Miroslav Benes <mbenes@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	live-patching@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] Documentation: livepatch: Kretprobes no longer conflict with livepatches
Date: Wed, 30 Dec 2026 14:44:44 +0200
Message-ID: <20261230124444.36858-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

The list of limitations says that a kretprobe and a livepatch cannot be
used on the same function. This has not been true since commit
0bc11ed5ab60 ("kprobes: Allow kprobes coexist with livepatch"). Only
kprobes with a post_handler still register their ftrace handler with
FTRACE_OPS_FL_IPMODIFY, and a kretprobe has none.

Tested with the test_klp_livepatch selftest module and probes on
cmdline_proc_show(), on distribution kernels from 5.14 to 7.0, in both
orders. Kretprobes and kprobes without a post_handler kept firing while the
patch was enabled. A livepatch was refused with -EBUSY when a kprobe with
a post_handler was there first, and such a kprobe did not work when the
livepatch was there first.

Describe the conflict that is left.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 Documentation/livepatch/livepatch.rst | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/livepatch/livepatch.rst b/Documentation/livepatch/livepatch.rst
index 2567e09..8cd3cbd 100644
--- a/Documentation/livepatch/livepatch.rst
+++ b/Documentation/livepatch/livepatch.rst
@@ -445,12 +445,15 @@ The current Livepatch implementation has several limitations:
     this is handled on the ftrace level.
 
 
-  - Kretprobes using the ftrace framework conflict with the patched
-    functions.
+  - Kprobes with a post_handler conflict with the patched functions when
+    they use the ftrace framework.
 
-    Both kretprobes and livepatches use a ftrace handler that modifies
-    the return address. The first user wins. Either the probe or the patch
-    is rejected when the handler is already in use by the other.
+    Both these kprobes and livepatches use a ftrace handler that is allowed
+    to modify the instruction pointer. The first user wins. Either the probe
+    or the patch is rejected when the handler is already in use by the other.
+
+    Kretprobes, and kprobes without a post_handler, do not conflict. They
+    can be used at the entry of a patched function.
 
 
   - Kprobes in the original function are ignored when the code is
-- 
2.51.0.windows.1

