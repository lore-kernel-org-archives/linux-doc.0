Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512144;
	b=n30q4wGX79V+zIf1BNGw+1o1NXO8TpH20lpApo8hxZZlfzgB5+kd7gH2cbGnQb/w3+mE
	 OqxGmoHmwElIt68VZryWmgNf3WBum5BxfQqCTQF817vnc26mKlgK7jdd9VV0l4bC2caqa
	 pgjUuQA7m68DWj2S8bCdG66CM3d/MAISDXZFMH+1QvlyRz7S8MDMtBoH8UjU7JRjc3u+i
	 UKJvrnLHkXE4PwsFRf8r04JKQPFERVu7tJZmZ0NEkSJErDbzcf4omBOkIcJwtv3lyEgo0
	 Ddo6kmHFK4WtPtk48ft3GTPAi1q16dxA3orEYe93rbmJFTDcChvKoSA7maBgkiGKlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512144;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=D+j4PA1/itx+LXP36gVNmkYxx7dU/zoFA9b7gDzp6UjKNjN0NNgvFJWPm5lA4p2oHIhe
	 gmy5NOc/n1ChFmDQbe3mtdoiHA4NRtg1bMAZQPleU2T6l9p7dW3S3nhehOIQCqHiE72la
	 ZL7GvsONQWYEtiUxT4bKVl7lVAuiFARycHcACT4A/Bv9BjyD6ZlxsBt3W5c3FVSmruKMU
	 NtW+zUXzYtR70w3V49mDx1NwGskHbWwaR0EmPIbxYusrUleDtpJX+R06Hqx6fYkjSE9HG
	 FH0c4gfi/Q/fUTAW3l2mjQGI1bgFpijwNnhD9E3m7f8rxXtp0JYy8uCUTQvPvKOYOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yn1eIaJx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ROUQ+vyD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2982606A333
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 12:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2982606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yn1eIaJx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ROUQ+vyD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512142;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=Yn1eIaJxyemYaUyKc6UHY3uoMtZCepJ/j30a9mLQENfxF3z6gDpdMUNS0z51IgQWBeGW7M
	QUpmBTbui2EAknHSJKvY/MdxfpZmq2oE3Cdeej4w0Y85zfDjJQUZA5ixObaUFzDQh9vrED
	ZZquj6SXi4bskzdd55mZAwgvuvgtKqw=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-72LSQnDSNu-8XZ5ohaXRnQ-1; Thu, 17 Dec 2026 12:55:39 +0000
X-MC-Unique: 72LSQnDSNu-8XZ5ohaXRnQ-1
X-Mimecast-MFC-AGG-ID: 72LSQnDSNu-8XZ5ohaXRnQ_1797512138
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1013027b3a.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512138; x=1798116938; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=ROUQ+vyDiEJd4/Cp0agIInbKkmcmKA0WUOGnSA5sHb6rpFq+aGE35BvnsBUc6n9dc0
         1Wga7ZqbFP5V7HTsa37i0ANSs2waYYp0UJSGfgdWnpjtzbiznVkx6cgUuyM+KTXNDRFE
         4MaklXs1ZaQkEFmDDuVUSLd3zENhUFjdSR0A6+AXG98SY7QbDypfNqIsxAC8QUN+GVN0
         +QlDv0U9xDoNmfQeFrN5boerPjOBXge99iNm+DV5zoeOX2aBHlmXEDNRoe658PGeDyQR
         /PmYy++N0DZILH2GEPidYQdr0qn6/ywG8NATf0VFEhazi6xsl/yGP/FWvhfALEajd2vT
         WBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512138; x=1798116938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=VYa0Z5kBVVofGv48yKhPHHkhKUTwvHkOy7bAeZpcAv19mn5BdorEI1YEG6335b6D28
         966+Nef5SDs/d2fwWrLpWJS1+jAVCPzjZzCmHYb1Lnf8v+D6VoZRZu3iYmkYsewbsNKW
         h50OLK+Q4cIpW5XNjaHzPH+wonHbFqdjKIZRAyRsLMY9QGXRw2P/2l223GzlmFh3cF++
         eRj4jBHMEomRMIvMX/8w26pW+JcqkESkMabwyGFdUmA5EPhbGSu0LAPmut/zO++UkjmE
         fF0/9q7vHVMiYA7xOIxhF6W7VrLj+HJkCaP4wk4k+RJRAWZpeOSYjwu9v+sjF29irZ4B
         F7hg==
X-Forwarded-Encrypted: i=1; AL+hErFu0iXUjmWJmcGRJtqCXlZBf9Cy2RPuGubg7+n5VKIEmzWCJfHwExuJfGpeb/Yq73fYwM9xirVCUHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1EYy9M4eMZZuyaLIKp4iW2fs5mq7nQfk7+fR6ykjOBGNoH7C3
	fpsJuOOlZ0xZUSoASYJZ9eAX+cNVbXzLSgZmWWu7EwPxmffZz6UndQO/MZpxzYw/aKkpQ6ukP/x
	etgLw0CzjQldqNJBIEbZzHr4dWyKxgS98U6R6PpAGGr7WlOiU3dWes/flK5LzBw==
X-Gm-Gg: AZFdTZdKu7MKSZulDwsfR5hLOGdfsMbhvJTFGYEX4wPYF/dSq7toX2hvCkU89gfpXwu
	E6asuTFMo8jyIV6YNZSt9tkS3qkPL3c/cx5hvn9eMDE2/dZ5+4e+AHr8mVlegYzRLigJLx620nd
	02GF2h+juk42uT2FrpC9wIAB0Lr1zHmCqsWlBBISYyeLAriz+AXFkAr45XzDlUpf6sOs/nPfRFx
	f2xfcN63jXmnFnS7S4rOcOYe5Rf/PgiVYpzaxqyvitn1pCHQzQw03JzGXs+fx9i3+m6Ji4g4vR3
	9P+QDG3+6LITM5dSmatdqHIPF9G4gMZPxgPUopYzquArxfdlxMGuIZkOH7dabuW8f2vSnamAfk5
	X5VgCJBCgMDUqAYgwVROcH3uBcc3rxhavCx4R0Fl77GW6li42CeEZlhBbUhVFcDZBXlGYQp6o47
	c=
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380790b3a.60.1797512138239;
        Thu, 17 Dec 2026 04:55:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380772b3a.60.1797512137774;
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v3 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 17 Dec 2026 18:25:21 +0530
Message-Id: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw7CIBQFf6VhLeZCbbWu/A/jgsfFYrQYQKI2/
 XehbtTE5SRn5owkoLcYyLYaicdkg3VDhnpREdWL4YjU6syEA28Zh44+pXORnp3Q6ClC3WGzkS0
 oIFm5ejT2Puf2hzeHmzyhiqVRFr0N0fnH/JdY2f1JJ0aBCt61zWoNsjVs51H3Ii6Vu5DSTvzDZ
 vBj82wjE2CMEUqz7suepukFh59ZZPkAAAA=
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
 arch/arm64/kernel/kexec_zboot.c        | 359 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  11 +
 6 files changed, 378 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

