Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675716;
	b=AorX8o9jP568DZSxKA3Cbo9GkZYKEEk95PS196LgB+4lEY+HpEG7dB0Jzb75re00b2S9
	 M3bmhudwczp6uZnICiskfNWJjN+YkJeu3zqVjVG1fPHdGo/MN054ZRS2Pd3r0qEawy5RM
	 eHxfDbY2etiQLC8fRgc6OS5lkhetInqQJMz+vDNp9awlGn5ui9D0BBZBO4YJAPIcWckuE
	 zNajtZr/F5n+1V9NDWb9HfNkrKsr7Jc+RoWvJmQrOIt+SQ78dPaQBOG9lSLFtIa8BaWVu
	 snS64y+I1F/lMolU1W6WHy8vW79ymA3W4ouWBuKFzWsnehY+DO4kikc4PVAWj05qhwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
	b=0GrXvoo2aIwiVdL76SQfmRUxHyimxBoc+uOQzhm9WL5rSLtwiIIGY0iIJqw6cZMCWJe0
	 1ms6OsIWn4RMnRwV2PwHlt55AA87Ve4NKdy1Fgl0hZw6J9i4Uv9Q2x+WEdgTa7SdO8dJk
	 5RdFUxF7ZRpEFwu8f+1en/5h5fSLViBoybo+gvkW9ZYjH9u/RrpbfH0MhCCTnVJO5+lWr
	 nKZp5p4W5LH/cvrD4AEHZqqW8A/rm2/qBEjP3OMDHltsDX+EuoK23HBZSmr9jBgYn+6Rk
	 0uq2npDcc0pELXzVAZS5Kt8ijH/rAHiZZuKHQyykE6J5l7quNHfuqfuSd3iynCuViyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cmoczkIU;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DFE606A6A7
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 20:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DFE606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cmoczkIU
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67c24619b19so41636d50.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 12:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675715; x=1797280515; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=cmoczkIU05rmLSiJq6fPEyyIcnTEd4mJVjcM8B2JJ3rCluhYcQd/op5bIVnkdmkZFc
         0agXQRJr3QJW5ex7J3SaXD/BVYYv3g7fpjD6+Yi0F+yfvSWDJYN1GAsLCFttdoaXznXs
         97qAPdfVJDL5dyKk21WCXKjNGKgtm9Dg6NUKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675715; x=1797280515;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=v1HLz0ezc2eBO3j6lao5VWzx5wsPZSOMCXqOEAvKB63ol1RPBuV6XY1PNFigGU+AHV
         135pEqDktwLvGlU2ofFIJvlMeHFcppyKA4w1cywADHjTy/zRR3smP5MBaFnR2qGzCqga
         L1mAgrUVa8/86LcfvCMSyiGkFRCRoCvKZPqafK6JUOSD3JSlsMNFnStE4b/IKC7E1Pl2
         GmPHaJ1nytJROwLe+EK1+wA9vi+CRUGVhPTTzx5Ggrku5V5SbBg+dFv4B6L5/2dFEuyY
         iz0zP/MhAiyjmOzT98qpenCR3zIyvgNvCMVLT4SfSOmiRLKbFOfNylciGL6fZlBy/fUL
         h32Q==
X-Forwarded-Encrypted: i=1; AL+hErH21OG4nvQl2QYlmlqNt3XaCBgF54Td73mnveSPg6XB6JcJoyKd0Fl5w/0r2plmX16XczAcHbTkCaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjQlxYQroNwRjNsCx2FyPYx6aE7SmMQOaDNjUGjhtzrVvza/du
	6/qJ6wyCN77+R4XzaBvNhRwllegGjvRxl6Rz0tyRzK240t4Zr0iYgL+o+LqA7ZDLe1A=
X-Gm-Gg: AZFdTZdcOPBCowyQSaxui46XXQ1/LBrg3QcWjvevtctd8/+qFJO11SJIJc7IEmzTIc0
	kzJAu/E6XWw74zcktQAFU3YhYfquN0IBlLWgZbnQxqew4lxzsI87lXpHaUkpze1TeDrmkhT8lKY
	WcJBTXGJhvQM9e25+hWxveVsIuvwA0Qr6HAilnJpb/C1qgfHOYkt3nRJpGOO3/qCY+TlT1CTtZq
	A2jXVbxpWjxiPNW9PCfhmys3UahgJxCxBcqqAcBrDUlUS45UeVhScA4ol+BWxxOzMrB2BlwsCJA
	Q2tUHHh3BKlhPCi4TyCCaxgvve7TyGUhQeU7oZPGaQ80D/6yQ20Ckhp2qEBthXANFgDg+jgMV+d
	9GuSAMFhKOx7OE1ihxZdA5TLltPQos/e8jRZ41ZhUluws5MR+VpjUsjlhUj1dqgaxJENcxZWW6u
	bUr58+zqrvb0brlwoy2FAEBenR6dHjjiByQWHPHweVwalWpOZevXHN7IzwXQ9YxKVsGqO/ngHek
	zXWCWWKKJ0m4a8hNTcDrNq8AyJDsEQVkoCSE851br5U78A8zZYZzo/QWJeM+fDHBNeoN2w1SPuE
	v5FmxYYyXcwvGIeeAKViDm0+9Ibu28rAaLloVgWQmEXlnyu6fM/qFkF38kjpVcEplkuJfxlBDo5
	vLNoNdM5fzj2Rv0UywSlXMhDXFehzdnadjMA64buJ9jBfno9E4yPuJFAK8xrqhOw65G9gsq6AHM
	2D1O77zdujJ1ij3uyWRszDcma9GZdOozlBEe8bPCsupHJUhl9/1wZHfnv+/wyNaOGxC4eSyL8Wp
	DA/TPDAJpE/4igBAz/Nbc5D7xkM2XKnBbzCqqC/cfVm
X-Received: by 2002:a05:690e:a48:b0:67e:bb56:2523 with SMTP id 956f58d0204a3-67f7242aad7mr5102082d50.31.1796675715278;
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm5273860d50.9.2026.12.07.12.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:14 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:13 -0800
Message-ID: <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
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

Since x86 moved to the generic crashkernel reservation code in v6.7,
crashkernel=size@offset fails for any offset that isn't a multiple of
16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
easily have over 1G of free memory:

    crashkernel=256M@1000M
    crashkernel reservation failed - memory is in use.

    crashkernel=256M@1024M
    crashkernel reserved: 0x0000000040000000 - 0x0000000050000000 (256 MB)

As you can see, the messaging we give to users here is a bit janky too,
that's fixed in the next patch.

The bug likely went unnoticed since the usual offsets are multiples of
16M, but nevertheless this means that a command line that worked up to
v6.6 may have silently stopped working.

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given (which is also improved in the
following two patches).

To fix this, let's add CRASH_FIXED_BASE_ALIGN. This is the alignment
reserve_crashkernel_generic() asks for when the user gives an offset,
and it defaults to CRASH_ALIGN, so other architectures are unaffected.
x86 sets it to 1M, which restores the pre-v6.7 behaviour.

Fixes: 9c08a2a139fe ("x86: kdump: use generic interface to simplify crashkernel reservation code")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/include/asm/crash_reserve.h | 2 ++
 include/linux/crash_reserve.h        | 3 +++
 kernel/crash_reserve.c               | 4 +++-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/crash_reserve.h b/arch/x86/include/asm/crash_reserve.h
index 047f638a766d..b5dafc771325 100644
--- a/arch/x86/include/asm/crash_reserve.h
+++ b/arch/x86/include/asm/crash_reserve.h
@@ -5,6 +5,8 @@
 /* 16M alignment for crash kernel regions */
 #define CRASH_ALIGN             SZ_16M
 
+#define CRASH_FIXED_BASE_ALIGN  SZ_1M
+
 /*
  * Keep the crash kernel below this limit.
  *
diff --git a/include/linux/crash_reserve.h b/include/linux/crash_reserve.h
index 30864d90d7f5..5c8cce363147 100644
--- a/include/linux/crash_reserve.h
+++ b/include/linux/crash_reserve.h
@@ -46,6 +46,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
 #ifndef CRASH_ALIGN
 #define CRASH_ALIGN			SZ_2M
 #endif
+#ifndef CRASH_FIXED_BASE_ALIGN
+#define CRASH_FIXED_BASE_ALIGN		CRASH_ALIGN
+#endif
 #ifndef CRASH_ADDR_LOW_MAX
 #define CRASH_ADDR_LOW_MAX		SZ_4G
 #endif
diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..d3364242e3a9 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -393,11 +393,13 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 					bool high)
 {
 	unsigned long long search_end = CRASH_ADDR_LOW_MAX, search_base = 0;
+	unsigned long long align = CRASH_ALIGN;
 	bool fixed_base = false;
 
 	/* User specifies base address explicitly. */
 	if (crash_base) {
 		fixed_base = true;
+		align = CRASH_FIXED_BASE_ALIGN;
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
@@ -406,7 +408,7 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	}
 
 retry:
-	crash_base = memblock_phys_alloc_range(crash_size, CRASH_ALIGN,
+	crash_base = memblock_phys_alloc_range(crash_size, align,
 					       search_base, search_end);
 	if (!crash_base) {
 		/*
-- 
2.56.1

