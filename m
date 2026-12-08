Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765896;
	b=DgXzGJ7G9qbzkWfUa+628Kj0gaC5WWh6O+5HFIcimAKA/fi3n1NAC6JF/j/ZdUmBoUgh
	 koruA6J+nz4v6PcyDK6aiMK6h4enEZry+Q+N2DPTJPlTdOYb89INA7J83hCXAcK6icV9H
	 W8ZFOzRl1XC63SZ3esbpUXQknGSAWPVzjRoWXxQ3D0gO05eNohpGqzocT/aXrwn0Bxv/C
	 YXmKSRte/j/32sTPkytojFG1cv1dlTvc61aONr3FB7n7vdMwv2AWYUvLgyph6y2a6GYQc
	 29oiZK6TZxt18k4ZxreHgQTbVj3tC2MR0V4lmU2xot9bXsEU4yOxqurn6dBY3dGgmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
	b=Jwi3LgFFw6fFq0ShKIVeQTPjvcWaJ7V7AwkwDOVSgvhkz36dMlqehF0TRtVKscoDUBfb
	 xAEx+JbV8UOkX5mG/b3Ea0ggyev9o3ZtbvjJcPTwSQFN2dEb+uQ/Qmfi9qlMXMs2hCs3f
	 T/p43wQb4onhoZeMn3q5o5yt8/Kogrj+L8NGFr5kypeKNHlMFhylR8I5bnyW/vP1yqLgo
	 RHcZu6VUl3oBeBM/6RHyLE46J822i2BWoCQv61xe+hpZJGEQAMBwPPeWQMgbklCWd/7SE
	 I7yiGtjOpmw+eMqW699zYtygQ2oYOOHOk1IsIo2ndxgovjWC9ypDOR4fWDEw5hzJgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZgeE5aKd;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E5F606A685
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E5F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZgeE5aKd
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67990a45e02so301860d50.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765895; x=1797370695; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=ZgeE5aKd7tQ1bb9VQtZdW5gqzJE7aHfazzlHJWl1LCLIV/okUz7KPcuRDRICb6jg9u
         tJIG03sxlbl161EQR8RIcWUZs0L5XpqPl62rbB+Ie/g69yNxhv12ZBTQihN8jgPv3PRs
         NaKYmw5/Ve9/s1bb3p2kLBkdMa6xoPmt7Of7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765895; x=1797370695;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=RyueELmRaMinLVuYBBh6sdk1wC4wxlqyiB19eyLqoESrY7mSK9D+29epjczSVP76Zd
         KBEZsif8Uo8y4fhH8ZGqY0/jMNedzvzjSce6VHPTNs+nLpnvKY81Uyht4Xy8OylJ0Wdg
         Acr+MsUNYXOoSBVItuhmvpHggNJP+ktfH/PSXOMQPaHjrrWA3GtMU8DOdqCnq0DuEJGK
         pExZtjuEI+vXnK4k5LP+D9SQ7Nb1Q7vwVisXe1ftvQwN5i4ZpAfgqshFI6Sds327hxG5
         tDbi/Czor2Qi58DHpfy/On7oWpk7eSq6x906ZET1cDiC5oShqKin+y/jcN7vC3ltWEL+
         jSnQ==
X-Forwarded-Encrypted: i=1; AL+hErHKqMDx5OqvjsD0lpzq6F7d5e9TOr5OCCHLfk9E9NBpusmUQGpOHM1p9PyaVInsHCQi4wei2EoFxfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDmHDTDB7fzTOKH9XnsbO2ZMF4XbA1re/GE8Xn1+CenGvr9+/V
	nAx9/fjFhiRC0gjh7ENkim9bhuQ0O+UCXO4VOQBiUpQjRPNel+6djulsST2yWln4z4T9NwEL9df
	ErTWuyeDLA5//8W0=
X-Gm-Gg: AZFdTZfekRHh7YWMvGlNMCOXGbuSbKYpWQ3bYO7GARexeTScbKxOJLNaRsYIML4/bOq
	vkYLPIz761c3BuhibjfqVmgQ+G1k/g32gJH9j/o3owopLWAOqLMAqPWueQih/RY4jXlAjJUANmX
	qxT69b87kmd32BAw9e3uhVhsv8sU5K/qMY8rowzjnqdn75A+JTcl4eyzX1BKnB3CEIFifypWBmq
	NhjGq5IG7PBZEgPRkXRAhQPXBTfb2OUY4n/GdZGTNVnQZhgzxAD+hstsQ+ueDtleydaf8jEKT5z
	9bag+df02EO+RQTMU6hkpc6sQru0+LRCcCVT7jA6vXLjpXUE+KEK+Zu6zxQViQ+eS4UqEjVQgiI
	AgykLydHPxzF90x2at5gU6b/dGETJJ4ytVy3Gz1zvW1fdPeAd6KLsczIGiI/gIsn7FmWZr54vpY
	uLjGMiuznoZBhJL5IGtBfQ+FdHfGJqBLj9JVEX2F96B+VbYRX7PPV+IQEixNiN17H07+sbwUSIK
	74dABmfVgVWXRNYhvSJTFXzND23mdHJumopX3PR8bo3OPcG+/MaQfcyaaH6Rwjx224kHqxX20Oy
	VeU8bBLNxQKxaL1nr1Bk8dgUaB7HLHMQ8edDlRYM4HXVz/oZL9b2Bazz4FAnXdCP2/yPHO0iCnj
	DWAJDYXmVA6p3h6Eh+563zUmRJ6qQ42iAJEaq/NwIWLR5v/kEfIIyd3ZjNo+L6YanBlH8kuTvML
	cyMj1FSb6cuvQ3JBI+leCV8trwFAuk/MSL5yOjpMFWRT3L2RxAmOlwlEayEdggFD46xjuwuSyvi
	6mtJ3/p26/d1R77hjc=
X-Received: by 2002:a05:690e:4001:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-6802db60b79mr206894d50.85.1796765895387;
        Tue, 08 Dec 2026 13:38:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13c99sm390566d50.20.2026.12.08.13.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:13 -0500
Message-ID: <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] crash: Don't report a misaligned crashkernel offset as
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

But the memory isn't in use, the offset just isn't aligned.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Acked-by: Baoquan He <baoquan.he@linux.dev>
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

