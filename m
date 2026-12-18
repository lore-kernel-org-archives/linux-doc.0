Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585126;
	b=Ioi7FH5cBfmXW+92a7w8HG3igEsWDZ6St7mzbAOTamEBreIzQWInflI8pE2zhSUpKBMa
	 rT5yXHrXnsEM6OvdcU9+1GlAkV0BsoMcUcRklhaSjRJQMFMEqCeO+DZNZRS4y1phx3eS2
	 04Wpb7gFtbIFCX5b76dqYGCHjzZZ8MGy+aLnZ4hPSrhf54SUYqZhE8llaarVtKzSzLdj6
	 /a4tksCyVcU4oMATzo+U5j9Dqpt397ZAoU+kQu7psvaLfe0BCVFOwhX+vv45yQHH+/9jw
	 8sGunWZETCef2xPz2hoSZbEOgXmdCra0O8qu/HIDvWjX3UklnUkvhSuZdTQBrx0/lVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585126;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
	b=1EyHptlVc5XOd/8Q0byPCVhsJCy3afSTDxS6RvS2vmkREWmnNXf2Foa9Jz1dBHwrCBzq
	 FlrlKUAm6ZplIJ5la7BZvCjd1ImwpFqtbLBcwM+jxuwYFSdC5+wRhWrXCekbYUW/KovXj
	 6JbOgxH4tkd9mVPjJLlu6mHPWphTOW9XyEhx1L1dMYQ8UU1f+XVV4HMO0mSIwSHPZ2RK8
	 PKRLLlhHTXGqFyH6SSdvgjw1Wi0hN5SofsWxQUNpNbAe4ltM4pZaLh1fybtpjjLbaVEej
	 1Y/hs1A3dOphMbvkXiaaYF4znb5IDJWh5lqBv2u4K1MRHXkwe1rUKQ99aiXjK880bow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwSiNbS0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TbNEKv2s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478B9606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwSiNbS0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TbNEKv2s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
	b=UwSiNbS0bebDoet7Rw8BFjMAzPLPfvBgpZK101Ij0bHzJRHiXe//pu3DFViar6OeRJg3F6
	8bTKdbZkt6wQTTCedGz/u7brPVzxUM9V4n1LVhzxqNf3lsxnXzyQ9/cdRqIu7WxULnVrRJ
	HugNu8tHjbQCcB1vs3FsoNPrJN3HRfA=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-599-WGyaBg2IM6u5BBj4DqF-6w-1; Fri, 18 Dec 2026 09:12:03 +0000
X-MC-Unique: WGyaBg2IM6u5BBj4DqF-6w-1
X-Mimecast-MFC-AGG-ID: WGyaBg2IM6u5BBj4DqF-6w_1797585122
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2071813b3a.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585122; x=1798189922; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
        b=TbNEKv2s+mq9/MOVBYFu4TJUXMZg9BxOmBe39iyuc4Ka8IYnPRlOiro3UM66lUxSE/
         wv9+bJh1y9LeV2mD75DfLRj5mnT/k6EN7QHIt2WyKOBi9airVcrJwQ3NQeUTy09NnCMl
         S9J3OsLTuAYG7rc++B3XqFCG0EHlnETKNRVp+Nzi9O6FV4ZUULZVWjLbCr+uwdodXCZR
         qSlWNUZykiZR/1dn+C0oEghn1JMti8GoizXhErR8uxtvC5kZXdNmRP5WCxUiMxaamqYF
         Fl0v6jgRvxCi8GcIuJhU8cNB35NGvfzJOSOHUM7PW25xrhAnULUakqJAn5NOMUWMeEOP
         4IUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585122; x=1798189922;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
        b=QYMsqsveXNemnbQO5JPflaFaCYVDAvv+tnUnA+DyukHwrUKAsl2DBOutCliWrVbtvN
         3D46CF4+bLG4ivp+rS2W1IN4/hPYmD84EbsNgK8kj9F/PVx2KfrFQwnZXeRQulhOHfrK
         PjPz0CIZwe2S5l/UD7BxXVTnnHWAD6D1G8VSk8lBb8mhEsZj93ODEIFlbA7MOPXQ9mQp
         BK0ypAMzOUnbJoZof9fXrOLJTrSK0TMaVmLjD6nmEAYLXV3SkKek1uIT3iFD89wfFFKr
         U+ygZk0SgC8B0JSkwWZrzH39G6oLDeJSWHyz0armA8CZNQtKuobsU94aZ08wdFiEpl3O
         QBxA==
X-Forwarded-Encrypted: i=1; AL+hErGWMf8oBRUxrNlAXMPOup3V5vC4Og2Tlacrn/oVF9GRlWGHhGyLFUxm4d3J46AjKfmvuZgvAzb2txU=@vger.kernel.org
X-Gm-Message-State: AB4q+uElNNdsj2yM2WuWJIX51ZKMNET5gzTKLQOnx36CoDPklXkQ6oMH
	3vLwMZVbEq4OdXMumX9a9Im4rek/4oT11jgn52Ogpk/Se6fkUkmMpN4zKBROkiSFymxAJjX/kKD
	kD4MMJlJs464gI37SCMMYPY5jWmzZxfon7SPKvzxGxwwkT1DZgcvvFoOe852aqQ==
X-Gm-Gg: AZFdTZfDdgPRZG35vrvce8gDMuMpM3PjZpV4rKzrC6WtIk23AQIx2jVmSRESzevm5Ob
	kCokUWIQtXxOX5gCP+d3Tlmu+Zje02gYbmMgOsYJ5PHeuxg/eNAYlWNnxhcsfih6zKsWKlrVlxJ
	fGBYCmkvggXuJb+znGr7kF6MdZdgF5ixLGQdVRQvJgXg6s2LYUjkEST+IE3F8QsEz96gxEJULL1
	8jQdGLRn+2+wR48WRYNtESa4tJ5pnfCekhyykNqqqNE5wmzowuTfBlJbluBHd+TOSJRYy/TRMJc
	ths1bTSXDO0amAMogytsA49r86/MpUtAW1ikiLeBaloGv+jsT2gF8UPVm+/bDrRWmtBie2PfnFT
	L663uzKMlE2GyXklUCrDR0V/4r4sSTIYQdLsjNZB1dZgBhu9MAX1SFGg09HTsXLyTite7AMrIGG
	m2Uqca8Xc=
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443518b3a.3.1797585122341;
        Fri, 18 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443484b3a.3.1797585121813;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Fri, 18 Dec 2026 14:41:45 +0530
Message-Id: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPTQ7CIBAF4KsY1mIG6I+48h7GBaWDxWgxgI3a9
 O7Suqk1Ll/yvjeZngT0FgPZrXrisbPBujaFbL0iulHtCamtUyYceME4SPqqnIv04lSNniIIifm
 2KkADSeTm0djHNHc4fnK4V2fUcdwYG40N0fnndK9jY+/PdMcoUMVlkWclVIVhe491o+JGuysZt
 zs+0wwWmieNTIExRumayR8t5rpcaJG0kKJEXkL6T33pYRjedyNpjzcBAAA=
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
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

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot: verify the PE signature
over the whole file, decompress the payload in the kernel, and load the
resulting Image through the existing arm64 Image loader. Both formats
Makefile.zboot can emit are supported: gzip (default) and zstd
(CONFIG_KERNEL_ZSTD), including images built before 0b2c29fb68f8 that
used the zstd22 name and a trailing size word.

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64), for gzip, zstd and legacy zstd22 zboot:
  - with signature enforcement (lockdown on): the signed image loads,
    unsigned and tampered images are rejected, and a crash kernel stages
    (kexec_crash_loaded=1); with enforcement off all of them load.
  - a malformed zstd payload is rejected before any allocation, even when
    the PE signature over it is valid.
  - the bare Image path still loads, confirming the loader list ordering
    did not regress it.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Changes in v4:
- Patch 1: add a help section for the hidden CONFIG_KEXEC_ZBOOT option (Mike Rapoport)
- Patch 1: pick up Acked-by from Mike Rapoport
- Patch 3: reject zstd payloads with trailing frames, matching the gzip path (Sashiko)
- Link to v3: https://patch.msgid.link/20261217-zboot-loader-v3-0-3937e270e58a@redhat.com

Changes in v3:
- Patch 1: make CONFIG_KEXEC_ZBOOT a hidden bool that defaults to y, since the prompt did not buy much
- Patch 1: reject an Image whose image_size is smaller than the payload or
  whose image_size + text_offset wraps, per Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-261131@kernel.org/
- Patch 3: accept the legacy zstd22 compression type written by kernels before 0b2c29fb68f8
- Link to v2: https://patch.msgid.link/20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com

Changes in v2:
- Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
- Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
- Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Nick Terrell <terrelln@fb.com>
To: David Sterba <dsterba@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: kexec@lists.infradead.org
Cc: linux-doc@vger.kernel.org

---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   1 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 364 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  15 ++
 6 files changed, 387 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

