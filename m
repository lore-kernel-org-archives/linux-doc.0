Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701533;
	b=1cnQOoTv1uCEq+d2It1cmdw6NNbaoX0H6tXZ8gLTO3dC6dG443vRFNsqajMLgjQs2CXa
	 3TzpPyr2e+BKCEcP55JlGxvRfig9u3XshxnLxGabozuASzbnsW+kLx1kt6z6MBzPJtJSP
	 zGAPc1gD9Xk9DH8tMd86T3bVa8Xkmpl3FE1WxxxwkuhT1K6RUsJV7buvw7C7i/7d9XU0y
	 jQNUP++0iJcDYfI2c9HkABd4mpWJPUg/Bzl4Ad8jp5XV6jKCUqkvArTC1/kJ3Q3XrTNMd
	 9NVeZwq6QOqSZCGpWLK0GPtwiF5TW4GuGGFq7D+Y0MdcaHy8fFrvZu6HUczKs3u+sUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=ZDykMUY0K5RdpbM9NmsCX0D9WxdvreowrM2TQUv4hJ+NgCaHZUhWsBu77IkTW9M2Y2Hq
	 V7LT0I4xLAzCVLNBUx9HUIc5OYQnOUgUNbAlwLe80hed/StSB4i8x9YNTTJW+F0jDkyqk
	 BT8JFwIDDFD3vOQBviloOYw1dlls86aVgnoQj1Sp6o061P+h3OIaMmnuTjAnnyJfPySNw
	 7p4lsiuSJBqAP74m8fYfxoRZfcXq1BQ71EPk+aH5cHp86uN60kC3DOOiCMHU4feErM2AS
	 Bu2LDMT5E6AymyrPRjv/RKRMcx9m+mXccRKQsY8v5xs+AjYLoXRYRAYtLCiv4GDWIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484D3606A33A
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484D3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so28820325e9.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=UBRc9ZyGVM2pa3zJS6OJfw3nK6BQjhJ65yAsn+UYhLh0kUxYB7b64bPnhs3Wm/Ju8U
         pRCdee16NxA47HMNCZWvIdNsWsWETIYl9EsgZ3VaGkJ6LvOEddb9BomsRLKLvQ0jKODz
         f8Ii5YzzYmbJVS/eXCVkBcHPHQutR//8dHKF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=FuHgZ4QRIR6xHMXNxQJJQxqwhlpZLSnnLKcanSXbuCnW8DMBUWafgRNzcxLIT2kxAB
         VBv5Br3EO36H27nadJrpP0hyCHSBwEKJePoRt0D631xOPr2wjNuOcPPDrxBTxWa5v+6X
         /N2XqB1UQjvPPiwnuSNfs9F0vCp8YKI62idIKI8DPFx0Xtr+Z0M7tXLhk3PUStzLerKa
         vDeTWsFCMVFMiO+7TnyhSvSi4BMKw+7dszIsdxLJSZjQjz5o5E0AKzQFuMapR7DCP61K
         jkH5sPBrdr71aLmMXT2RmnYAqdyemA1DyIl59ECSvyJEgDP8j0MCc4fcuwDItjVj4/tP
         w2Jg==
X-Forwarded-Encrypted: i=1; AL+hErECQjkqcSke/UuppZyL3g6KLQXqY3ugVtvvLoE8bXOKKwvoNVK1HsyMaq0qk8wUIuy8tEL2hUciWqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A9S5R8ZS/Hy9PuM1IekMEEMgxCilrzLGwYsI5pvhaQhEVGbL2
	XyNMpcqfMGUJiMaphil0gHsqd7WUCUU0PzVSp52A2cffjGq5rEH4zFyce6kJT2qFByU=
X-Gm-Gg: AZFdTZePRAmtCFmrKjy31r60sRW/Rwfg6gH/FkHLv8gDgLQAbmjS1oa3bhqvZ1ARzUU
	03bnJW4RFcm/E4lV6rREwYzCcfkTgfH2kgoE1TI7NpAOzgKRUot1DvPhG5rGnsm6lpfpd1HkkGZ
	OPn9Yq2CSKh+B9SXM7+b1mJ3gHkfG3rNibeAcA5n3RuRY4dLrmvWkWsJB+jP0zcvXbIanfWFbN+
	cmURNIN7g24hZczq6LnwJFeeB4A4mrWMjglV0KEvWlhgF7k2H9sJXWdEOww9Tv2L6ISJhITxjwV
	17EM9JX748JDmfXE8Z1fFsROw31OOQm2bwcY9R9bBqzrmnKKK3l1LbtY3Yqm46V61hdQRzOAIZn
	U5zVPsm0ev1Zj1A3b7WeOquVip3Hqzz64Ixx2WPECohAGTG3fJ72Z/EThgyH5pQvq/fxW3E8KZe
	gnSQSmyKIThg8n++FtCmWLqU87/FVj/KoMXqriwWEk0NGK+WhXDAo5fWWnfU0xRApZm/xFaBKag
	EDKSz3JKe3VeqcPBpr9mvFJfNLY9dZKVtvKEFbBMs95lJw8ij8R5B5SWQieJd7jXj+WhcRSyRvz
	O6anscofbiG17QK3mjcGMAkjz8ETEw5xFKkyU2KFdZtY2g/3hXxyI3GlN1s9lb1lzIK9GL9I0DD
	8w2PxxUFs/lSU1m8/1cC/xtYwPu+hDMqyKk+dMgfoFrbX/ASh20hdv2rH12gYs16Dskw1b16IIU
	Ptv9Un/6/9IB8C3Xl3ugeWK5aChUR/MywoeSX0aZt9RHDeaNl2984YN2VZ8N3F
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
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

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1

