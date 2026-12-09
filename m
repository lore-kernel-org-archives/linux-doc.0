Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797591;
	b=2pAfdMKbwBMdgUtyADANhqhhMxZU5HPewX1JjXjlFGnLjq5//qiq4Z9IOqwKqpu/Nhlb
	 b6e3pX1ZqKTJEzFsH2nDyuYYOXpewLsKevua1WQYY82j8AO9a0pHISVvSOXSw1Z5ReTQ8
	 Heod0ChaD/XP/gZ/QOAzb7U3qAzxWksx14zS0scagXsPPsSU7TOLhxt5pqZXSzt4Ajj/K
	 RxNNtTA6ygvVbazPt8XiPXSsqEq/cS7qMWFK4nmxJZRoSYhapbq8/ySoA+EMr8zG+oAKM
	 oPyXqhNfHbnVtbDceZdL0G3DJ2fA5vgrBaJVr7Onfkyd6WW+gNA4xQa1XKb6S1pjybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=QpGCT8+9wiB/sv6ppWL08cnkUfIdfc10utpredTL6kV2OUZtxhK90YhYpxA+gC8dXrZ2
	 F9rPgECFXKmOoER8IjBQYftiWJv4ZlO0dCqSFvE/knAyFv/qi7XFHQGMFhDKRvEFJlb3u
	 LZs7vIy4l7HYteBRmwRwobBY7C4oKLKFSzrLNACz/SggMZtM02nACfDT1Oo63etB0bS2t
	 QdHLLtdGIJKSrXhZ7Pq0Mj6kHO6lq4ZDQ1fcjpOc+ElTIBv7OVID+D99IY212rjHPMzCy
	 awGkZrRTWeA6t7jMeczaxOkHKmiGdsURcaPaCjlVbDv9E5r5DkSUusvtYDKfM1yEYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011B7606A33B
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011B7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e04eda5aso4658937b3.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797590; x=1797402390; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=tRFCk+GVCiVTl4Jl6xgda5DfGx/mZywBj/QLRgYphEpGIzBvXnsWiPtOhL6IjugjCp
         Xu2KeKaM62Cpavx7nsXViFiPnCrk03UaGVHinybmdGkDsX3rTaXTBsWwzCOSwjpp6vBn
         yAWWuVeaCTwqPG9TVTAho0HimDwszSM4L52fo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797590; x=1797402390;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=IgCfU2GZdmGFei1vUwoi7VFwBX4kN7010qrtWsokM6JsiS5tcIzmpmpitrcm1MTb5u
         cHCoPk9X667OGt8KVqB6KSFm36G1haKK7KI6jlRm/37hp7A88SQ/kVjimoIJoqFPbLHy
         W3hUBmag3vn7n0EPUyApSvkRykGQe6kTlkzdIA9klfwugehz0lEFnk/VDLh9z/lIpgvv
         fBk09EWvCbJxLJRu4xYqpC7+yd7ez6Xois2Fwb5ufIP54tQjUH0e40WJD+YTmaiqWvnC
         Wb5zihFRxfUMAfuW2rTIukfDzilH+h+ifDLB+vO0VxuEPUp8GIyyaVwIHYxhhde8nf/j
         2jmw==
X-Forwarded-Encrypted: i=1; AL+hErFYbphHnhMZLu8EGcQ0bZmu3CgdtvaEdGXlCHvphjSTmuws/o8JOgqX+AxJglHTCcaMVi4ag/fWZBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gQKWnXGPQO0MvXK9WiJ2NOG/4lYznJtzKcDPndRtdxjrX4hfX
	n5qiCZ3ChcyuhzTswLuzX33VNjB3oWz+wqEYDMKT5IrnMTzApKvzaFLnCXmfmK8859y1Ic9gO8j
	vVJ4tyFca6vXK
X-Gm-Gg: AZFdTZdAfWI9h/WQDlnBT3jY5lp53x3V60yuRNiP1nB1mXCiDtTVk/1frggmiReJCDb
	8lnw7WeQNsG3mNFbRs5XnL5/S89M7WJz7KrI7M7gzBnEPIpu8lOpv+9XL6Ldr6wh1L1hLFvHSp7
	syq703nfWjn3Bh95wI29f5VzlV6o0R6/YFz+/hNld8cb+SuNbH4AbxRiwQmP715bLv7yzpENJ1E
	grVdNdkwzzKFMsGGLPi78MAkfbVmOXjofWUfq9F9ytvTYlv7qORT/2c/FiAjeE986k2aocvKyWA
	7W9jq4zueflE7uwoLkxTfPat9Yxc5E7torOupgNmNV5L2QRQ3g2hMkb13xnS8SkSZqmlwdJ7NLt
	dzaVJZcO8LtpIHs0Rlj2stC0GjDOcpir3foYsNYFgrNJ1h/j7Q4OagXbsEHUpnl7I+GQRv9tn92
	MrQ/mVW5mbteiwKw9gmERGM6ootFN2xJ7qpYf8hK/JXjD7OnrlyXUdNJnVmiiAXpxDVuONNssO0
	ZUaHsf5G9bAixfCIBQvUcL3x4oCIzWSRPAL0+HNkbInjuRKNXDF+yk7P6mIu6FxiNFZ6HJBcEcb
	L+FPbTe+LuP4vnS/1DplS2dTu061Zy7fIpohiKTcYIipRTsX6XZPNeXfl156BlI3GuJhIsefWtn
	/PG4dqsu9ytQdNn/2t3Y0WTYU+qJOH0719lKHT5LJyzaHQgGliqZsHRQEs3kQIZExZsbmvMS7SZ
	xsvOai2tRC+jmSPscqRchGnl3sSYytzSEYColI6F52CM3nxAiqK0+3DeU0XV7szyOA3Gqe6vq3Q
	9ydG+gMNHLGVjon0ew=
X-Received: by 2002:a05:690c:fd0:b0:8b4:da4e:ef09 with SMTP id 00721157ae682-8b7358b3899mr8890067b3.1.1796797589925;
        Tue, 08 Dec 2026 22:26:29 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm6000767b3.7.2026.12.08.22.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:28 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:25 -0500
Message-ID: <c3f97d489b8f14c88cd9e8bf15b7f85ef9b4406c.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: coding-assistants: Let Sphinx number the bug
 procedure's steps
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Right now adding or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/process/coding-assistants.rst | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 509dbf23a099..562ebf3114da 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -46,31 +46,31 @@ Procedure for finding and fixing bugs
 When an AI assistant is used to find and fix bugs, it **MUST** follow at least
 these steps:
 
-1. Before starting, read the whole process documentation listed above, as well
+#. Before starting, read the whole process documentation listed above, as well
    as any other document mentioned in the request. Do not rely on isolated
    parts found by keyword search.
-2. Note the commit ID and Locate a bug as instructed.
-3. For any bug found that is not trivial, verify that it looks real by
+#. Note the commit ID and Locate a bug as instructed.
+#. For any bug found that is not trivial, verify that it looks real by
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
-4. Write a fix for the bug. This part is not optional: except in a few very
+#. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
    lead to better and more accurate fixes as the LLM's reasoning context
    remains present.
-5. Build and verify that the fix works either using the reproducer or by
+#. Build and verify that the fix works either using the reproducer or by
    re-running a complete analysis; drop any fix that doesn't work and try
    another one. The fix must not add build warnings and must pass the
    checkpatch.pl checks (see submitting-patches.rst).
-6. Commit the working fix with a detailed message describing the problem, the
+#. Commit the working fix with a detailed message describing the problem, the
    solution and a Fixes tag. Do not add a Signed-off-by tag.
-7. Identify the maintainers and lists using scripts/get_maintainer.pl.
+#. Identify the maintainers and lists using scripts/get_maintainer.pl.
    Documentation/process/security-bugs.rst shows how to do that.
-8. Indicate what could not be done. If the fix could not be built or tested, or
+#. Indicate what could not be done. If the fix could not be built or tested, or
    if no reproducer could be produced, say so explicitly: maintainers currently
    waste too much time analyzing unverified reports and untested fixes.
-9. Read Documentation/process/threat-model.rst to determine whether the bug is
+#. Read Documentation/process/threat-model.rst to determine whether the bug is
    a vulnerability or a regular bug, and leave the result to the reporter for
    review (the assistant must never send anything itself). Regular bugs are
    submitted as described in Documentation/process/submitting-patches.rst,
-- 
2.56.1

