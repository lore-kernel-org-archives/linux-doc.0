Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=GGj0hMWQfxby7xqXkuzHiM5H6NcZZB7UgfkOkGkCgeobqC5naoJTKZP1gZA23YKmQg9v
	 w++u7uigNGiK7u0VXRi5PeGd9H1GCTq/26uHczozwSHQbYzCmhV/3ibI9hoWo7IalQkTP
	 Lroj5Yc6T1BUwNGiZDn9qGmP86e85znodwbQiKxHuYo7SpCTbQ/s/3Qf78k46SnFEYjsA
	 4LxTBcdOk4Dyc5GrqXyaWje0echM+C963lAtPT8R1zb164W1H2z0ygnJx5rfo6LrUPg6D
	 qN5C0Dgw9wYwitG43oP3KGh0yV4ByDJPllzlwIMms2sbJGU4pzqJR2TGHYxKldLQ8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=gIoqebZAwgpSK+CV2ePm0a9YHVJeKdMHUF+HWTXLWDEMGtawab6awd3Fm9pWEPPCFlPN
	 Np5uakUd9QveQZQS+0ztuxNHBQVSqDt/0UTM/msPxGgZlPHdUQu+d8UZtBoPRol9nFAxu
	 fuTMV6mWJefCIax+19Wwn0PPVx1RjZPSQpPLDeZx97ZYPl1wypnZjbLcigPhQ4B9ABG/d
	 1TBqYtHm0q1vKb4Egj0PBQfbVko5/sgZntfrHQtaVddCOaqj+QmX743lCg2j9sGk18BZK
	 fQ2J59XW198c15gh0Nj1LF4N4IVvCFaB4j7AcWWAFwvob56cJSiXO2emkhOMSx15CkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA903606A33F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA903606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545836f8f.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=shs/YAp+y4LXkkh2PPoHUzFm13qbXCVmOfWJKr6Fhb0U528VDzMFO9aG1xw29qT0a2
         jt195E4q3cVVMgRfW2rXBaK7wWnLnwzx8YtExB/icJyFIkIePkSnriZsLLyhIBZjtvEl
         vThxUdmOCMAiq8xBkaFjf9EiNZKbAQGFxrNFj1iys/xURLiFZM7u7LXEWCrJMUBgYST8
         fZgINznENKvqwhv1uD1kqRxSwHA65A8hRusCXEo9rpSbBlV5uFHRofPnXgT5eJ9YqFtf
         Y94BKF4lSCj1+w2XFPaxi4Z4FUoSANrlNbvicqXe4edroWbszMAg0p5+4ZrdAyg7ltSy
         KVzQ==
X-Forwarded-Encrypted: i=1; AL+hErF3eh7yTIDgdEg0T5TwNLbzWuqbnhnaS69AnODb7UaQzKQsyHTNLKlu1SPesG/46CJBVLHs3oEKW+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH513CHjTbGQLMUQ77Y+VgigHoc02sXkaomC9WndEPMjhZcOvri
	hXUat2CT3rwMrf6MAqWI6HWr8QLQfNqcwXaGrYRebcyzrZrJWvn2IwMrE+fiPG+C+lo=
X-Gm-Gg: AZFdTZdCb1upiEvxS0fAtNbDqcxIdNA+/effTWefQ9dstaaT9z+jmoIYtoaowcjTcSe
	ILkG0o2CyqLGwU8BEAxiH2KFg1QYNbPgyH8LQZmvZWmpFeFO6X+/QMT7PltDxK6ggQVBGlSsuax
	iDj/iXeRpiVDKEr7FwTecSSGKui3E3sPqIzedQ0a0/K+/CNJmAYCwdwpJWbnkGzr8gIVBzjhhjh
	jTetrKhiCs8ldmXLrqnW2+NiCy3W3uenu7ZRYfaUAHF/3Vkhus/bWnNlu1bcFmRAAc3+vQinW4v
	FfN/rwW7+JF+qO+7k0iFhbkRMoPmrCAYxCuaOCEuRtd/T1qcRh28H8eJly4f71RsFJtfxhZGSyJ
	tOwbvgi9vftxYwwOjTBdYKrG+gzWh4xrTwfdp9QKcmQqCDAshywW2RvIBv1woyCI5YvM/JHzwc2
	a09pXVa5jsual8M1wpJIajvtW8+qkQPPtcgyhUpmiauHdH48glFZclwu0UdjmXufdu2FHMgq8kx
	ARVAi8KF30mIv/vdtq02frMcG0mALl7uDgGr8fl3iAgJdvbuoxX/s7ufa799sKm1XGtZRSKd3AX
	U+fy9QNXJxzRyu5WK7JEdv5Dn2Xlt5CKXLCCEOej+WY4xPm0n5UDQueyvvvaQzCWIKN+SZoTzzx
	/O5w+q+7jHB9CFBaj+QmCdA5EaqBLMvAyr4GguZZ0cs9RG9n/rfnfefDLI8PfmsbdoFDU6BbLeo
	8pf84QfBpdriYH0HQ7eHThunOw8NZONWkEUC5llrWR1KknBO+SX80kVxDmhh5xJFmR4JfSVbC3S
	V8TrS5OMQ3qY63ezlrxMQs3d8cPoZH2J14fp5XzOEI=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

