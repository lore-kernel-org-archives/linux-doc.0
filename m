Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282324;
	b=f8nUTOegnaOnwySyRVXaSJlMpXquf4HRy18EoNysXqQaDNiWu4mvN+CzQwwkxRlG2yOj
	 6HizM5VYxEv8cNmyqLG6JX5KnHh/VEAM18MmnHiSGraLyHBG/aFZzC7am/iJauw3PFwWx
	 +qU1hQsn5weTDoBHk0rc2cAgckZUJXgS07TrV7xoLxLcn86rh0lRvc28rnxuJMQwBY9tO
	 2++eZPjFOACGRS0qMUGw+pocmHLvHQKNAon02XVljiE97H97jLl0PEw8gV86NbcrhKJfX
	 a9TmWeGyANDEVJLM7gkZxQoULKfZQ8/6t2tEG1oGOpnIE4Bj0M3dXYYd+L1QOKvAkLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
	b=wNzVOU/Ure97raYdndfHNA4lafBuvr9SgqAdOsLhpp5LqDFn87C6u9MzeuxPTqLEJpOZ
	 Aw6nCviNQXqPLP9DMKmup1Qr7gWbazT8Jq0QVfmyRk/A5jzOSUPIB4t8pX/eqd++UifVO
	 Bfx8s+yGyOr9Mf33eOr7Ozi8jbm+7Zy2EpAqr2lK6/D849RRzdikVVYoJnxjge1MmAYd7
	 FNJ064uOvmKcxJEnqtJGG26eu9cjRaJ1z77HTB7uAFmXlWadbcRx8SIUM6xFdEIvZ3xum
	 asx/zsPU5SUButPHcA35Yf9fsjwOUE8pUUqAu1jwMuqveE8DxUDe8fD+MNOA+/UNy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CtEGNV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="RCPsFW/1";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1EB606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 10:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CtEGNV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RCPsFW/1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
	b=F6CtEGNVHQa+7rb73JyT2pnERz8dtftZLRCPsTdWmIQOkTdvbPPM8C+8a9kD9aWh8bSGb0
	StiuhBdUQJvEOSSU0q18J/Gcezg9JMn8wJYEmCyCwwBWj3zC61pW0DFp1WTvD7qhfhQ1II
	6qgWaTKIw5mMcB+1Ltg7EiTWaiUEEN4=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-322-quzlRhRPMhiLvIWkOB2wYw-1; Sat, 26 Dec 2026 10:52:00 +0000
X-MC-Unique: quzlRhRPMhiLvIWkOB2wYw-1
X-Mimecast-MFC-AGG-ID: quzlRhRPMhiLvIWkOB2wYw_1798282319
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f716ab12f6so53209705ad.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 02:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798282319; x=1798887119; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
        b=RCPsFW/1XcbuFn0mtmRS2skFP1rQjDSKkVpp960b5eZsawDrgZ1dEluArkYtqZrDJB
         2+zaYIYgGvL+6D7l0HY4to2GjG3NO06MwjuIzumoNst3A7iLNsH/EEYPidWauOvaBUde
         EFyBT+wKRL6wo4Mf2tlYa0Lb9odcuUTPEmYWPmf7gm9O4PqnzlpzVwbZy8ebUHDSHKnC
         gE95Cpjq2mqwBYgBCAsVgN+X+IhNlg+GyPm9VNXf9Qu9RT7NqB95NbCefH6WUyQ2gI/Z
         wsbb/LccNSawA9w5XolQsGeMUesOMqVp5FcHWtDNREiwQ+p0LEx1A5McLUYgYZBQ1Wvq
         stGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282319; x=1798887119;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
        b=Ws6sFgeDminueMR2onl3s8eP6/hGm1+Rea589WwL+Rch9ga7OJXUvl22t5CImmoBvN
         M4JjLo82G4g5eff1ltZq0LM+zZMjmA3EtSdZMmBMjQYo/kqDcxcSCorBJsqPou5RdZLa
         SDqNvWSrw2nbusPP2Nb2i2UC31H+p5XxzG7lEb9bTY0fr/BDuFacAj8PZuLd3IpJl5iX
         DGV547c7R1DBDh3yIk58ATJ/Sy/9rCLjtdOfzobILnsXB/gjPJ+eRZzaqRj6Tq2D3hcm
         J7jfQXBG2kzrv956DfFtLvZTx6keipFda4MbUF9B6DvquAhYuY7SzMz060kcNbrVp1RL
         0Izg==
X-Forwarded-Encrypted: i=1; AL+hErHXNd1TD6+TgRHYGNeQQNKsL7KVpLlSI+ckpnpN6ZFbFWPHYxQd9guQYyVyqPNGJupW0n4AxYTPhPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdC4CeVC3FRi2kOfhDoRBPGNv42P0zZnd+erst51yyb/FQsD3B
	fA7gWC5HM4cHGXmNjkz4O0P21MCNMWG/Zf05kmVzYpJdWe5Tz4aU0Aouvkyt3+JncWAuNKQX95q
	CFdwX8lt8lUTlRCl0qKPYcjDWvZoMUazcR0w+UhkDcRFinduCkztWPZ5t0kJgn36MfcUqlA==
X-Gm-Gg: AZFdTZe8Oa5lCj1djEwb99UwmGuyaAl0rpmmrRsrFhq46i9yLZdr7bLHHo6tu6K//9C
	+RlBXmMuSrKJ6NbyjiZOtW7fJNG0B28eWn5/ndw1KVG/AIoOPfHlVGbYxAPTnWJ6lILZ687NmTq
	09dhFUtne7+LEsBXY4R7d6Uw/L8GzD72yksmMP3xRoUAlRZ2zEM8Qe1IB8UBmk3/bdObOLe7fH+
	e8PiQQ+k/8HQm0ubcJ7j1uvbIF/zoPFlJewsnDvdjkMmwJn/gO8lemR6uTWtNbq7gYsCAxn9gi7
	5zSrMFp5t86yUV51dCosmS+PuyGMcuThzWUbBrRNQu+Jkrs7isBj4ixUxWZxdsvm4hB37o643aR
	pHHSdSOafdxugSBg4i/0Ko0x/vQ4Tz6uC8DOQO/Z8LzU2mybE+Jjep0WSoZgNzDoBEU0IY0EeWP
	IYbftGLiCt
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135513125ad.35.1798282319344;
        Sat, 26 Dec 2026 02:51:59 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135512955ad.35.1798282318905;
        Sat, 26 Dec 2026 02:51:58 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:51:57 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v5 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Sat, 26 Dec 2026 16:21:38 +0530
Message-Id: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPyw6CMBAF0F8xXVszffCoK//DuChlKjVqTYvER
 /h3C24Q4vImc+7NvEnE4DCS7epNAnYuOn9NIVuviGn09YjU1SkTDjxnHBR9Vd639Ox1jYEiCIV
 ZWeVggCRyC2jdY6zbH7453qsTmnboGC4aF1sfnuNex4a7P9Udo0A1V3kmC6hyy3YB60a3G+MvZ
 Oju+EQzmGmeNDIN1lptaqYWWkx1MdMiaaFEgbyA9J9eaDnV5UzLpCUYKVhaLjPzo/u+/wDYuUW
 ldQEAAA==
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
Changes in v5:
- Rebase to linux-next next-20261221 (742bc5bf1c12); no functional change
- Pick up Acked-by from Mike Rapoport and Reviewed-by/Tested-by from Chris Down
- Link to v4: https://patch.msgid.link/20261218-zboot-loader-v4-0-40c431cd185c@redhat.com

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
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

