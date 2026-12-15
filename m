Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352601;
	b=WtYEc3xhifvXh9akVo5LUm9uYraQZbqcsxtCKNkYU2ede3GYcvYTMFMngwcTElasDzh2
	 ZJLsOiH/Z7hpR18jY3vLfLPX4NTUCornm4ARoff43GlFoEy7uezBUvpNocc53evmFQ/ZV
	 Wd9OeGN5vkU1nga5uiv2tbyuxKy7TQJZAY/Ay3ogxp9b+vpCp1+9SZb5+jaNLUZTllHHF
	 e1nQDiLWSBCELB77ScnPROhp8yoJk9RG99bPtigNMY3BRAUxrQIMWtsHn9WbgfZ8Wp4dF
	 TC/CeMYoFE5wTCl9MHXiYXcJA4m5ci4UJLaEbrYMR7Ynbaq54ACUa1tU8IrZ0MX13kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352601;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/aOMQIi90vK2/pya1nMdOwu9WIDkiEcZ8npqCIzZjxI=;
	b=t+2x4BzWyIzHgDj3a8xEJD3xSJfEXhBjYW/L09VmG9UOXS2xNEL16JWsBwHunHvxwq2D
	 hUzYBMNF7VKkvK1XzUhl8coVyq2plhLLJ8XSYOUCf/82PuH9OL1CI2xpHYc/pLKZdRtf0
	 yszERwzyZi2bpgM0EvIPB4g1rRJCGETVC9CVOxvEH7p8qAh6r8H/3HEZU7lNxJyujf8f0
	 duZbE/PgoUR9jQzuwV+wQXp0vkTrl4fy2CpuNzwRu8n/j4Ygcr6vsijQr5s28EUSZJWFN
	 POr70YGohUO/lBt2tR4Fb9aly02GTLiG4RC/QTeSdBxKJaqwgTNqT8mQWhKYwF9re9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hr4NDYAB;
	arc=none smtp.remote-ip=91.218.175.250
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8791B606A31F
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 16:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8791B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hr4NDYAB
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fn6atAVR2X3SUd1C8eCfzo8EQn4/uVqzKlkuqaDPO6w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352598; v=1; x=1797957398;
 b=Hr4NDYABo4kovoMwRyGj/RRdZpRYcbDuA10/ORHTbc/g7AgBKk0MxQSEPXAHGI8kNBuqyyuw
 unaoY816y4ey4i7Tgc81pimUlwVJFHisys3YZ1CGCft1BadyiVtNLIKdKlniZfu8Y3ZPejyLNUP
 AJR5F5sn++dn57Od0nTiOQVg=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f4fb409e4f85201;
	Tue, 15 Dec 2026 16:36:38 +0000
X-Mizu-Trace-ID: 0f4fb409e4f85201
X-Migadu-Flow: FLOW_OUT
Message-ID: <35d2ea8f-0b6c-4f37-80bb-2929feec3ee8@linux.dev>
Date: Wed, 16 Dec 2026 00:36:23 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP
 errata
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 nd@arm.com, Radu Rendec <radu@rendec.net>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Nianyao Tang <tangnianyao@huawei.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215124701.3374208-1-justin.he@arm.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261215124701.3374208-1-justin.he@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 8:47 PM, Jia He wrote:
> GICv4.1 defines VMAPP {V=0} as self-synchronising, so the driver does
> not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
> (erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
> GITS_CREADR without waiting for the Distributor to complete the unmap.
> As a result:
> 
> - the virtual pending table can still be read or written for some time
>   after a VMAPP {V=0, Alloc=1};
> 
> - a VMAPP {V=0, Alloc=0} and a VMAPP {V=0, Alloc=1} issued on different
>   ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.
> 
> The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
> Use a VSYNC: on affected parts, keep the vPE as the sync object for
> the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
> The driver waits for the VSYNC before unmapping the vPE from the next
> ITS, which also takes care of the reordering.
> 
> This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
> Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
> architecture allows a VSYNC to a vPE that is not mapped to generate
> an SError. The affected parts do not report an error in this case.
> 
> No fixed revision is currently documented. Match by product ID and
> implementer, leaving the workaround enabled for all revisions of
> these products.
> 
> The additional VSYNC is only issued when unmapping a vPE; it does
> not add overhead to the normal interrupt delivery or vCPU load/put
> paths.
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Jia He <justin.he@arm.com>
> ---
>  Documentation/arch/arm64/silicon-errata.rst |  6 ++++
>  drivers/irqchip/irq-gic-v3-its.c            | 33 +++++++++++++++++++--
>  2 files changed, 37 insertions(+), 2 deletions(-)

Looks good to me, so

Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui
