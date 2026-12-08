Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=DUxpu9CSozqhntXLrbA2iMnLuEGzNgYkCi9ZQ7nXFzPdd/2tFL7XHM54e83QEvqTC8hC
	 9aKuevCn0uDVnaDXYjPEF6YIAHGe8reb+DIEDsLcgYWH5KxAS3dGRwR2lxP4Qa2XnX5dN
	 SeEbEVMo0d0ymxPmWaxRSA6NV6kQsC69Mb4/3drB0SreHcQBDh3Rp8uGjzV70l17AUTvr
	 JxYSaeNvjkjtF2Y++3xUFESLTRzc/t8RYm8JhKFa9sc3YTafP+dA5wyxHh4Fte4d62Pse
	 Sk2OETSWXh5NAyMp6YIvWwwPWRpCfFjOxD+ez1VCqMR2nv1lITbmO06i5wvamdGEAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=2wHOjfyphkpU7LsyqSQ6mT6cyCx5/VFsJzchmQivX8gW+0KQn8PZi+gugKuIYfc2TErP
	 aB5vviyWGc2MvKkRQ8012Jwho7B3DLlGmm9HvXTxgzxrirjGoKmtCQGfTxXnHoGbh1U/d
	 EhhQrRuaZY2U0Gy/2oUYTFNm+4vc2ORYalAGpnvjdgS8c+GTUEdUD1/AqCNf1tnDvt4GN
	 p+ZUPkEqmlNGknGo46lCztYLGN6YzVX+JdBSgsrfKynfFAlaPOqjOHww+PLKzoJNLN/Na
	 ZZ9Xeq/u3W0yQXylKyY+p4IpqJkIKQfc8GIVv9FjTJ5nLje2xJiu93ex6olxeaZXX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E912A606A339
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E912A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso39274285e9.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=J0Cgp1KZvG95JL45IsaLl/x8SEbfPHihVD+ykBTD8ZH5HCdXMIOaz80tNj2n/QH6Jo
         dgWe01IldeVOQIipdmXvt6ZoDZCFAHS0rRYm4rDK04Df6ywE4jPBSbJ0lQmV5Zok6WvP
         gCig7VWzNnkSEgnkUiQ4xHZbxUaDObgn4YULNjNh858KPXblueiaa9y/RopInDZ/ao4P
         MnIXSqwqvAsIJLpQ6ptV/WIYaQMsF6fpSmLxwMiwYtymRjXT4hqJoVpOcvnA5OUf12ua
         K+I425xA3d6gNjZCuKkop4rFYhBa+a9QZ4JauIkKqup1gOZdHFlVkIYluZPaSPrEmCoa
         us4g==
X-Forwarded-Encrypted: i=1; AL+hErFZcuikGl03eZTRAjJI5D8WmmQLSwwFztPy7BD6i7LyWB8fuMA+E2sjh7vzsmf9CNUN+daLjfQI+IA=@vger.kernel.org
X-Gm-Message-State: APuU4Z//Od2mYDBEX9VE1vVs1NGFqksHXXuSjhvB4NJ8lSz9dae7becd
	CUuta14SLoF248YKyMI8yQOmd+6dPuglvFnCyel7EM80USbHPpITsBAq3+BxypipvPc=
X-Gm-Gg: AZFdTZeUj34hQG2v06lo/6yDj5nBjwj5IHZ+kmzk/dKJi9La1F0q+SPgmO90wf44nxe
	9JuR9NGdlmtipnMg8KOJ9jND44LNB4OjsVtr7Ou6S6R+AkbL5L49o5qMuoUqfmJSmVwC0wuH2Ww
	ieIj7HERjvSjnnmZZ7D42XNjV8fdweBFy9mtKMFVGJF9LrBhV6XXnQZBG96jrxU4N8nkqBxcwkb
	WDLkxJ/9shoAZdbTsQDkG0Rwws7V5LoYUyoV9qhBG0f7tKH2nkcRduxTUiUwzrahSPvUfySv9h/
	3RfBmliXb80+i5oiiLZiFOltcGpxMskk0s4iUCQPfJ2Q6NP8vaMiKogBnbodbB3lgtW665l5KO2
	r0hU6qU/zgxCchesrZ5Rky+iYH8oRZ0n2q4/oBctSw40ep2FmTzD6o0QgJ581rKAD0LZvKUk1m8
	/clI/cf/YDVVQgZnij/NOPmItDJzrTPB7V2f6etLO6Rv8kuUjGMbnLs7lWy9yl6q93Ja7l4PUq/
	Ik7pZFeqD1K6sKjaAO5gB3BX/D8x4Z0THstn6ffDrZw1C/Q4s2o+dsmwxy94l1zOBl3U3FKwhFJ
	dUyr1jfzfU5fieqdz9dQs+JnLD24UcfCbuz1GdNItQYdIA0jf22+wB62hSK8kgCCxlhKmOnaHOe
	RC8kjtd0SrC3CrmUG3ccZMpd7o71GaPFl8ZAXu1rN55R4JRnvbF931amHzn/atrPhCpBxA9nMB4
	QFFvBWcVw2fjNVGqAaE00aqR4vbPqxFVZywNeOk/uhUObu5HrYNlmVIMjzEuEUgmdY2F8lR+x4x
	F9gKCo0VA==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

