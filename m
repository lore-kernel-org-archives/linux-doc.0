Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512155;
	b=v3MnxXRGsLl1iOctFkOENNlPgf9foGi3C8Yw7/by/SC2wM7H4QhQbdDn/XnVUU/yP47y
	 CmsXAmCAnlAWnezxHP0qm/kC8E1d3yUjCrUDi5f18cmgPh1fgisv2ZhPF/+yTBd8PNFZL
	 GCe9iVuNN+00zyFcdpRLRbv+8fK9xSzcsSe4MjO9j8uFnl4Ea6XT2p3G5VvVkSzWCPxxi
	 nxn54AmGyuYmRnQKxM2tlZqHEtjAf65BjWPnFCB8eyufE6JrSYgKrj9485EN7GU+8Fdw/
	 RoqvRd/3XHKdMYwErmKlh7VddBwopT7lWpIRHFu1iFr5vQCDfjHJ4IC+fEGSUnFWOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=ukEHtA3802rw5DtVqTNyVTMeU5YEjMY++o3/DBagUEmbMw7DsR3YUECmcswZXzxYPlmI
	 mi5og2VmDQJeB+BnNcdwbM7gpdCAlUYbzSEawWbv1kfbh65BD0VHAf0ud9yIwKLbAyJm9
	 V8FHFe2g6a0McviEDVuJXHqW6KtpFBlO65jDsKvRmeSzPuzCW6m+jnOIQ5gZIJtnFF9Z/
	 AD0QFzQY2cWtLmInSdczjapQ84yrlOJriGH9mlUwDPnv6hM5HLA+Ehii+7/j21RnTcBtM
	 v99Ptlsn8nN8VdNWUI5DLgXmpBsaV5/PvYhP5Qq18F4icjnhhW8/ViKvOuGfM+y0Zbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cIQMKumU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JeXRPLKx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CDD606A32C
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 12:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CDD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cIQMKumU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JeXRPLKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=cIQMKumU0QNlfX0GYiITe/Mg+Juo/4F9Cwl9zGDLRQciqQ9IF/tocm8RW29+WF0RXll/fC
	n65vgYsshpX046HjlaTAJ2/OL6244fZFN8X3bUmuBd5dZMsDmGPmhRAiIW1Fv9r0ILzzqL
	SbegIwoZ5TnCVD9tozgxrsY9HHjHAbQ=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-apCk45VUPp-D6xbwL9NruQ-1; Thu, 17 Dec 2026 12:55:51 +0000
X-MC-Unique: apCk45VUPp-D6xbwL9NruQ-1
X-Mimecast-MFC-AGG-ID: apCk45VUPp-D6xbwL9NruQ_1797512151
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so537024a12.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512151; x=1798116951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=JeXRPLKxs5FgXCEsQbauYmRbd/e4hypzDH4JDWXNJYrW/OLRndmSNCTX9ze4QD33Wf
         xYdjBzqLpka74itSvKIGChMRUHlQ30yvJJXkgDDFDpVOrGexh/wkQMNQadenrFBzHXkP
         HMHKNvnR/iGOuX5MEvjCfZnfr5KYOF6de3ajPZQ9Q3ThWl3lqTr+q/6He0l6DVIudx60
         GsEPu1d0bdaVon9NmpxhWY4SDRZGTJaDrRRRhctKDNYtpRVbInV/hUe04RhLAo3eyw1V
         slvGZnbc4KYiEPSY5PauGxQwCgKF/yKxSl+FM760GHGkDQJNGiOomyO2DGNWcP87vIw+
         9j5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512151; x=1798116951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=TEJ01yTGrmb/AzWMiHZAD9w2jzmmsLomTJKv7kuHmjDPq8RGhlaj+6zA4X2brsi/7X
         nM/Q1o8XEvpTUuZLze3+g3XQhit7cSavB+qsSLJaBNUQ1ZX8v21ejJVt2vpTAZxaMfoN
         wYqBy8Zx+58gV39C2Epn05a8bYwxrszBHdGIt3vpAe6Kx9L8ww76rOiWiyK6CY6H2cZ/
         R9AbDDtIc8VhZOlpeyLvQOz0ptKeCBnPkl6WazI2ewdyh+OlSK23hyQ7g4mD3whZqaAV
         q3ZCPLMTvV3kpqDsXKi0aB4jHKCGDh6rp742DYh2qSSNGORKYa82J+ox53NRTkIa2WcU
         RKBQ==
X-Forwarded-Encrypted: i=1; AL+hErFlTTt45hewxyRX3MXiXhz5egMZt4KB4da1xhQPA9pzmEYhZ58R1V8omVtiU+Rm5kWEub9xqukEwLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtDBS7zFG8DJbSIZAhUm4IHuMvq/j6jVOQXHV0d+wlWr5ZMgCq
	TQ37AziyvYG4BH/Oof95ouzHQ8qDGoPzwb4c5dhJL0TJxQtiK/Upe4cy8Xm+LrGQuMqDc3CcpEL
	gwMaDhmebmRsqZp6MXAQSEreOD9Ipp9brVME2zZxREWh4Z5xQmIUJYenLV3VaFg==
X-Gm-Gg: AZFdTZdW9JO9FdgK+1EzaLusMUYrGvT4Xf+Z28IhrDLq4Y+YrqjdFXhWp8dXUYl68Mq
	kasIEvT1jFG4j/Bt2Acu0/k3xd/290aWibVIYEo2Ow53Zww1fkGeJXMMJsIuoZI1SGKkqZ1qKui
	GYl/Dp0Svmq7OyOWWTBptH5Nl0e9S6egNr37ipxWNARKP2a+LuDNXWxr+6HgDOXEOSo/OrFiPCt
	dUGi8Z/HLCPplsE4MjyafdcDZDEMKyGqpReOcVfEkaWZd2vuedvCDLCJSqLE+SHhUk524lpW20E
	yxmLtCwKxKGIvQmHp2qo2aqycJ9eMSManBulO/2pYEXgt5SxY73IOUO62Kd0rG3SKEFzw3NMtlq
	3LscwN2/W8FRZeaqlAcqr01Hgzqqjq1s2UbaWOp1NusugisTNpeW3eZaW4vG7Qyz+IfTL2EuZEQ
	E=
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330179b3a.38.1797512150813;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330154b3a.38.1797512150377;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:49 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:23 +0530
Subject: [PATCH v3 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261217-zboot-loader-v3-2-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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

