Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014484;
	b=OQ1i1SO8L+g/2S59fOQgGsXdcAejVmEyoi9lEzI6Qyo8b9RY7BFe3deEl1vTIn0ALVFE
	 xphSHvNdcTyVT1ukIf7I6f48DOf3kfugnFHWyHeN0yT7zGWs0ic/Hov2D7hBZYlkI0v9O
	 dbHwnO5cj6HM+yzO0yVHbw5bgkmj8otQ3haHmk+jEdrapgN22FCLMO69Um+uBTaqTe66a
	 9iL743aEF3SlcgGRlNWfgDHLIYbctCYBtiGIwO54TTcoVj/0EYermbMSekdT/eqeHmFMZ
	 +CKZ9LuKH/ijVnkeSjG7BbjpBa3rGBT0066n1/MTo2lbzfqypdprIMVQabjUgIyyn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
	b=FcCg1hLzvackarbFqdWQyZjhevTmnsP5eyD3OMXtzhxzzpGlUDcJFLkDFCnWlYAyoBIg
	 T5mPdyYK5raHbyOZIUPFgHQqv5K5OK+O0GEEZPk/MFfX4+He4Q1M0cAGBbYO7Q5+3sanY
	 UscCrM8Ui/i+C0WfXk6nyzyp8MOpE9NLJQtFAbiMFeTDs6b2iMaeKQ+zr2DQki5NCsMry
	 2l6k+lgNtVaOEvwuDeS7W5G2zBK7FFoioTO5WpzJLmwnUmEcP78dWMIi8EcPaw06ssjRU
	 VVnBnZzsgSRhUuVPWdpPAlAN0MgPm5kbXyJDw7eG4NvWHxcF9gs0+EkJwHSSgi7EQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LhKbh6MD;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5A7606A68D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5A7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LhKbh6MD
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ac9e15640so1480990eaf.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014483; x=1797619283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
        b=LhKbh6MDxa1722Y6QwEU2ZD4jQI+xYa9QkLk5z8hqNn0oUrHzbQxIurj8BufWG8KfY
         hI5328DqLM/XKEJ3ctjtVM4N7nMzU/g/pAMMNsWLqW8egkxhXM5sb/z+K9hALeMXP23K
         pFPj64mYTWj8vjbZVJWbmDgKDye7RG9HQkAlUBr6InqSkGgqIe/kqg3TJKd18Wr0YEtQ
         RglCZ0fXlfXO33QaWyJdE/66W3Y868DAyRlKZAvet547QqYsPAkOYnqKoRScYwjfy9BN
         C2Hrr7K1jKjN94sgVH/SsL6KMjrOc43n2+QheaMW72StrlMMmipv5l7ZsMUJYUZZJSqh
         XJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014483; x=1797619283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
        b=gyWTfcfS239rLbgG1kYlIMFNLfV/r4x6iIlvimxbvFSt6qfHqIgsxBrkg8dqMBG8v9
         EnOT1YcjcpxOtdWsCgqnZcnhawFYp+spFOsbLoJuVU0ltv1+NSqgbsaEb+wB5X+twTWL
         +8YeKe62RwBdEqgIobM2u5WjCkJcSnjBhXSnAbkYsy+3N9JY6ht7C2yuy5cMRQI8eklx
         v0N3gK8/q+RRm4FA4nBUK5zRb2+QtQ4IyRBBaih4eH2tna9chPmuwMCRGOg2mqnF49GR
         Ufpe6+0sG/IRGozKQ3PQbzzDZuSAy9woPo8Xm2Zgjk0NP91DVgefm3dhU/u17v/HpGlV
         PlFA==
X-Forwarded-Encrypted: i=1; AL+hErFt+8UGqd4/hjFzkLHiwCYKnbAFvsA54i/gCU5FuWaWRkAD4kKUPlMbZvlKdndHGrUZewJB+51bKO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kfx3gBEdYPGScfpcth/2VaCbSWXHygJqCCEExtLBA86bqu2Ae
	3q3rgh7K40QAIkTqPStcw7brKYQi34+ZDmxo0I5c4KeAYZZ9tRoPRgVCwJIn7uA/x+Q=
X-Gm-Gg: AZFdTZc2kca4aGq3bZPofcQ/eU1XjSMs9TFE5QEUeHF1oErqw68LFsyDxmxL2xkpWK/
	6JDTfrtlJU1JgUtAPa5MAqwM9n5+b0PELzgfLFhZutwdHRvAhYqSLya3JXwJ62F6xLyG5UbXPxY
	DHVXXFak2aEiU+tb3q/abJgbtn9KUbp85myIzRnQT2qaXeNisyXi8Ba8kzb+NWE7A97juBOkxiN
	MaLYtfpvC02ESsMNyBWjJ4kAw1XCp3sot2naijGOHbrDaCPDdQIqgdjX3sYAHsVXJ0vVFELhG3x
	EptCuua9zDu4t4pEWWF1srCZkepspVnGJzQbplM5h9agJW9bUtg69Rtppnvhr84SxQDkdV9b+/6
	ctRzU9mqRYIYTdADOz/Q36dBEGRVb5mV2BrGBflRlCWlwgqnMQAHvyU5LyKY3WRlluP5JqZdwY0
	J3v1zyP3TOVrhGULyzBSGUz+YU+s3yqJZFUS1zFmDgmWYTEE80WMWkLnIVzkUPAUkyC+9P2s2lZ
	TNt8jbZfvLIarjw/scbq3kk6FrUlg27Uu+ld1MQICKLg1g7a3seFnSpHhcK1GOEsTh9St6lcejE
	x0GJmh7ZE5UZH/pJpLxIg7lWXbyTBS2vfsHf+qKfTjIEODQZV4y9kM8=
X-Received: by 2002:a05:6820:1693:b0:715:10ef:5792 with SMTP id 006d021491bc7-71c4cf1bd93mr2910929eaf.14.1797014482721;
        Fri, 11 Dec 2026 10:41:22 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:22 -0800 (PST)
Message-ID: <0bff7b97-27fb-468c-8940-1d5e47316394@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:21 -0600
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
Subject: Re: [patch 3/5] genirq/irqdomain: Document serialization of
 map(),unmap(),alloc() and free() callbacks
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.872885687@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.872885687@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Quite some drivers have internal locks to protect domain local data,
> e.g. allocation bitmaps. That's not required because the core code provides
> the required serialization as it holds domain::root::mutex across those
> calls. domain::root::mutex locks the full hierarchy to which a domain is
> connected. So all these operations are safe throughout the hierarchy walk.
> 
> Document this in the kernel doc of struct irq_domain_ops and the irqdomain
> documentation.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>

I comment below that I'm not sure what this is based on.
Otherwise, I don't have anything to offer here.

					-Alex

> ---
>   Documentation/core-api/irq/irq-domain.rst |   12 ++++++++++++
>   include/linux/irqdomain.h                 |    8 +++++++-
>   2 files changed, 19 insertions(+), 1 deletion(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst
> @@ -277,6 +277,12 @@ For an interrupt controller driver to su
>   4) There is no need to implement irq_domain_ops.map() and
>      irq_domain_ops.unmap(). They are unused with hierarchy irq_domain.
>   
> +The irq_domain_ops.alloc() and irq_domain_ops.free() callbacks are fully
> +serialized in the core code. The core code acquires the mutex of the root
> +domain for such operations so that the hierarchy walk is fully protected.
> +Drivers can rely on that serialization when accessing domain local data,
> +e.g. allocation bitmaps.
> +
>   Note the hierarchy irq_domain is in no way x86-specific, and is
>   heavily used to support other architectures, such as ARM, ARM64 etc.
>   
> @@ -318,3 +324,9 @@ functions.
>   
>   .. kernel-doc:: kernel/irq/irqdomain.c
>      :internal:

I see ":export:" for the line above, so it seems I don't know
what this based on.  (That's not a surprise, I don't typically
work on the latest IRQ code.)

> +
> +Related data structures
> +=======================
> +
> +.. kernel-doc:: include/linux/irqdomain.h
> +   :identifiers: irq_domain_ops
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -94,7 +94,13 @@ void of_phandle_args_to_fwspec(struct de
>    * Functions below are provided by the driver and called whenever a new mapping
>    * is created or an old mapping is disposed. The driver can then proceed to
>    * whatever internal data structures management is required. It also needs
> - * to setup the irq_desc when returning from map().
> + * to setup the interrupt_descriptor before returning from map().
> + *
> + * The callbacks @map(), @unmap(), @alloc() and @free() callbacks are fully
> + * serialized against concurrent allocations from a domain. That's even true for
> + * hierarchical interrupt domains because the root of the hierarchy is locked
> + * for them. So drivers can rely on that serialization when accessing driver
> + * local data, e.g. allocation bitmaps.
>    */
>   struct irq_domain_ops {
>   	int	(*match)(struct irq_domain *d, struct device_node *node,

