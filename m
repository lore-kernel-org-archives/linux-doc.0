Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585140;
	b=bjzQP4X9srCgX/lsThtxu5v8UghwtZ6gX71bLNlqn8LNvA8D075ro2Fh/SFTEI2ksGSz
	 HRevr3vWe5PvvAxv8NJazJSRdo1Y34A6Qk+NytwV6E+GaEjX47C5J2GvcvuQXoo0QbYKa
	 bDv6Qyx7b/vRpa3rGKUWVidQklWz0AWLCxF/drzOj8xxW1szSj2Rjb4eZj0wJQMKHa1P6
	 QVCWENtuuFkHiFQOrijux9fooovHymwNlBxeILVOs6YyRV+U6hFFvzNNdUCiJ2NJFrmS7
	 yLDbVctCyOl15FGNVSAAFs+bdxAEzOHN4JfeBPxkFoWRbVfLoTb4CNItgbkwOczl5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585140;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=elucqkY590mqWV9HAga1nQSQeAT1iex5R7lGH++ggoDj3Q18orbp4J7x4r9loacYf5Ls
	 sKAkk6liV0d/ckjhbl+mc7P/HC3uEwyd4gpF4m9tMoxebcJDG7sTP0FCFnIGmcHqUUMF8
	 /NKNH0q/tYPZm1TAk8O2Gpgis2jvgHymHhwfddbHOcHO9AkCKc2xvSkpYjvbnJKRTBgeG
	 CtLYtFl5U+0rjIW1A30uig2+83wcCcKPtDRXqL/jBnQAXD5y57fkWY/axkBXnzFep9m5a
	 oMaXJJKSb2PSR27zm9iXBgLrC5tC2FX686REHUHMFI5xEbYJ77XfF59cjIjHqDVbAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gYS4W0mO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jWDiDhUx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08051606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08051606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gYS4W0mO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jWDiDhUx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=gYS4W0mOBY2apaiX6OX6YbCONbnsgqw7LdLWsNwuM4Cfvm+FCfx2lnqyhy30Mj4t3OMB2t
	PwYmkhh7EOtDvj02acaMKTs64TDV7MMDhiybr+kpZvU2JdkO4vihBj/9N0qUZfN/CqfGfO
	R/JXCMBFmSdvH1hqGCV1xhrvxEl5o0Y=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-x5kff_pJPyK0QkIM1CAoJQ-1; Fri, 18 Dec 2026 09:12:17 +0000
X-MC-Unique: x5kff_pJPyK0QkIM1CAoJQ-1
X-Mimecast-MFC-AGG-ID: x5kff_pJPyK0QkIM1CAoJQ_1797585136
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2468373a91.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585136; x=1798189936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=jWDiDhUxSe0DddBbTkD9Qwwa8GrNK1XHRXzJ7PjHc6NCEdkmfD82nRCo4/M+Xjtmsr
         VootvCfFbaCRZPmgOnEUiwkVWtIqbhkiQ4AktW5xmhcWi4MF+e6KNZXEUfDSCd42oXLU
         RFs9WxmKtCFkOeSdgHgi9cR/Pv7LoAq4gFjqGMe6Dmt1XKyBfhK19PG3PFTc4GAtI4R1
         MlqDtt4WtfR35Fvf554oeVbI/a1ouyPKhCB6m80VSu1z4k+bzvKv0zSZc4SsWobAoNAv
         oWbOdMnsTzu7QX1Az64hRj82dmGbc1FkPbb7FmtNDf03lAyujgX3b4xnSqWzSB6u9w5U
         QF2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585136; x=1798189936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=zQTdakpbtNfpI4s+kFIiDv96NomyZIbidxPZ43uxycrtg/vv1W5CsbMtpPW3OJcgT3
         YCkjL1N8tnVY15oxdwWFEyzO3EeKkSbXhuegre8Y5L7JMUxFR/Dzt8tRVYD1y6uzTF9u
         gZx5xDTDL77/LTBTi4ziFtModiAS8g05cpA3d+ulI1OHA2ggTKbtIuITm0nPlt2hw2zg
         EvSjVyvJzYaGYyjBeK/BH02VZa7OUaqVwIETMSSy9zpvzHFDDbxrV4DAFgHCrroETmp1
         JxKft+Kka7wHB+jGT10dOVyFO1/SxxKaARemT8vcS9qLoF+Ca9GjjnEEnm24xVppsn/5
         xKSA==
X-Forwarded-Encrypted: i=1; AL+hErHSTaaTiym4kt9lbpR1FAA/RHCO2ieWYL4Yfuu8f1aaGltoUEF3RUPCdFVcc5mQU6A/X8MAWfxXLaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjPAEvLdmRb0e638HlIimtQVxLZRZqPGnXMfvl9IYx5iin8a3k
	1fLVR9/UduzRbMz8QosSLUr1jcQMfGKPebhNleIicOKmCkWj4BLgsi1ssMW7PnsrS3wHGYCTQXR
	DqH4kF/E+QeJnH6OvOXtznkTBhHW2lDaRpmwzGTqtHn9fBQi5ulztAeCPkwhnCA==
X-Gm-Gg: AZFdTZcdfk2q7TOWg6qOLL0uOgoccU0i3ZssQrKKaAhEQuVbuMIvuMl8Q9rqwGaP+Xm
	QzSz0ZfIaJGifhDgP0u2HCMF+eSmZtl1YjsjtphEeiXFNA4AGCQGuwCCleEzFMtxlP4egL1YsQt
	iFg79p3RDfECV4vopjdRLSDJ5EYynChLq+8ZZl4znVPrDcOzwRizjGWZuBo4j52TF23etry5pZE
	kvARCdPE4KArmKzZXYjZVvKyl3n+4NOsqjcg/e2E3hiU78jPLDdLGzvuqcZxyC4lE0GiTa7a+5T
	MYxvyPQMKsaMSg9YvW88VYGG9UGWn5rHPd9glquL2Yc65C5RWI9UcCEVi13ZHpBz55W0ifm5Qnx
	ZwgxM42WT7bIuxCrgNxuiv5eAV5j6S5pneHPTdTqGOwDUm4XzHvCU+GgMg+FYe4gXbm1BLKQY3J
	oWMN/7njA=
X-Received: by 2002:a17:90b:1d0d:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b96fe7d47emr4043664a91.36.1797585136351;
        Fri, 18 Dec 2026 01:12:16 -0800 (PST)
X-Received: by 2002:a17:90b:1d0d:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b96fe7d47emr4043558a91.36.1797585134867;
        Fri, 18 Dec 2026 01:12:14 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:14 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Fri, 18 Dec 2026 14:41:47 +0530
Subject: [PATCH v4 2/3] arm64: kexec_file: register the EFI zboot loader
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-zboot-loader-v4-2-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)

