Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840005;
	b=ZRSbejTWKNufu9YgKbvPSQaEVqEJE0+90coJ5s11kpzBJWxSYl+NGUocks8KkNeI3bJw
	 2kbU/f8YNV50Ubvw8idIBLsy3vuc0zZ2Sa5Nt54vp5CwBNqC38z/MZkugMNOJNNEekZQI
	 78PN2a3z2AFGH1epvBbMyHoUOwbaxF3ORJavloxXTS7U50/PSWS/ALg04LIP08AJBdSDK
	 zhbcqGeALulDlwE3NqC6U0GFmHKsnHd6+yRg8GCk8VYsTmRo3h2n9t4H4b7A85GMnqPxY
	 xfZU8VHBWyXDFyMOlcwo3I8poIMgX/O56JK13m7ETIaEFX8LG3BMETXVw/IMY295szw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=VRhLWOyVrtLdaPXvI3bd66h0ctIlisNg2r4NPnGR+OJtdmzOCEmkiCA2eyDR+jzYEO2f
	 AZuRfH10fMVEAcszz2bwP7toivFbB0Mx07VDjtN8voi5C591uGy5zPVOwPi7Gbsd3RXLa
	 LD3vKyOgEor+WXVj/8PkgZ+wgjr736EUmocbrZawhfboL+MfR0r2nobbHVluNb2Wygag+
	 y++wxNliET5dSD1yjL3HKgIyrayMikYEHgmZea1xvMnQ7E81MJqD/0CRmxXLecIgC0RXd
	 T8BK1MsLc7gn4YzbM7vChR+Rg47n/Z/kzZvyacIv8LdwqppiIa4BwHwx0lJ715BtVeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E91606A336
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 18:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E91606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b10d24345dso9890267b3.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 10:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840004; x=1797444804; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=INLfxns9TzN2qTUJEYyJWZjg110SgCPHAYbzDgCRwalSahb/7hXsLVh6itk5sfy8wi
         bZpUohctcLdtKgXTElRlrrVlNg81ec5rjoJFBd0TY6BEy1hW8p9W/dODwCr00qNMKovl
         qzwjWyx0nJjCr5YHxbIB+sUfbppLcQ9tTjBTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840004; x=1797444804;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=o3rndojpSSrxBwcSiQ9jyHrY2DNF8mGhHaaApmJN9hORU2GIr3SAWUeaby+QjF25HR
         LtHA4XpZgoyeb9fNfUOXpeEdcBLOmZm+QLnvmWNqhDiqunWypyPaTTy67SrQsOV/xAPt
         VsXHVaeIWUf2QTIzC+H0q99qJKHbYti5q5dBn0CxnazDrczqAVfczOv4Q2SRoa1COza1
         DblZGThJPsFv6TuNFmEnFGnY6jq5n7kOYsC1eLM2TQ1m3IENusj4CJ2QcJZjOO2quBa8
         EBC9ahHl9GsojPNvCBphghV3mEO1nuZNly0cc3qToazWgMErEAjoYMVTm87H10czCc0Z
         i4nA==
X-Forwarded-Encrypted: i=1; AL+hErGGP3995SCn4+bQJ685g8HZ+amkAIyhkBDtFiBCemaiGNciHgVKIEjoFfz9dHLjkqzgAIXk5ajObP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z980RL7VpNB5QtnGbh+2Bq35oryTPonQ/hPRhN+muE3qs1t/Kqb
	UEiW1rXwmMMfdgmxRAhw9Lc/xA/2MYWy1wPLKsbumm4PlF04O45hy01lxaAxJeMIlp0=
X-Gm-Gg: AZFdTZdFnmSUFSJxGlh3GoF987IR+rQRU6R+2fCtAZm34VwnPPMAK5ZAboum3g4j8J/
	Tbuo8X6MdrQnlowWa8K9lhOtBmC6z8R86mK44FnDUnRuK01XvyvldiwOHlq3w1yrWFi5+eXplkH
	1vlk37y2mr3unFH53svMkuU/krhvqAoNBqwmd/Qz3aqoHEsszBVmmUP5TFimoBt/6GzMCbiWP7E
	47VVpSvyQAi0QY4V95AEco7jdIIfw/1VQW3uzZUp+Yopy70fsPUHTcM1uCr1wrWL6a497CzI0CX
	qEBREpDc6bLmBpTBKP74eorfPBNw0xGBR6ojaQeIEcK3I9wJiZRiTdyVLN8W0wYZQcXMV0EcmY5
	UbpcT0F0/PZ49mIdAAidYUSjyhRbfvu0NsUlIkRqxC4MEwZCmN2I1OhmN1l2RBKr+/in7SewEkq
	/TKc4IZVsczTw14HhQI0Hh/kGXBKUrK2uXq5ynTE96XaAVWXfMS1NDKhD3pQ1VD9hakKATrmdtX
	eIJvK2B2LP8RSIFDswT/HLn4MPUtO55mY9i8ZSeoQhAPV0lSd9VvYDruX9Eh94+dsy5VFBZzcAp
	gNSemQaFiKPqhUmRtEOOpgmX5J9/BaTtnQMa794PPNH3WZ3Sw2xWF4yw3HBluG1PlsWdw6tUfx+
	nbkSvCCE/Y4SNHnmv5bdztBVlTUCpBG5OmNyMwvGOKNNoyuwByoXTPIpFgmaag3ZwtOPZGMcA0V
	KO9g5vLOs6v5KSV8l4EwrmNzWF6sTeKkxpcoDwADx8HY34LIP5/oQcavBviIpJhq8FVJ8EuMI2/
	tocN5FSvsoyBYrb+xk=
X-Received: by 2002:a05:690c:6611:b0:8b2:e86a:8f0f with SMTP id 00721157ae682-8b735a92aa4mr17748387b3.28.1796840004125;
        Wed, 09 Dec 2026 10:13:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675d8asm12972087b3.18.2026.12.09.10.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:23 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:22 -0500
Message-ID: <50f394561bf564ec44fa22312dfb9bcc3468b0fc.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/2] docs: coding-assistants: Let Sphinx number the bug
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

