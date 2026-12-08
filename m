Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765894;
	b=IYex6K8x4fRUtPwodE69nyYXrRvebNfpyZqrkgJwqTAVigYfFuLg7JNduw96g4BuDiSl
	 lCL3PID9y8HmvZgcKlzvHRQyHwDhhNJS7ZtBTJCLXizKQiwrDYreUSAaCpJZNbsaHal6r
	 9U+GzMuIJoVo/UA3ADGs1reWJz1uoDygllzyQAlujs3OpUgNDajfGSY8cF55I5xqscQEL
	 OpaTbSHm6avoeliVZJpjJGa1Ut3XDjxD/zhQTlrnGoN/3gg8ES+4mU+55lBkd79MC/Y9j
	 iM/+vrgvBBa9TFMcpyL0MKi3MKIf3rhn7omZeTczLnyj6I3fM53v6Isw+ZPYrSPmQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
	b=aPXiKAiboepeZdmj5N7zp0vAQA0WTNq/DvAbi6aPTJgtWPc6hgX4iyl5IWP3k9VBG/rm
	 0vuYnnmzEO52L+eD0dFK1fjwNEDvv+dAOakN97DDl/7WuUfEQCazD5+a1iAmoOgdeeNaL
	 JoZL3Kz0q97JFo44HA61kVi8ZMXm/yc5x8SZngIbNej97PActrxoP2Vbr35b2aCWn1tlk
	 abY7KDWVtyCg18//m7Vu5OQGLVNxRphKXUYeQ3X53nRiXeVtb+MTiKd5FEp1mCNmOj8+n
	 WiK0fxAhn4F7kHNHHWOdMx1YeQg2eRidae7nUxtgry1hvT30fVnEGYYKBU21GzyLlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pWNVeidy;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2603606A333
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2603606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pWNVeidy
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5c0d8a835so3576487b3.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765893; x=1797370693; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=pWNVeidyf9qbAR497FHhYdDLFRrbH9dt3noC1R/xqRiSOeD8VeoMB34spgxT5bgxLk
         kQao/cUm/GWnL1LaYqN2JBon3tGD08cB4jQgpST6Qpyf+A7+42qOntHeJkMZvzQE6n4e
         0oQG765Y2cev+NlQ8XaVbZWqrlq68rrjlaCGA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765893; x=1797370693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=vbgAggTNmG/slOJ/s+cfvuS+VZn3tm66Q1yuqdi/lMTZV6cYza+902+Q/5HyTB9wgP
         HMlJ9+ChFgoxChLWrG9cNU5L51pHIWsiYY0wM0PYLe9DfyoACMY7Q3R+5x55VdY3Yt5g
         QVJqEPva1f34ygoAFDGkPpqdR1u25viTeidMkyrSOII4DXL2BVHivUFJzMHubNyKS1h+
         abGJUhq1fIr8F52CQBwyyEDwTdbm87E9hNrbv1gzWzhPe5CHk68JRPVKCjZftVx9fFSv
         vQcPe1sG6qnaPCaFWSIJTPVw2cGfcLR6dSdbOfu93eLUQAj0nloPEctaxg9T0boax5Jk
         J4Lw==
X-Forwarded-Encrypted: i=1; AL+hErE+zeLAGchggj0WiYv1hrUwulwAa/MHVyQ7qoXZzOscTebPFN7cxFpkKPgKyi7OXTPVqoXlbYvc2eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENiiuP0XrV77eCzYAmZdA45jOFBUS3dGjnhAXNdboxs4YHKCz+
	BAgm7uv3C3rdEvgJVwprpWO3oaJxb2WMsYDrNTDfAt+8CG6+5hi8F5nv+u9PO31b28w=
X-Gm-Gg: AZFdTZcy1uhADaFJ4FSYaE+F5BCmmvjCK245jyJ/W3nqu9z4RZ5DWPCFZyACntnvzi+
	tRrAl6u+UZMoKRcTA3QkJ5N+QVGEi2/RcLmQ270npn3poA5p6olnzCrFHa7ldfkL03XjeCxe9Gz
	J2qFDjXc6WIEB5BQagDM68yALtIJsKSiCuI6zDjc594lGsuAlBNSrAkt9H1EFqoP5KZb29wK6wY
	cHvhJR+pc57jcSk5abAwafyYRHGsSrSoehCbU8nUtrNVqs6g68NxYZKiMp/C77oo9jkNGDbmdC7
	4sv9sR673OFqkBdyS0fgBXoG+5sEH912YO4Lh3Z6JewTuzodCuHLyefBRyHNGJCt4ZXoN9EdoVh
	68FcfgXO20SuEhqSHh41h7qUNH6Caz409a+AO1gQCDTgikIyLE/DCKyoMrfyd4ptSLR6QTn1BFV
	u6g8ZHywPogjWupGvrglj7ASve5p0LJ9Sztqz2YxsI6++QuC6+GIJX95G+Wt/8VplgdC1d0Q55i
	8ZJ6ALky4V2bUtaEOPcwYYLAgIrF6ubS+kU+dZfW5DcQ9W2a33gJsr54jV/zSAerzhF2ke5uohy
	N1pxs8DH6+GG8litYSVxx6Yy9yS8iH6IPQH0DD0kSGOuduKVY8z8AL0szJRugZXck5bOGgZQk9X
	VR0DQH5vTsEYaF93VsXtZMbPAWh1B0FGl64q/sbLyJcm2UxB1M1rVK3hbHZrFWub8gNFZ2/tkOd
	Syqg+DMGbTy/8kgvBk/XHhqORidZ3nHN5dROmRb3E0teBlcHO23A7b1VUcIcnWucLnZq+pTo/lf
	/OLbWJ8lhEPqEaQIWQ=
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3726257b3.15.1796765892647;
        Tue, 08 Dec 2026 13:38:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e957csm1733217b3.1.2026.12.08.13.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:11 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:10 -0500
Message-ID: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/3] crash: Restore 1M crashkernel offsets on x86 and
 report misaligned ones
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

Since v6.7, crashkernel=size@offset on x86 only reserves anything when
offset is a multiple of 16M, and the kernel just says that the memory is
in use otherwise. Before that, any 1M-aligned offset worked. The result
is that unfortunately, some existing crashkernel configs stopped working.
Of course, they are in the minority, since usually most sensible people
would set it to powers of two above 16M... but anyway.

Patch 1 fixes that by asking for 1M alignment again for an explicit
offset on x86. This is the one that probably should go to stable, given
this is a somewhat unintended behaviour change.

Patch 2 reports misalignment, since previously we just write that it
failed, with no docs or message to really help the user understand why.
The new message gives the alignment the offset has to meet, instead of
claiming that the memory is in use.

Patch 3 documents the alignment. kdump.rst currently says that a
misaligned offset only wastes the memory below the alignment point, but
on x86, arm64, riscv and loongarch nothing is reserved at all.

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v3:

- Move how I ran into this from patch 1 to the cover letter (Baoquan)
- Explain in patch 1 why x86 is the only architecture that needs it
  (Baoquan)
- Use plainer English in the docs and changelogs (Randy, Baoquan)

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1796675686.git.chris@chrisdown.name

Chris Down (3):
  x86/crash: Reserve crashkernel=size@offset at 1M-aligned offsets again
  crash: Don't report a misaligned crashkernel offset as memory in use
  Documentation: kdump: Mention that the crashkernel offset must be
    aligned

 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 arch/x86/include/asm/crash_reserve.h            |  2 ++
 include/linux/crash_reserve.h                   |  3 +++
 kernel/crash_reserve.c                          |  9 ++++++++-
 5 files changed, 26 insertions(+), 7 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

