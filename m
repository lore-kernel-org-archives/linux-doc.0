Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737301;
	b=FU/IjVZno8gCt4XOqgv5VXGbVe2LNFBbE6ewn37ruQMbntnLx4zAWufxt5BX3fWDgn5K
	 FSklXLrHf5qnOA1shBvbdiZEc47M+3w+7NDA0EPgTWtKxebUT8anvXv922p0kAU9l01lI
	 2uKkT4aD82wHoJ1igLfSciWKgoo52gbwoHTpD3dU/QgZwOBSTwZ4qAm8+S3ebRmlmFNnO
	 QYFH/OON5WpjtV3xi/M7xAIPMesKXC8evBYoByZ3TdtoX1NK31wl+4uZpIcFIDHn1E1ca
	 WYGGF4q/9Kp9/wvSZPVWJY3+DRn0yOnOw+DA55ZVn9ALr4XRcnci4fQZU2gl9YY4wNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
	b=swdcqNyX6pNPku9Kxx2U8pXtAGNxGP5dS5x2lGpNf1WmXczfQPn8F6vXGBvEPwcH6DuB
	 XbukmPzlqq1/KGEBvpkTjjX4OFfbJoURiTXr5J9NEc6+tgOwPrZInxBdkrABQPOHW32wV
	 jgH+edS0eEHRgPjwpM5nvLII2OErCb+rWsqa3MHqpnI+L0JVL4JT1xRnzpJ2v1xcLG/J0
	 KrRLMo0unwPWt6m8GkxeFuCfUUwK5Z2KnaYi8DepeEpKH5arF7e0bi9ha0cYGc090sVxF
	 FYE8NMAeiIc7yUHEhZeJErx85LD0tnnCTlH6V0dvkJEoK529Xlx0Y2hvGJDbpyAg9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rBb/Kg+f";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B49606A684
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 17:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B49606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBb/Kg+f
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4476128b3a.0
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 09:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737300; x=1799342100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
        b=rBb/Kg+fkhgJN6+D7eULr8LYU4GZWOiof/4rOeGmZygOJkV/2OQS/PavmYxkZyLsPE
         PY6cOqakyZpbj62uyxOClIIHPibyiUNnuvEs7Kw4SPyyunKwVHB2zNQSt4++6ll/m3kO
         eOwGFy7w+UkN2AZ1Q6F8thMe541nN1ITFvdB319HsmimKvqTPR+/iMrBZmc7IGS5Kik2
         DHkdVrHj5IppS1D6GAm6bTrCub/i3kmWLYWIB+x1jOufkYaN2lO76GGguliRmPjZodA+
         FaWblI2kWyQoW/1+utXxqQZPdG0m8MBhhKLiktnGRa6PnFVQ19F41QMokZs9uCyTPufU
         /M3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737300; x=1799342100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
        b=2tIvT541NH7uFsqrnE7T8vYoJduR3RSEKtPuIXfB2BizgazPnQJgqBAIMSeAo4nj/s
         n2JwKnSkHU6R/HM2Qn5YDct1beY8MlD66ICGaXPY9Y4u6XwV/DjAGRnWXWBUXKyV4oW4
         8fwNSGBC8gQROkXzXspe4fSAKuzV/4+cOxcfrbAQIn6Ii96cgVZ38J3sSooz5LtQ2xS2
         5DNNFYCzHchQABXHKm8obp/Di9Ln7hBrWSwuJQNo9ryiYYCUjPu+T/0rMH8TMypBuPtR
         nJrTDo68+QVPL6ryBt5TrxFkdUmxqO+mhlE5Osbq57J7qSWWF3HnzSzdEJ0gLj3Q5qwX
         rsGA==
X-Forwarded-Encrypted: i=1; AL+hErGC1JZYqzRFWl0xPmj8zTRzGpMjnLoJ3VY4DbKCJB7Yqwc5PwFBeTpKXTSt44iQvgYDFzgvMJsIVIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAuk10Zd+K4PVAqOL46meNrsD7YzoE8k1fQJ/wp1L/7iEXzV9d
	AxrmfFb/cUnAAqAvXflD3ByXSXmEBHEwXIC2sqiCVOaM3us+77alJPqu
X-Gm-Gg: AZFdTZdZE9n0P48ctIezIos2m4HzebBK2kwifiVBUpSmvhjIN6WVpO+hTlkZxgZz3sH
	2yPmWGOYpK7pYf0B6V7PIvv2iqw78ux05Wqp9AWssV1g9Ns9fiPP2pkigBfv/o2w26jLLrWCuAL
	3cv3vI91Jr+f0rekLO59cD3PD3t3tnqvxdzddzHOrPWXLCPCetyAOe7l1r2uTasxf5SC4M0c8N3
	HSw4h0W70IzT1iW/rI7/hTwFW6DO6f4oEXRbX7UaaJv4N4gHC5ssxPkeyutNBju/nfJUhBuIZKd
	0id5QDBxm/xfjeGXMTNTq8s4DvyX8iCdm5bqENPnLeSiCpPz1Ex2ZFPYKZjX/+XBqWM1qpt/4ID
	GgSseS9C/FpHHXT2391yGmNp/4KWxQ/UUJvbHQeyKNJ5FfTqavU7Xd8JgLr4aeLm2xfS14rKNFw
	1tgRq9KXLmtierufKLjqGx9y5lH25+7qXo5k8JjUTSejPZmTjElIjQYDIEzSZpPF6jf1Pn4VJJn
	Bh+wJtAbFZju6Rma4xHljWiWH4+t2pB3Ed6VIdrJxp5zqDyezb6cG43m+9X3Xq2nCn15c3eAMGL
	KMNltB2p/Ub6B1xR5VC+D3dG50pxkgljAluBnURY0y2cYIe5oEKP3FCHkdJ3O7OrT4KQFVCNIOx
	KSt7MK149hN9sChFFY794LXXHw8oxg2Ica29jB0VO+haWjZo+8h9VM+PvqDSotEWv
X-Received: by 2002:a05:6a00:aa89:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f26fc40030mr18441497b3a.34.1798737300068;
        Thu, 31 Dec 2026 09:15:00 -0800 (PST)
Received: from fedora ([103.42.228.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm27502151b3a.25.2026.12.31.09.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:14:59 -0800 (PST)
From: sifat <hakim.shifat@gmail.com>
To: shuah@kernel.org
Cc: sifat <hakim.shifat@gmail.com>,
	linux-kselftest@vger.kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org
Subject: [PATCH] docs: kselftest: fix nanosleep test selector
Date: Thu, 31 Dec 2026 23:14:21 +0600
Message-ID: <20261231171422.41502-1-hakim.shifat@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The installed selftest runner rejects timer:nanosleep because nanosleep
belongs to the timers collection. Use timers:nanosleep so the example
can select both timer tests.

I identified the mismatch with assistance from Codex and verified both
selectors with --dry-run after building and installing the timers
collection.

Fixes: 4c8511317b4e ("doc: dev-tools: kselftest.rst: Update examples and paths")
Signed-off-by: sifat <hakim.shifat@gmail.com>
---
 Documentation/dev-tools/kselftest.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525..68d0f27 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -219,7 +219,7 @@ To see the list of available tests, the `-l` option can be used::
 The `-c` option can be used to run all the tests from a test collection, or
 the `-t` option for specific single tests. Either can be used multiple times::
 
-   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timer:nanosleep
+   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timers:nanosleep
 
 For other features see the script usage output, seen with the `-h` option.
 
-- 
2.56.1

