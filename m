Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417949;
	b=Y4sSmlgQ1CXgMJSxn/+LIeNCRyLDj0bhXAti71J2orPXV9sNkabA/vGolYL4Mngi67nF
	 rmszBUCDZDw8Pj3wj9GpDJtCUUWanYZ1xpmi5ezMg4gIMekiKqZmppNq/328xJVk7yp1H
	 RlW5kaIZzl7zsY4Vp/S9thsmul3MAayx3LBikO4/2wmQ9hORphP4VmOjwRrAcGwVpnvEr
	 rzn37sO/nAl0T1JgwJyRyG7Xy7mtwaNuPZXXWEt+/udxGV1rMVS+v24D3dBgALIYS/SyO
	 tg1qvtLzUtTatimQFEe/ZL1riL1ALsCHqFW+Cic4PnHoF3t5p9cAgLnCPhcV6pCSo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
	b=JZjp5TUJdJYyKz1o6zMMNBBj/atp9t6wZ+0z4YPKk7WKfUj3BP8YP4NhfSj+quNGL+zs
	 lDTWEi5FZI/ck0Rus57QLaHduUDjFH9c1Y/NwMFp0U8HDHi/NLvlNWUfIy4MiL24d5qKR
	 wLKmadvYH3hTNRVz+G5NRiBy4mE26Dk75C8l05bPa4CjPqMt9rPI3I7/FQuDpEnyKxHkn
	 vIwu47jSaMZPxuMIkA5dEqvUqmdOfYHhZA6UIzQTxEEnAh3MHFr0j/qBWMkhpDguXNvtR
	 LXIrQImqs1ssFXWpUfFHVhRGtQ6f+k6si/wdq2iKXZzvivKOnp66yNpYh2yjaGPl6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XD58AC7x;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60861606A691
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 20:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60861606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XD58AC7x
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67ede48c826so930201d50.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 12:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417948; x=1797022748; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=XD58AC7xXul63hNujIEFGDuMa2Ft+7Zriky1jleHMA1e03m/qJMQWKXaYcbtewj3na
         uzG57WY+VBOvCkBxOx7wbh/TLc6DBjm54PDyHtpz0dwcncBx1gdfcmsRR8xjUGmjPxG6
         zBNTcm7YDf71m/Dt745XOInYz5yZGh9v2wpx8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417948; x=1797022748;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=EGvuktRc0AWOkoEGzUcMkL8EBPJFPFOf7loL/AA9sCx+8isOFn6GOWyM7fdzvYQPR7
         fXAc4Yhp2YWJsG8LBZvGsp2NhPBF6V4HHBMbFwnIbLs6NUsYb2z6SRd2ZVOHszXrFVqJ
         bgrum3BE6Tiefb8Lm/8dq5bxMkX6VUVpICImIZumBek6ZBEVRbq7W+PGaGBD8hI1fp5F
         J7uVj+S3u5dpUfgOZk8c8Om0dHxKWDTi7ka0qgoiY9z3VjNifJX1XqcNNdD4R5Xhtfr8
         V/EK24MVBqVnQTLozNeef1dwDYqfO+KVfg5tVTWtjKJt6KCq/CFPzV7awTeQjrvSHui7
         NrFw==
X-Forwarded-Encrypted: i=1; AL+hErFFoBAY+iy4N9dcLKTvU2DZ7d8HMIoll/4XoCFmJfkabf76NW5MkZUawmow+3mYvuL+L1iMqVJ2zHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDi3f9Jiag6z3kQEn0b50/8KNc4OErAmGbYu3cmUlJKqSvrorH
	QkD3h8uj+wh8MymGUapffilaYC4XHgMw4gtEupPw0AMVCj01jcttkWNvGHUx6vs+yvo=
X-Gm-Gg: AZFdTZfB2nUhFUOdjuo/arvXDsTY9bkeKAbP+nBIToauZit3Ncv3E92MYaOecjY3n+j
	SKce4uUP3nZzpzX6A/CNjOLGk6I9qKVoOX9wCDNtRoUU4J+4hq371atE/HfcypmvXpY04qcgufH
	EwUXQrWEFyfPHT006Zr4RJlG1LWBqPRlKXHUE+70t5kqDWHaWXG/IU+CxDzkKRMpPWWz5Y6WB5X
	mlK6RmwdR4p6Qojn0+njNcZfQiPb0N/whO/JBveOlfD7YeJ/JS85W8IPeAaD8THluKMBSWhfAsR
	a4lHX2jAtOijG4/U0EA+9fgGtB4BPO/kIx9P2AX/6DKUBHz+GXMJxQvMmdn+Wrjd3ewTKJUZm6z
	GXj/aIFYRQC6ioFBKtq3+hB94uarNP0ptHnKfwDCeaq+V1peZW8CAig8ErKtUghLwXolJ4M7Ru/
	bQNkKxeyxTWUU8GqFIgbW9pKnRP4cMmh7KvFySIvLqms0qzY+Rp9ar/jpO3G76CoqHmz6+Ks9vr
	tsXCmN8x0mW8xFRKU5/b9PU27jkvhAx93SST8fpcuqYSirfHj/rPhpEAZok+DHgz3Z/qHYLFHmw
	eUzBzvjafthuzQOUziIbEUQK44bjbngQGf31zL3so0rPPDVDRQ/1kTUFuha+8M8Loe8OnDmmK8Y
	tJAzT/wwX89UYtvrNNaxOq51US9jG/KRZQV9PTG9QIm1ma/XZLBkyxa+rKkUGlIyqUXurfJzGGq
	Z+4l5Bx3lBD94XprwsIbuGsS4IrPOl5iij2ZbvdBQUDjOm20h5/C0pnK74m8IxYSBfR5c4zRR4D
	7fabvDTD2tHBjwZUmKI+JA=
X-Received: by 2002:a05:690e:11cb:b0:67c:1218:f0d9 with SMTP id 956f58d0204a3-67f72437852mr1299226d50.35.1796417948400;
        Fri, 04 Dec 2026 12:59:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d9a917sm14950757b3.29.2026.12.04.12.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:07 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:06 -0800
Message-ID: <6416d6f5dfad381bcef751482a4cbecece14ee3e.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/3] crash: Don't report a misaligned crashkernel offset as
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

