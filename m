Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404812;
	b=zXRrYS/op5uvZQclokXs8NmeSiLJI62fptTvBkHf3ouXhfMEcFuvsuouu7r7wuGEmB8C
	 2NxH8nd+fRu09KB8lh3qtUbu8dVmalndFMRvQkVjXXbWi63AuYYopmxafzUoOsKZL9IN9
	 gcf1JjcauCl3Ag50uNdL3iwob430JQUTUayjzv8vBQGetPuc2iRIKfxpnpEh+2Y+zE3fq
	 jcX5D0/qZjh4fD8pGkDNMoyNqfvL5p6Z+3pZOQDJ67R8TayKvXbJjNru72S6zPrieNPaY
	 rk9crSiQbX3O01owXR4iwgP/fCqmTzB0wFjepoqBK1NRFbHJjCzCgXP2ER8NIsvw6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
	b=bNl9YXnf+c+qFmBKxZa0657c4uorSOj3lrcp8LfwnnZvf3/jF7p4N7ei9+yoUxPw2CY7
	 vy9lVWNPOMDmJe6VirdlXBB9mIthiaRjfgtVhYZb4x8sqyjfoyVVuTQMytKu2dclx0/u1
	 mh/Qd3B6gv8pOsSE39zAUO1MhnLDXhFMVFRaBI29c2wx4dzfp4ZNIoyd3b2MdUAtBKr6b
	 v3ef40s85Edszgqj/tMJzVpSMaemRL52Lm1+sBYL1NRfoT33ItD5jcQg1YgDYUwDxxA/v
	 i5lzuJkk7PG3E+wMUGyqAkxPIhchRqPsPsJVSok2/9eqH4XhXy6snK+BwA77nnCqqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF965606A338
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF965606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so576916b3a.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404810; x=1797009610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=TZc7BsziCxP+QMw4vzFXpulZQQQ8C3kIOUyORfig8yv7SKsX5wCYBEEBvj+mTvrv/Y
         kpk3kKSoeIPDmkOADEjnZkztVN7PUDm0MmvPq07ErIPpuvFZLFt7Qql3OmpmkhLY6Rhm
         FdbM4SxZ8bCU5lbnUbOAe+wrzhKvQJF/FoAZabvW5nEgsx97uGq2x0+T3Eol3yYuJr79
         ny+wu1DKSOCCUIe0iGQylfrFKlYQJ6TZ95DFoj9MF4t2zUkCdziKSkqixS8m+lgy5ey9
         bxMvkQJQKmtpkP//E+d/ChD7uMf43s7a8MjzlfegHDN3rp+5//UBwDZVUyLIIfmYndRb
         Kq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404810; x=1797009610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=N0uviyENEYIY3gu+guBm4r6eCTo8nDlzaEqP6OJWfSNjNDp/x6efdmYVkfn9UNObkN
         etW9aWS4dbrQKveQlMiFYvyZY9gB0Q4ZjQBS04jLzMFU0rWFeMegQsziEstoMlAxgt41
         uqSGlA02V7OTtxuBvEG43V7iG70DmN4eSbulpVIZkFsT3WkKRZ53t7fOfhii9LxzUz/B
         WwCsXnIQPdXGJfvpchoAuMx22+4l8Qdr5/c/FnQoXvb4ZucfWpxRvCyEj5ymV4+mNbwi
         q06bV1eueLtNKuMMf60bfjkzWCWq0zVqdsgW+FJt1yis03YQizKBRUBM3STfQ//ml+nj
         MVeA==
X-Forwarded-Encrypted: i=1; AL+hErEZHtBzTSSHXAsjZurMpwGRnRcgcOD4ZejLMqx5nzjzT9izi+ehwmb+4DMhD2wJt2QB7I/FkEeD+cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKpMM5pwmQZ8Tq+rAY1w5bPaPXPnFibbuL5L4lkE0/ctF1wSmS
	/Yt69u1pJsIgZViWTtqFdqRGh0kOuMlOx1Wkn6zIBp12XyIMu9QOr3sr
X-Gm-Gg: AZFdTZdmWVJXZfUyt54Jgsyeup/SKH0PijJoulmaja1aN+Z//xPQcEsioLB/AWaXQDM
	638fMHIy4yX4qyxdfyRkZJ3qPI58FFh72YquJo+Vsulv21S8HQRhU+QYSXvwqX9uaxc6XQiXLhA
	3LYooe2tXYP/1punMKcWOFJaU4w6QFhfxLu0biJ8XyD3LIXjTY87KmrTbsJPiRso+0jmbYvk5WA
	GEkhro1mX48acwye3EQSXo3wmlOQ5tCQkGFzXLFgDvJvpOsGCQpMLYFtRhKxFNT3ZYetGlKpfyE
	1u4paIKRyP7+i/wsX5/z6wBS/O5hGm6rTGHxp7VU72CWWVm8UKXqHpxWVd7ze4ZrmVhcGHVn98W
	gzwGKidTMXLCxuSPVDSBvgOUd916JvUYehRLa3p2Fj9fmwmLDG5O5DyfRZhX0uQ/IRmGJie2t1l
	Wc7Bm93zRmmd2Clnrc42zZgZtC/3lA16UtW/OJdgwHRJs4dFCB62vgTkmmij/3dn+G3iYCMks3o
	rs6nzL6ax4gShiEeB5TMf6VSZiKT7OZD+Er9A/JAPPyYCjFDga5YTn6aU/PMlIddXKhEyyJANUW
	6BF434NWVZrd2XsXb+37JECzKpx2Z3DjH+30TEGkUdLPnsHf/joCPbZDwP5BxcQkyqd/YI7aTsS
	hYOjwreDppw4LpZpOAtuZ59vUkk5hG8qeeXycR+I7167tL3/P01wncG14Lt2mtksPCQ==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr2088130a91.24.1796404809321;
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
Received: from fedora ([103.159.72.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm5145515a91.0.2026.12.04.09.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
From: sifat <hakim.shifat@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org,
	sifat <hakim.shifat@gmail.com>
Subject: [PATCH] docs: kselftest: fix nanosleep test selector
Date: Fri,  4 Dec 2026 23:19:44 +0600
Message-ID: <20261204171944.109174-1-hakim.shifat@gmail.com>
X-Mailer: git-send-email 2.56.1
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
 

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.56.1

