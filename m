Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332116;
	b=2oQtW3kcHshwMzKuSNNMOodWyYtZWy7BD+N+pFPXJz0QL4ugR0//UaqtBSc45H3vLi9p
	 PicFOJoEriqSBgvj9BM8uAx8tWZTr/ai/NkBt+mK2iBY9o3N2B1jsfMagOjjFVbcYCImJ
	 6qu+DmV6U6aPT/pf4gBj+CKpaFwGOduLu9aWg/shhNPMBmWAh8IKRvvwM7IOw+v41XmfO
	 qBygqAjKLL75PyYZDFaYFYBMXqIJC78ygl5LoxWDg3FeR4U2e8Z3rBpvVEYPt+tIFHgrP
	 X8EDAptg/sPsPN/vGW0yFx15eeCuKo31R3oo8puR6hJzRTueotMgtZUvDB97tEfhZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxUhqyx5i5VYE4fu8ojHfozkDviBKoINlR4yMpE7MIw=;
	b=ZfDNr7D6aqRSHnOPLwbK9InVZUKrce+Zl56ZdpHb4RP6d3RPeyStRCZ7t5EBocWjMxVp
	 VV36cOC0HyYrCWvrQLrm2HsxLfMcmPpb/ejBoF6MJuYhBXJ0hR4gk1PsIZucELgXwmg1V
	 5+lVIbfkCDvm1mND0n+3lab7wbXi0Da+Htd2+//TrwSTAQzpMEtQGp/HYrjmobwe+oVBU
	 MgvUGWK6yhTmzh5GVcBy8FqsN1nSByYegIrSXBBqsXaxrFWrZlqrAM73adLmOtV5AdYO0
	 xL4FwZymPY2sBGAp5Znl1Xb1oiY/BdkOS5cgS4MxBW66ZPhACFCLLa1611bdp0+4AXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izw5wFnP;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76696606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 10:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76696606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izw5wFnP
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so286415a91.2
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 02:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332116; x=1797936916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxUhqyx5i5VYE4fu8ojHfozkDviBKoINlR4yMpE7MIw=;
        b=izw5wFnP9uam+g5tvqOe9eVckZW1138GGDLOdxENK8uyL02abe1at39hKopfNKhdec
         waky2xpXUbEDaz4jIrdwZVs849s5XtCRTaBaXORLZEEq11exxA37i4rmy/RaYwkeLuYQ
         r5cnp7eKWK3l+HBViAo9J3RhNKnrH3D1QxMOxdbhVXy2QbFLVtYf4gE3q/Bu0vdhyObN
         61upnNHUEf8iASB7VkhFfG2p8FI2jRvVw6g1n/5yPC70m2JVo7MsoG1I262xowKFyfCr
         7TWqxlY4JzztFYT6h5sNDjhVuCtrIHrJATi/yF0mCMJG+M82NY+X225rTVoFz0ZEzy8E
         mCSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332116; x=1797936916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUhqyx5i5VYE4fu8ojHfozkDviBKoINlR4yMpE7MIw=;
        b=PhMow/yAJEtPALz8YJQWnDYEyruvHGe7v0Jwd6uZMnIEecwHmq1uPzJLgaNPwlJxgF
         Wfy70uDQqxvU3uuC8oWGGzSNWQ9sMASmfdnvzdlyuC3xl9TXGgnY76hHemDl1ygSzdy5
         0Xuhuu0VvP0sX60DbXeqh3s6E5nmyvX/78KZpKjS0h15rv0+gvC2j3vSNU2mKljz8Re5
         3NwcdpvaMLrgnSShd10c6tt6ajDh9uu7+31ftj1Zxl87/pkQCI6FbvTQxFFTuy32SZYE
         pPzWZ3I2wz9bfDXTWagkuJE24PqGqaxovrDNOjQpTGlLP3M7lnaGlz4HmsqWesQ//VRO
         vPPA==
X-Forwarded-Encrypted: i=1; AL+hErH6I4z13F8HG9TufGKPoc2gpABKlbdHWIrlwWPacMUuRYs5SrHGuQj+Yxp0/oWMXMrYWrC2eBRWO3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjZae8gczcQbIX062HjrHOEQspEsxt19e7IjBSLwXttrvsI746
	blmnIz3OHmlKyQxoRaiEoa3T2hl51cNZa49CEoluiLrlhTlXIgv4/EUsO6RWEHSDx8A=
X-Gm-Gg: AZFdTZcmG9sUwatPjtA3D8AI/lC8JTi5ulQij6Rh4EUlwKGMKnC9NVfpXi1B+VOYVO0
	5msX/SK01q9P202fHJL3AbGQnCbw9yEEgCyByLGK6L/TPY9MUcqq2vOn1+Tj43ZoEmy6hqMtzcj
	5GFdc9vCUuw+wjyH919SNkIgXHNChSNWyBzVhUShHaLxlOJku3AirxsJeJmQ8FafbXxujraySn2
	45J6UEhsZcZ2qwEIMggdG+XTpgnCM+dI1SNETjX5RZ2u+XVkhvHH08auC/OBNjUXiiXn0MAjbGn
	3J+LYQbtYomj0+SFtXXEfq/5u8KbahNq+J3UIGiRZaoA06sXZDFC9/fCp7IeXWntiIx8hWJQMpV
	dGrwQWjTD1sqC9PJWp5+Ba/pHW8H1DpMedYFbdYeQEaXKNwgAJKKPXLQBT6ptvpljsf+gWtVghN
	N12SbUPF7Vkzjte+wmL6J39AdUDcOOzdw5XGFZQBkUH7tu37V/bjHWb08Xeb1fZ7WR1SoJbGQRB
	0W2yCz1Eo/bPYAj4d4eDwxhpgijOxbMFUOnneSFTZkUmZVmpm/pnG2KSM4G+E+fWpWbqbC/NO2Y
	Gt2d2uU/zo3b6/TCYxi6V0ofejpjoct3CpR0RnXc8+dETwJ6Gvyhkb+F9lIF24criAfJU8ECi7C
	S6Ckiuzn499e6s7U4gQxat5BeNxLBw4T33+VhtL0keT+j9bqJ00oCb9Pm2fk=
X-Received: by 2002:a17:90b:554e:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b8ea01624amr7557062a91.46.1797332115475;
        Tue, 15 Dec 2026 02:55:15 -0800 (PST)
Received: from Asus.localdomain ([116.75.26.203])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc4c0sm15527695ad.72.2026.12.15.02.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:55:14 -0800 (PST)
From: Vyankatesh Rohokale <piyushrohokale2525@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-doc@vger.kernel.org,
	Vyankatesh Rohokale <piyushrohokale2525@gmail.com>
Subject: [PATCH] docs: doc-guide: parse-headers: fix duplicated word
Date: Tue, 15 Dec 2026 10:55:01 +0000
Message-ID: <20261215105501.2275-1-piyushrohokale2525@gmail.com>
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

Remove the duplicated "contain" in the description of the FILE_RULES
argument of parse-headers.

Target audience: kernel developers who use the parse-headers tool and
read the doc-guide.

Tools used: the typo was found by scanning the docs for repeated words
with grep, with help from an AI coding assistant (Claude Code). I
checked the line by hand and built the doc-guide docs with Sphinx; the
build shows no new warnings.

Signed-off-by: Vyankatesh Rohokale <piyushrohokale2525@gmail.com>
---
 Documentation/doc-guide/parse-headers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/doc-guide/parse-headers.rst b/Documentation/doc-guide/parse-headers.rst
index eb36c92e9..74a09efda 100644
--- a/Documentation/doc-guide/parse-headers.rst
+++ b/Documentation/doc-guide/parse-headers.rst
@@ -92,7 +92,7 @@ uAPI headers will create cross-reference links to the code.
 
 The output is written at the ``FILE_OUT``.
 
-The ``FILE_RULES`` may contain contain three types of statements:
+The ``FILE_RULES`` may contain three types of statements:
 **ignore**, **replace** and **namespace**.
 
 By default, it create rules for all symbols and defines, but it also
-- 
2.53.0

