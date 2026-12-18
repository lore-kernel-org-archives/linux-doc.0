Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618479;
	b=I0zFWabYifIymdCkwUH4sIs5jUopOcKYjiNu/TBy+pr0wHSoO7vljAw7YakYufGvv6xw
	 wXppRC+JBY9qEOQcBo2difak2D1MdjRTTRQsVrikV6IML8mn0okBHJcgTiagNRfGcF7wp
	 0lsX91aIF0JMmEvwCPr1SDJVLNiRSx44tTt5fPzhkwGZOhfTvFbRNkky8UTNRyTpNplvu
	 N6BeZCE7k0YIHaiD+VAqSzEj1j1w84yYNltK3Qczj/Ku916XZpsc4jxLhCLAXplAPOopR
	 dAQZwIcTCkb8mZl8TvUJ+InFd9cM8E6eEGZFquSKGca/Wu9AZX6+1ygUZwWkxvr46gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WU9PBJUKG2PWEwzJ6zo7G5wGz1I0Ieu8qAwh2DseckU=;
	b=wu9MysI6qnWyp24yZn/quIOPlYLg+eKmHi6N+Ek4ALu4PrECTAOEacpCdPcO0Q7q91GS
	 KlxQNrXfHiKS2AnfxjNi0yBvA747bKpqpQNCcrdouR7ZQp0oBN2gOIVTgh+vxjIkAE/qa
	 dmO1hGtht6o1GCbjbpCtaQZc9jQVTroPnG+dGT4/8E3ntI6XLJW0SfzEzP1ENJZQtcsTA
	 PMDEV+jvD5QO0N+EqUUuS9Zm2KQs3ZwmxoVqgPk4IWtnvvjl5k/CfsbMGllduaLZR+0Os
	 6LCFc+hHeBOrOr22mEPqVLRKBCfCKRrNo0Zl3Xr4cRAFHFyAcRkZdeige+/KB27Dqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lxwZerTK;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87859606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87859606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lxwZerTK
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so34899655ad.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618479; x=1798223279; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WU9PBJUKG2PWEwzJ6zo7G5wGz1I0Ieu8qAwh2DseckU=;
        b=lxwZerTKZrxzefXgBq44GaoBMhcdsJcYHoKkcjY4SFL/amEKRFHFmNuqZAYSU+7/Ua
         Y7oXlKYpWc8JwKY5xU2CNgNFYvzkJR1i9neWttsXlClE51n+8FNj4UfjrvroHnvV6UHJ
         DdP/10VLAWGjoiHx+dyBSmCZl7DO+1G/r+iMjOkWnpuoT5a13zcCAUm0uBdoACuLm6Tj
         qzFRtxAhl9wIOnDsplQ4sKawbE9vf8xjvah69N6HXf8wHIBMZTOGa4CivdepyUxsDasg
         znLq20R55MusL1GDQ/ooiakBUzeM8VqCvzq4uGgfEtWnzXR+XJf7SGUQRAFz/y8l6cbq
         oIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618479; x=1798223279;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WU9PBJUKG2PWEwzJ6zo7G5wGz1I0Ieu8qAwh2DseckU=;
        b=0p7UsRRJVoirNXZ1AXCzi7eq6oKCJ2otNMsHToCphYOoHcjECFUTr4yhIus7vnRs2E
         8kDna5LM4lEYEkQLIHnvgt3M0H5ASRPS6r52vNeuAn6IiijyyJV/SADP0iny0knPoi7u
         f1nR2zCEiPEhfDoG+rXMFjNk31+NiwtIW10ZVcRICxumRekXDqAJdq0sbVcbRxED9IEU
         eNGCiOuZI61lGjHm1GqR+h1ItNx/Pclnek2g7ebMGCctkJTFO5WF3Vf9X/s8GkwoMY+E
         R1aLxXfh/mSl++VU/qzsU4jXox2f0F17kUr5ztJ+tU+AW+w7VbzWhNq47u6XajoO5p0n
         bEGg==
X-Forwarded-Encrypted: i=1; AL+hErHYargIyEHRj+/WR2CHLmyv45Dcg92V3WMOIbtx8sjh9vrEKccSLJ//kQJfg8kQPyGi30LcGCBjHoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ/TePVsh5ZocJSoiru1huW/SFZEvsfqYCHa++YWy5QqkH6JPg
	0t7b8kBWL1uau3xsghpsnit07L/c3Wzia1F2653ZAEcwhjmnMKwpjVXXdUDVpkL4Jo+1N6kbisC
	phSM3y6A4+PmvVivZZq1eopYailU/ELNbZQ==
X-Received: from plbll11.prod.google.com ([2002:a17:903:90b:b0:2f1:7172:ee5c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f543:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f548fe97c5mr59710065ad.41.1797618478750;
 Fri, 18 Dec 2026 10:27:58 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:51 +0000
In-Reply-To: <dc509bc1924dbefaf9f791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <dc509bc1924dbefaf9f791c4ee0ae6b5ab78ee54.1797492790.git.josh@joshtriplett.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182751.2253747-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] pci: Prefer MMCONFIG for all config space accesses on
 x86-64, if available
From: Priyank Rathod <rathodpriyank@google.com>
To: Josh Triplett <josh@joshtriplett.org>
Cc: Borislav Petkov <bp@alien8.de>, Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
	x86@kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Josh,

On the v4 note about Sashiko's findings: the negative `reg` issue on
domain 0 actually is new with this patch.

Before this change, any `reg < 0` on domain 0 satisfied `reg < 256` and
went to raw_pci_ops (pci_conf1_read()/write()), where PCI_CONF1_ADDRESS()
masks `reg` into 0xCF8/0xCFC port I/O rather than indexing memory. Now
domain 0 goes through pci_mmcfg_read()/write() first, where the signed
`reg > 4095` check lets negative `reg` through and indexes `addr + reg`
below `cfg->virt` (and xen-pciback's valid_request() only checks size
and alignment, not `offset < 0`). Checking `(unsigned int)reg > 4095` in
pci_mmcfg_{read,write}() (or `reg < 0` in raw_pci_{read,write}()) would
close that.

Two smaller points while looking at this:

- Under CONFIG_PCI_LOCKLESS_CONFIG, loading raw_pci_ext_ops multiple
  times without READ_ONCE() in raw_pci_{read,write}() can race with
  setup_mcfg_map() during ACPI host-bridge hotplug; caching it into a
  local via READ_ONCE() avoids the KCSAN splat and reload.
- `dmi_get_bios_year() < 2015` will also evaluate true when
  dmi_get_bios_year() returns a negative errno (-ENODATA, -ERANGE, or
  -ENXIO on !CONFIG_DMI / SMBIOS-less VMs), silently disabling
  prefer_mmconf there unless that's intentional.

Thanks,
Priyank
