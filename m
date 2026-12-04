Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417948;
	b=NbGc5btoxReW49SNh4nZuLQ92p+Gp7aoiB3lE1kk56GLpffZXNmLANugPJCEQDTMG3Q9
	 Uh+MhM140B0033DInc7BRpFt6xe1XO7ssEpokfKFbEvSgbGyurYbmoEB8WSaUVXFEB0hU
	 +PMgTglGsKdSOPOri9rYQJvoBamxDjU4bw9d8r0d+UvUWnepWYGas2evYxC+KWdzhxt7a
	 w8QHQaWKjsfuD/45iFhSdzCtxEeg+ZjpWOEvz2Q0v1Ta6khqtXCcLNSV2/esr69dSq/RU
	 oKlG874OUGotuVdzBagsh5JU9oBWo+17EGBe4CUjRbrAsJmG7s27jfYZzFhM1bdp4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
	b=H0c1SSIDW/HliCaFoeSstxtN4fTEK8gyW04hLT2iZJMsgaJVFbotPXRRmiwqG7T7Jlbo
	 e+9oaWvuqEhwVEoYdg3J3zayvB25MuCOP+dNwUg2z5VbMUERK2b3SAzj8jvaTgsV+HORK
	 IerzGcyCRopTpNAV558rmkexuCTn7brGktMZzSMht3M9Bu+5+zPMK3jfrvwvT2yyDbLf1
	 hnL1aqBX8h+dHUONxS70aRtfwRg3PvhPsPC0oxsDj+XIJdymCkulUfn2M97Rt3F7SqkAK
	 4JUrx96AEsM7/oQC1M+lpoJ59U1pFR+uEzQDbkZ23tshNOtJoLHcm0WRwMf/4KmVhyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="mnQ/nlBC";
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240F7606A33C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 20:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mnQ/nlBC
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5f67966adso12791817b3.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 12:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417947; x=1797022747; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=mnQ/nlBC6gewBcE2SETzWg/gIGi8ChY1v6eaPWLE4DwOD+5FrnOIptRf/COP/KVC2O
         a9w5uqvb7BkpMH9ptsenIjtmpiGzycIQ3d5Vd0if0igh+22wtbv8LBQxJKFMUsOeHBSq
         bdVM5t3SfbcQIENaA0wWATWZuTNI8ULxnYtqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417947; x=1797022747;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CV2wtDkFl+1pJZPW0awgPER/A2d8IQBNVGoWjb5ryo=;
        b=kuvpsOd5rNW7796tkbpQ7TaGE78zjoocMb4c0PH9iC1n5DDnlarQE42884X1/AUncy
         B8zywwQrZG8TvCgi7H3EteY3phXHg4b+ulk9cUNQdQgxrIsOkVckC1qJGlaJe+K1nI8o
         NYoOu7zBi4mATydq+/tRaT6l61wDsSYEfrjigEz/Yc+HCRtC7HjUtY0OhhFxzrbiGU7Z
         lr4ufWh5mFhMfolTY7hdvGYoIL++WkpHg5VFTpvQudtaNKcK3Yr+E8QTNQq/d8u663G1
         WnWAJNiLCmIIU1CcjgHrFxbPBoSIX4KnbjKRG/yqA4toM9h8+pJlP+gCqBGQxIHPXKIW
         qqBQ==
X-Forwarded-Encrypted: i=1; AL+hErHlGKzAJmjOgT+CZgWLhI6egB6SXeGtU1kBFFlCXHRFj8Xr78yT1+67fLvJUcSGRemrdUgVAqe4xIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn9VMaxjUty4uayX3XrtwzWim+43+m5TKFxSfervBMHvACh4e4
	Az6gI2lYV1S/JnsZZKbrxeKWbct1OYDgHvm3B09iKomsE9z9UaNWCw0fz4Dn6fQP+PU=
X-Gm-Gg: AZFdTZfg8PZqZMJt5/lAhu1YF5CMzKgLfn5Yjz9nAfnb4WymgC09IKvax+yZ9Ey7tFi
	VB+Bv9gIwAlFqBimsf+136qCDpimtPd/tjn574GKhBkm1whTFsy5q6mvso1A2DZOvhuDY3FQQRZ
	DJn+zRmxjVlFd9n0DmrqjVLZWTsComE2bzjVs2m9Yd0+S07BUN34k6/VhjBQ0dx1pHPcxE6k1x0
	uqbAwuCCVlpBvSyboHH7cv4Hs/Duke/UIAuYym2nPAI74h8r6iBf0VHWs8pNRLuxFRV1hNirgRb
	s39QFKznD7um3bwj2tlhV7OShnxRpHnrNHSAOjbrPz46b8uvJY3Ca11YSPMFkRT3l9tqUd4gqqJ
	v7oyN0BG+zK9Mo9nnMtc+gU/0HLkDG8OLxPWDY/ad/KsOh1nFKVifUxC8sWJX1gy8+wsnYjILTQ
	Q5fXxXda/VDBPcxJF3A1NUmPCsvJGifI1OtwLVUTJGPcygGFk21obyeFDuRXCoNhid/BOealXWI
	DF3kGuZhomHBrK9Trlf/NGD7LWpgLwDNXQksqmPNlp9jWE/vs205u6tONUPxzaZWkBmz+6XsnjT
	KafZn+qXYWeQrNZTGVYgOPyjamCNGjeWLEq7aYQjaATUugOQLoQ4+eFzTmgbkXUGbVwhnGAYP8r
	P6Khmg0osAFb7Yrxp0dWSHLW8NwEfcELyGb9je2fxC+w6FXlX05CzYbUCYnWK1OUyFcr2OanPR4
	0/e5U1qzE+rFtcP655SAY2qoLcS5178A3ZapdMEgh7BLa+LsCuL8dwtZIZ51J5kZBXg6k0o4Y7A
	8CFKA0osC5dlwSbN+6xAPT9YlHcPRG1jVb3NDQ8d7O4
X-Received: by 2002:a05:690c:4cb5:b0:8b4:ca74:6f6b with SMTP id 00721157ae682-8b660d4ecfamr17849847b3.36.1796417947049;
        Fri, 04 Dec 2026 12:59:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm14690057b3.0.2026.12.04.12.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:05 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:03 -0800
Message-ID: <02d1d407213475eee84315642dd1327d94413f28.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/3] x86/crash: Reserve crashkernel=size@offset at 1M-aligned
 offsets again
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

