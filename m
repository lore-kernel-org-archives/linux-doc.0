Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907610;
	b=ksxOs5likJ8E3ySWe3gLggldCaxmetC27hFh93xBVtandies8EtOI34uuaFrEEy4cgCF
	 N+ai/2Ywd4sJbcTQqXQAQpJYCdACVZi7IO5hqnLTFMsP9BVb04C9FlyaAWh67o1oyw/9W
	 IuFKCl9qjdxZXqQpVQLgUgSNNn98LUYykztTDvwMmBoSm9zjU53UgE/W8HJWAcSsFw/zN
	 TYlGrBxqrvxzhTo/zQkFw7wF8a/QXIVr2J4iUXdkmYqe/nPBuESMRdyMowfLnufp8F04P
	 AAXP90ZY0woDPmqG+Y/JZ3cMXVzaKFeab56cDyV4bmovGcQYFw5MrucjCwPrHnA/5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907610;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=4dXcvyuG62wUzNJgBIyc7EhFC9/EDxqzxm+1KW3AmkNi6t4F2rtmljGrSBom+Uqy9CH1
	 NAaIywHaT1Ij7XMN596kPbxAS8DdjmaK/X+srKkhno/oQYWYk74Q/r845TE8Kikt5cy37
	 JWVot6zQasubzWjA34TOHe6QdOplc7xa8KXehwUlyv5UKhcgZsxPSZDG+k7FCgj2XJlyx
	 OO/xzeNMdmYonn3YexsCkkRQdRuw6vRIRwJ69lLh60PEeLVlTP6bjggBHbbnio6nf08CY
	 4PF+HXt2XhcE55afwo/psd5+vhHsKkfRp3eClKGkSFB/3RG+jYnK4dRMdu0i79r26MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSB8xVBq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=a1odmDMP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA06606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 13:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSB8xVBq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=a1odmDMP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=GSB8xVBq1+JDIHXjNHf3r9rdZ0cvtXTowp9KQiEjxZnWDfP37WSY8UOiM+SE93c0FvP3UL
	Log7qX1YAFt9iUoLsx1irWwjZzlaiy8fY/Oz3cYyNvR95c8JRuccLMKXC/uxy5j7OTpRJN
	TvaHy7nkKJUiFvI+6964HjUizH5ocXg=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-602-zIxayaIbNpi_5VgPW_s5OQ-1; Thu, 10 Dec 2026 13:00:06 +0000
X-MC-Unique: zIxayaIbNpi_5VgPW_s5OQ-1
X-Mimecast-MFC-AGG-ID: zIxayaIbNpi_5VgPW_s5OQ_1796907605
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so19549025ad.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907605; x=1797512405; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=a1odmDMPtavyr4RZx2Gm4U4P7O78AY0gO7siO9shF4Ce1eKqz1vISUofkz0fmhjJtI
         v51x8R2pC1/jrZ/gUPrKd9lL5RNhn/NssQ9JwNpU3sCC4aaCutfn7DlYCqOnBoqtW7mq
         vMtGM06Z+5OwX/tYESaOdBh1vkMZSacm6JLIHku/kDuSfBshFEo6uZmVaQlJyFwUgRTl
         6pUPefAJC7B+ZTTsGC2j+OuqDolHx6wzFUIme+JIbo3nnaZ2ow3z2irYTbSdjW0i1I6E
         ST1gzrCi+fcUNMt0Q3jIGhH1Og4Fd1EBo9O82MsMjpzy5LSLRBasvVZ70QBZKCVojvvs
         xvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907605; x=1797512405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=RrHki9GdZXcOe5Wi5atar+RpnjxuKHHPIcZlD1TO6UppeMZBcewtJASBHl9USMzwFR
         gGt23NBNj7tBc4pAZ8wsQznZtFe/s1GFRST5YunIlybHf4kTRTcb+pP9tBmyEvsOk2Po
         nPwLMH3dR0+Ud0IdjAf3F0M0VZ5FcDaNwRtP/a5hr0sS/+yT9rzmA1Vzai6ySSyq6j/U
         ANGJimYr/4V4kC8o2t6F7wbmTLkL+h4v8DG7bfpBSDjAABRskBKjsMgda0Gr8vL0mkvE
         yzIQqMcLMI3YpiyLevhRljFdMc6PGWw6H7Ijs2/3txQzdZyp4INvQKncxOgblTRMd288
         FtGg==
X-Forwarded-Encrypted: i=1; AL+hErG2JOXXOZzZYrcy76s6jOYUI45SVnhZU/RzKLRG7ROZxAHahqp1+5alDYwULkXUptyMtxmD2C36+x4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpN70oe0SM5+9snEN67KBACdWNeg+BQGmSZzCpHu3iGirgCNw5
	gF+9vxBkm340tFueF5Vq1BOAr78wrMF01TX+ELVRXrDOCAf9JMU5SekNPVDI4tj+euE3bjzLI/h
	y4WasLM9VmAYVJ0bTQG10P9E3kSWVfmay+8zKhJ5ghG9/Hekeey0ybnswSJ4QRucodarz9Q==
X-Gm-Gg: AZFdTZdVuUPn9dSFO70sGsGByiB76pd+cIqfqMAC7Pr6PxEdNp4StBTUva2fB9K8eyV
	JqrEPo3eii2tINH10oOcYsEEJyvjIVJIjsvYTQhgH1XoTe8Qa+xEiOCp3vsWcUDKMVsdIiBdjL1
	ZjLRxXH3vWPwjf/q7QQYJmpuQ8qx442Tip0ufnxqkr07GFfvVW1QW/aBEwkbnV9P29vAI/C99Zy
	obExriA35I+zf4yZQALccdy+4fHC5oBtp6vKKoSRa331AVZtlqmJD8zaXXwjBKCsOiw5iYeDGcm
	TZZUPqy2HhklMHkggxqCj9H9olyMVEqrSnsSNWnMBopMalHZnZebhouXidhiky7Fr+9R1/E88+e
	wnGq4CoTjPSbo7uMAECYYMYo2feqQc/CFUrVUJBZ46SpkvjFCuEIgqesRe75boYDKsy92f7A42w
	==
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401755ad.36.1796907604950;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401335ad.36.1796907604435;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:03 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 10 Dec 2026 18:29:43 +0530
Message-Id: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ7CIBAFf6XZs5gFLdqe/A/TA9CtYLQYwEZt+
 u9CPXucZN68GSIFRxHaaoZAk4vOjxnEpgJj1Xgh5vrMIFBILrBhH+19YjevegqMcNdQfdQSDUK
 ePAIN7rXmzt2P41NfyaTSKIZ1MfnwXv8mXrw/6YkzZEo0st4fUMuBnwL1VqWt8XfolmX5Ak2lM
 di7AAAA
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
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
(CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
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
 arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  20 ++
 6 files changed, 379 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

