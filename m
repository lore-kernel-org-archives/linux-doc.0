Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681574;
	b=eEGUs+KIZREoCAuxQWg6mvJeV+ztzTDkizHy4dyK9ZbBDsEXjdYWrKIVCCGVomHZzhpy
	 2kY9yTx9KgSdLcN9EgMFzZzdG/xSloODHEDYz4WtdxZTkEJskVFaQ8zcRRteju2/znAwh
	 KKdYdJeNBRdSFVhSk9vINR2EhF+NUewhyhOdy6BxPTJhTJR+NyNPIeKo5FiTQtZ6j81pr
	 1G7iklSzTxwKe00FrAL43GkRjeyyPtHos6oy9bWQTsBbwI1w92/u+cUgv5ccgRIXFfjQP
	 1Tp7HzapMU4eEelfFOvoNza6QoR3x50sS0MgLn1zNEeQloFo+pe5rgwKqwzSiqtmgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
	b=bzyb9sqle0nR2jRCD/dfEZg1XJqTMP2PXuuqzvyEjdtVTbvoGTuEyKrjobAwbHNRv67J
	 2rJvkJ3DtpV1Fwnzn2IUKxIR5NdglV4/y1F8FKnIMdt6ujx+5/ED/OPGhWQ8lFwgXZJ+h
	 25DJ0ITMlU/LhLit8USiyfRG60XVBcivQcjFolxf+aUUwljLamOEMhJP+GSScBDkybr1a
	 DNCpamwxm1rbV4yrvXk25vbanDGKGsuxtVC396vz8KkaQgJkoX13HTrnpo/DAP1+P6L99
	 eqzkIe3PG0g6lWRxx+a4g9RFZhUmwH3om1M3B36WeNWh5TZGm5+7PqN60kYwCNZPk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C34606A33C
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C34606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so1924975ad.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681573; x=1797286373; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=D+xI96qR6QrwSDqT4D4tAnLxoRIxqUkRAP73wIHj5qoeO35wd8xohXse1gjTMLT6eW
         zF3G2UnFYZK1uttMkeThmKanFYXLXzW8uBWZ9fBuOWpMZmoJheGfPZa+BWqGKWYMDX01
         U3cLTF6aZZnoFX0FrFPzPWaNdZ2fktTq55E1DH/UlwNzlCzhfnz2OvsPAyORczWEBJh0
         ltWoK5HjtSJzC5SkI7CZbXiMPcJOcDZhpuULkkNplmOFUIxaTUmSKE61ECtI1Q6zAikj
         4dChIoapd4Ei52yHJqc7kCCiU2VvgaV2vmb/gRCQ4x2CO7Lh+GO97l1ZuYwmYE6Kzswv
         U0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681573; x=1797286373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=KIFXLrgITntYN0ExOHr/g14ErSGGhc1gOl/8fRpO18t/DCWtOQlskLaZ1iHHjQsyIy
         HmzTRZ7Ms6bcFfUgLziFtmMgs/UdffOZo4UNjebcmYWOnhKIsVZUP04Au5uS5Vg3jgPj
         SUxAZJZ+hZSaJEi5Tvv6wK+61dumInWxDWmqlLfcm4KynXwxIDFcfYCcxv9FFch8gExo
         vDfk851GPcZss3XtJfHAZpqCtuYuF7QyJ+ThZmJdkew2awO5hr01RgtNmQeQAzaVq/I9
         6EdZOpK15t6OmVaYXJ5x53pBCQIF/JC4XOTKv4D2IVcE4QYlmybIGUAe6qv92Q33mcWA
         OslQ==
X-Forwarded-Encrypted: i=1; AL+hErHTUHpMPMTZPrntrsDniV42etSsKLz5LvbyiW6daxo1ZOewoCHKIx5a1tzupvhERGbl+lGRkIY8w6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+2o3zAOfiNXowwO4UFQ4ZKlxLO10toaRDhHCvnZE8VqWU4pIZ
	/fLS6kOrIb3+Gu1pdqkRxU0JXtTIovGzEYtphOkyK9Sc9MgXWFVz+ZjeT72lqB6n8m5zbD1DmwR
	aGhwrHA==
X-Received: from plbll6.prod.google.com ([2002:a17:903:906:b0:2f3:bd0a:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3901:b0:3b0:9409:6969
 with SMTP id 98e67ed59e1d1-3b84bd4c8a6mr468375a91.19.1796681572529; Mon, 07
 Dec 2026 14:12:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:01 -0800
In-Reply-To: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668116742.58383.3478586518842826851.b4-ty@b4>
Subject: Re: [PATCH v3 0/3] KVM: Bound KVM_PRE_FAULT_MEMORY by the vCPU's
 dirty ring
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Isaku Yamahata <isaku.yamahata@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	Wei-Lin Chang <weilin.chang@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atish.patra@linux.dev>, kvm-riscv@lists.infradead.org, 
	Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 11:34:32 +0000, Fuad Tabba wrote:
> Changes since v2 [1]:
>   - Added patch 2, which warns in api.rst against calling ioctls other
>     than KVM_RUN while an exit is pending. (Sean)
>   - Mentioned riscv as well as arm64 in patch 1's exit_reason
>     paragraph. (Lorenzo)
>   - Collected Lorenzo's Acked-by on patch 3. (thanks!)
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/3] KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      https://github.com/kvm-x86/linux/commit/7c3f1b0b771c
[2/3] KVM: Warn userspace against ioctls while an exit is pending
      https://github.com/kvm-x86/linux/commit/fc065602da61
[3/3] KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      https://github.com/kvm-x86/linux/commit/0a4c6ef2d632

--
https://github.com/kvm-x86/linux/tree/next
