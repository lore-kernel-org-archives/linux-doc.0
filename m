Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675718;
	b=Cxc13lf2lQ/eDx+0SNHDDIhkl+b1gRcvMhzJe6UDti1W1mNVBkFDK19Tnz+a/B2LB0HQ
	 uNDWgMJyQHQ4NzXem4vjpQJ44t6tNdoo5PD9VricDsxduLS/sUph/OdFRxVk77/p7PRcq
	 33+byWdfNEBg4q4QzJDI5fDtLUmPcRPINz0p4T0sL16nNuFHyZFx695vjIvL1w/B7Z6ws
	 XdIc0myeTF0lkl1nwZK0SZzU4PytDMfug0BM29Z6N0GUlWAc1Me5Fu+5gNPwxLULU77Pw
	 +3Lv/t2syzSVX1bLVazCSGWx7z8/ksh6FKvh4CfoxTpqD+XhAvzvFhv9phxw00fyZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
	b=ZCzww6OR1FAAdjfW8P5tN/MlURHWvSIfnAtSspk94kZuSf2LLEWPumhqqyRbzOo/6sc3
	 GDO3fkQLUjzgcjsf2kix575jQJwI0Q6rxIMZQQJhMxvKFzmvY2DoP5bIeb2Y72dWyNvNZ
	 JP8Rayh30eW+9TTk72/XtG6vg3gw+yNKPXuGZRREMsXOM70svFkKRRMX2zPGIisUOjbL/
	 /fpvVxME5uN37WenAGuDkkr74BoWwgT8WyQrdET3DaBgem2qezbblI1KM3fOQ0snsi1A9
	 i8AcX1zddwIjnAIIR6A/mx1z8rOADjQaA7Bpnwp1m3KM3R+0cXTnBluVXlp1JfV2mzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MYPdeWpO;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90832606A6A7
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 20:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90832606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MYPdeWpO
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6798eb0d190so2832507d50.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 12:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675716; x=1797280516; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=MYPdeWpOYRsk7dHqeUOR4mXeSvDKzcKH/kaBT68nwynKO86DSPee3ftMksIxQEjedB
         XkwfTPpIGqMBNY4rJ5wcSH/yUMdtF17aP1wKQzCuoRunrW0AKgPDxNPwUJvQ/cXNr2bN
         Hr6c5exv6PKVo+fGZSPy0Plb0Iz5cXduczDM4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675716; x=1797280516;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=27SQJB5bT5iWdne91a1qZoH8vhsfoemZhObIIsKrHJMDVk2mBtMlel+aTQkFJn8xyR
         4w79AyleKKPsEF7iZDmDwVn339cUWia5VUHN0QXcP3jjiudE9abJeSSRwbpk2HCql24X
         qqL3cvOSJZQ38qBzzYGZ/79jRY7kT8iIoZMTtvPluTAicTaSTwpFNH7cVAK3qT8wtT6O
         IXTPkPw2Ms/Gj+Q0UKQIlGJmdbSnie2UUN3fcFsU7gpHBmJj2OVrNR45DNnh3cWV1Wou
         TW172KoFaEk4W1dQilMoIfimEXBOfKEv91I+h2jy5p9jXCaERUmq9RVpQdfgLPStTGMS
         nvXg==
X-Forwarded-Encrypted: i=1; AL+hErG2JStW06gzRfXC2AOIYXhAj0ztNU3CE9vO59wtVpoq6O7P3BGE0H4aSYvfyombl4qWlH5HDSwcpo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3WkFtKx1lVCdMrScLLVDjrHEnFq2rgBdGTODrwnPkMRc3gCy9
	ARlT7RWJF4BGBlTPFP/stEf9R4lHcdtMEZCMHDNmuL0iUnDMZPQ3+EfvOto2aSjbQqA=
X-Gm-Gg: AZFdTZe5OaY2MXGRuweUyK0CzYYuQIegZUd4OO+GKIbYSXyp4LrPn3FoEGgyNxJkRTR
	/aaaFOcibXnUooFW1r43mQG02YM7e14kiNhCwC8XiROzsnd0kUA3M1BpnJ4oLFiyBVaqpA6I6KR
	8Nxft7re8MnLepVbTr+VdtTH5E/MMJm4+y0D+q09tmjTxnqyi7GUacnVf8SjXZO2v9fqRErH/Zz
	ZrMqKhCQ/vEpnIwfiB2gtuY1TjFGV1YBYh3SA2gpp+01fGhnTyZvyPAfYC5QQFbWMwMKReaNVFc
	MF0wgCDHakAtPJUkoAO5KvwV/U36/ig/T5mxxKt3wayb1TPWpZ0QwHHtpkvq9Isizu0MIiibjI3
	ie/V0RmZzKv0pFf80ubxWUF3gIcadl8oCqHczeeNChO7thQl8SjZLFZ+VKROIpZ/5EuobTrsH9u
	M4eUIhA7PCm28fxW0/Uwy5efTgQ2Yhz8FbztQm84tk7STUHuDlQUZVCfip2pnX40dZAkEmYQlah
	TpMWoq5fX1lz2DY/8pfC5KbtmClh1cs9bW86g3sYmcOIdq1aRdLR5SfR79yqYASEnmevncL5soZ
	I0v35/KOkAeG2x640bsiWYPDbnPuKlbXsYkigdrWidSSxfGN5B0GBh+LIY+EZRs7JtqkHxubNRG
	tY8aF18M4qLgluSSVbPHbn5Kdtts4otx7ozKczzOwakJV7C0rR04SImUbu0+FuFpUN+nUM9K8H3
	JGS9L2YiDPCc2vhdd6IHW6ROhd6jur0OU4sRUb/WR8kSUboNnq0RRBZsDMSTBkHrYgTrPdbvMP4
	JPw214hyhc6n2CZJQnxc+A=
X-Received: by 2002:a05:690e:80b:10b0:677:d419:8a27 with SMTP id 956f58d0204a3-67f6eca051amr3502168d50.51.1796675716590;
        Mon, 07 Dec 2026 12:35:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm5021755d50.12.2026.12.07.12.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:14 -0800
Message-ID: <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel offset as
 memory in use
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

When the offset in crashkernel=size@offset isn't aligned the way the
architecture requires, reserve_crashkernel_generic() can't reserve
anything. Rather unhelpfully, it then prints the following:

    crashkernel reservation failed - memory is in use.

But that is codswallop, the problem is that it's not aligned, not that
the memory is in use.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/crash_reserve.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index d3364242e3a9..817cfe6b7d93 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	if (crash_base) {
 		fixed_base = true;
 		align = CRASH_FIXED_BASE_ALIGN;
+		if (!IS_ALIGNED(crash_base, align)) {
+			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
+				crash_base, align);
+			return;
+		}
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
-- 
2.56.1

