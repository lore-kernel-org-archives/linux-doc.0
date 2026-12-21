Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864013;
	b=mffI541Q72KUjyO/CgPGtwcfqHsMLFngqVWBOJd9DMMeH16xt1O1tzCI6USMG3GpEceW
	 hJySHdsH0pQqaFUOB+fN3ipNiyNjRzYroxXDCImX/P20Rc+TWlxRGK1o33dsOzUZjXZGC
	 CwJvZ5dXxEZbm7cmyW4U/9gjkJ0xmgLSSjMMqWH4asEQ7cJZ2+vygzqBEpKpcMSfUt2tB
	 fbwfFnEcfIubfb1MjZRCqyBkgz8mTOMt6cEtjmfWK/T9OGlbZOsSpIHhwp/vgA4yoCoV/
	 5ouGkYsP3JeKZC74HRI+eLwe8Tx28renEMc8kjGSsu/jLnucKwp/XrRzgm/AJ8Py61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864013;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZiWYebqKT1Ua6XnlmSeM1K5JJJAXfi0mRvpJ0DwAS+o=;
	b=t/2fBnhiL+5cT63fE36mV3RssWN9sBYV56bDT0XRa4+hyCt2DcDtHGE5nXYG7TGjSTOt
	 8M5Z8BcLzo1z3TgmF1rzKuK+aK29HNJ0GikXwAHbafSARwIfZruWzJ0QWWDsMMXD8yGCo
	 AapQRCA92leBIc0SdnYSF/VtOji108Xd4spkIRdYXrhB4/+tdPgMOFT3fFxfXVRLI9H7r
	 V3ENekZ4xqFmYd98lMjeuvBIYeC3HUG4I2cIP4w71l+k4NrpiZJsrxgFNSijZJNYwfOF5
	 gcgJXHbtfOuAo9tg9HUJbnnK3rqehRhzWXxiHlcharPMafRytB2w0ZTd8uqkYuW3eXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rrbV0gp3;
	arc=none smtp.remote-ip=91.218.175.133
Received: from mta0.migadu.com (out-133.mta0.migadu.com [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8564606A333
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8564606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rrbV0gp3
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VtcDOosQ9dxJxDUgvEjpx9TFnMrn8xCU7eETk14WefI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797864010; v=1; x=1798468810;
 b=rrbV0gp3pbELhhSGK1TnRCVTuudIyDGsbDCKmiZegAZaEbIt7ppL5IYl+hcxKtQ2uzHllMx/
 y6Tsu7cuU2pr1N+8cS1PyqJACXs5FYERNpL7rVPNPwQplGFvOSQgAjOUkzdyGn1/f0l7Oqg9Q4d
 +VLE6iWM1pQsv+6ViYv83hAw=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c76fb4fee0a9709;
	Mon, 21 Dec 2026 14:40:07 +0000
X-Mizu-Trace-ID: 3c76fb4fee0a9709
X-Migadu-Flow: FLOW_OUT
Message-ID: <82607541-8901-41ec-8d34-f5d0f5e99d80@linux.dev>
Date: Mon, 21 Dec 2026 22:39:54 +0800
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
Subject: Re: [PATCH v4 1/5] arm64: cputype: Add FUJITSU MONAKA definition
To: Tomohiro Misono <misono.tomohiro@fujitsu.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Marc Zyngier <maz@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, Vladimir Murzin <vladimir.murzin@arm.com>,
 Kohei Enju <enju.kohei@fujitsu.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-perf-users@vger.kernel.org, kvmarm@lists.linux.dev
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-1-3395c415bbe4@fujitsu.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261127-monaka-fix-for-upstream-v4-1-3395c415bbe4@fujitsu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 1:36 PM, Tomohiro Misono wrote:
> Add cpu part definition for FUJITSU-MONAKA.
> 
> Acked-by: Mark Rutland <mark.rutland@arm.com>
> Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> ---
>  arch/arm64/include/asm/cputype.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
> index 6002d1d5f55f..fff0f460f43f 100644
> --- a/arch/arm64/include/asm/cputype.h
> +++ b/arch/arm64/include/asm/cputype.h
> @@ -139,6 +139,7 @@
>  #define NVIDIA_CPU_PART_RIGEL		0x011
>  
>  #define FUJITSU_CPU_PART_A64FX		0x001
> +#define FUJITSU_CPU_PART_MONAKA		0x003
>  
>  #define HISI_CPU_PART_TSV110		0xD01
>  #define HISI_CPU_PART_HIP09			0xD02
> @@ -237,6 +238,7 @@
>  #define MIDR_NVIDIA_OLYMPUS MIDR_CPU_MODEL(ARM_CPU_IMP_NVIDIA, NVIDIA_CPU_PART_OLYMPUS)
>  #define MIDR_NVIDIA_RIGEL MIDR_CPU_MODEL(ARM_CPU_IMP_NVIDIA, NVIDIA_CPU_PART_RIGEL)
>  #define MIDR_FUJITSU_A64FX MIDR_CPU_MODEL(ARM_CPU_IMP_FUJITSU, FUJITSU_CPU_PART_A64FX)
> +#define MIDR_FUJITSU_MONAKA MIDR_CPU_MODEL(ARM_CPU_IMP_FUJITSU, FUJITSU_CPU_PART_MONAKA)
>  #define MIDR_HISI_TSV110 MIDR_CPU_MODEL(ARM_CPU_IMP_HISI, HISI_CPU_PART_TSV110)
>  #define MIDR_HISI_HIP09 MIDR_CPU_MODEL(ARM_CPU_IMP_HISI, HISI_CPU_PART_HIP09)
>  #define MIDR_HISI_HIP12 MIDR_CPU_MODEL(ARM_CPU_IMP_HISI, HISI_CPU_PART_HIP12)

Acked-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui
