Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013989;
	b=swUVzoEMunmrw0KszBt/jKpm9tjfeOwDl1X+ZBpK1SlBQVuB87NxJYcS/lsyBHRasukF
	 qsWprYmZmOxy9j64g7ej+6bcdmqT7VsLk6/zHvhoCqahmY+nIg9qLAKOZBSwzQK22XoSt
	 xw4GrCUXAoAetrIkE8XoJGo0TVuWechoMBw1yiC3Te5WQ7S6LKUW5B/5DR96FwCI64iuF
	 wVkboj9GEjVyiqZ7C+Ia3xwDykt8dLS4wzAVRbv89bpZTqlZLGHLrflyecESRwk1I/dTh
	 NFca9e0UOUfsSmO1CePLkQX95ZfRydLUrt77cfOnC2v3REApst3QIqDnXjdvH7fbGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
	b=MpMVxFfalwuxAEdpOvrQZ+ji0IaO6AM8QqQVwm0B25HIbEui50wK/EFeWjqZlZlHlxxv
	 7xgivBu7FlM18Fdp7TCgYBNHX1XJ5+Uke+V9l647bx01lUwu4lc3rDBFoIlUK4hDTBtxd
	 I6vydQVuhOkWlyQDWhmephTw5aM4IAE91ShNW+JGzL/OACpjCycnW2z9apL67GpyRmfac
	 tNc3G64B7PA9cLVY0UHkoJ01dqCgiDVb65aGTFvtp8g0KYgUfeTsYOS7OOzQjO9erR6ik
	 e7y1D35mRHt18vzy9rG55gkC2nIoQtuxXoyV/uIl8evUNZI5GW+0mCiZsUAAuZ3zp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=clvWHOz3;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9F606A325
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=clvWHOz3
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f07a960666so11513325ad.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013989; x=1797618789; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=clvWHOz3MqsyHyLdUiqRisnpIBJ6wyT0iQYLQo/UZppl6tonDbwsEt95Zoyrv0MAQX
         BxoTBjN7RjZJ3X1iwq6GkKuWmXB+3IhwqC9yqCBpKlxE6pOMyx4rmQhupfPQksNQirHA
         0I0BIJ8KMya/23p1Fg4dcTLRd37CiBPJfVsG5/UCFbjvf1ESo6h2FQtuOwXqZ0nPBc85
         MjJ6wnygAeayn0PL7pBmBh6eGmcx7lroga9EHGS8tq+XLOJjU7HOcHs7sm+V8EpwPzPk
         4l9V6KxTMnMnDUFzK0r5d9i4NBtDWim6FhALD2VZyKPyr7WtcD6MNLIz8kzpLwUOzxib
         H8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013989; x=1797618789;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=fWEQ+jJzYNxUXyZCSxpVNBAsRWVmVMCDmapKLhiw+uaDRxuC/9Ok/peDmv+RlqibGz
         x7KkD2Y6UjiABA32DM1l7avYkIdldXN2DI7yKClUxaTW9s06LrQ5uEpCmKIiDU6GG5iz
         jOnoarRDtzyOQvpDt55YnI2DFOzwp1e0BCUvn+dg7f8/cRDH36uK1UQCSK0Ef+XQavoU
         /i4IQaCZXnbvdJbF3O9lPvvxxxtcxptxMLgUtVmJmvHT88bt4LHErQEx79iBKSYngsNL
         CDefTWdu6i15x3mhNlgEyUvj6RpDI2oFTTh8KIcdexaoPnghas9Px2qDUBK/J65Nb9WQ
         1gKQ==
X-Forwarded-Encrypted: i=1; AL+hErGYaFVabmjI9ZLRM6yzNM/X4YVg3E8AZCPP2+k5fIYx4YlYgQUzMlxgM+HcHHCNyHXzzwmBmLY/078=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ixBClCF7gUHuo0Ro4QWp0w2THTE/qVj2MRUAl5Ovb347NtvY
	8S5S4YsrMhaathPEVWYrEwGCQqCvfJlxLamE3ha07rGRaJi20b+3WEOd1jS9rSnBtA==
X-Gm-Gg: AZFdTZf5TKRjhonbhDhbdBlxNLH28L1KAjypo9LSx0TDoE4wdakFJSRoAxp9aew+K1R
	LlsBbEok+cU4qtf3nMa9MLAip1qG9ANyIaQEzXYqylr55/at+XzKGAzHnkbDnuCk5tjfM8Pthrq
	2lNx9wQmg87TZol0lLrThn1PWHFpd0o9iD95QnpetMIEE6tQt5eJM1HtX4alpTn9TmziPURwlEk
	gWMduvzrXHVG+0NPN9rL65wqmOFD3vwKqVB1C2RZFPI+3est7sJkGh+iGAcsPBH7wA96QySu6Jj
	XXY8UEC110YmxdUjLWfC8VqHoySNk2ZdZBNL32F80TDoMZ+8bp2tnua6yv0vVe/zZJ9U/MWWwqA
	SppabN4brvEMw4vXdnQeMkSfxLUjzqMMujeP7VWX7Q6IZdPkeb5EJ3RKG5Vf10tKHcI5dOycC9F
	zyS3588+lllbag3hwvLojpW/pHXObhx7Ly+47fSQ06cJwd74qsYf4vtOKUh539YhZIkXmbrPSn9
	FJ/lZwSUfZl5ium+QPjq/ZP7hKnN68mxhTdaqQT7+J4sD9coDB1JUt4CWMCnbZfjqAw3aQ1+uWd
	yYs3gmJu+o4D/xIQHsWS5t8HpgS1XgLi8W5ZPPrhjsOjyzsbCHPEoeGxSDmaqIW2frLbmnUe+rn
	giZTnc5IILw==
X-Received: by 2002:a17:903:1acd:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f47b9ff02emr38795255ad.40.1797013988309;
        Fri, 11 Dec 2026 10:33:08 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d991693sm23623015ad.38.2026.12.11.10.33.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:33:07 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:33:06 -0800
Message-Id: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>
Cc: "Josh Hilke" <jrhilke@google.com>, "David Matlack"
 <dmatlack@google.com>, "Keith Busch" <kbusch@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Sagi Grimberg" <sagi@grimberg.me>,
 <linux-nvme@lists.infradead.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de>
In-Reply-To: <20261211161142.GA26447@lst.de>

On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
>> This is a device specific selftest driver, not a general purpose
>> userspace NVMe driver.  We're implementing low-level tests around
>> DMA memory copies and interrupt generation.  NVMe is an interesting
>> device for this as it has the potential to support p2p DMA and
>> migration.  It's also ubiquitous.
>
> As have others using spdk.  I'm not going to force you to use
> any particular infrastructure, but please do not add a user level
> nvme driver to the kernel tree.

I'd prefer not to depend on SPDK for two reasons:

1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
   isn't generally available in distros, CI environments, or
   cross-compilation sysroots. kselftests need to be self-contained in
   the kernel tree so developers and CI can build and run them without
   external dependencies, across multiple architectures.

2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
   which is the exact layer VFIO selftests are testing. Our tests open
   and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
   specific backing memory types, intentional DMA to unmapped IOVAs,
   P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
   resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
   IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
   specific MSI-X vector.

For context, tools/testing/selftests/vfio/lib/drivers/ already has
similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
NICs, and NV GPUs. None of them are general-purpose drivers; they just
implement the bare minimum needed to kick off DMA and fire an MSI from a
real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
sit behind a common abstraction (struct vfio_pci_driver_ops) so the
tests themselves stay device-agnostic and can run on whatever supported
PCI device a developer or CI machine happens to have.

I asked Josh to Cc linux-nvme on v2 because this patch symlinks
include/linux/nvme.h and we wanted to make sure the NVMe maintainers
were aware of that dependency. If you have any concern that symlinking
include/linux/nvme.h creates a maintenance burden for NVMe, we can
easily drop the symlink and keep the small set of NVMe spec definitions
self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
nv_falcon does), so there is no maintenance impact for NVMe.

If your objection is something else, could you elaborate on what harm
you see in having this under tools/testing/selftests/vfio/?
