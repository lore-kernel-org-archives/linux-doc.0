Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014481;
	b=B53xCffbOS7br7pwEUUN9rd5ocMJNmrfL1jS41NFbmpuXLVhOK67rOGi5g4frfXdrL+X
	 Jo2Z3Dz1hZpWDDaVV/Bt1zYBCLIEMwkYZMoXNnmV6bE3VuxYNKKCa8uin+jfNfUZyUewp
	 svU+KFzA2FArahW41k2sKtJ2SFUQyehOMzM2DPnilZSDP1WlXy+QT5udNHCAgPk1WXi6b
	 1FG97h6FWG18SuU8khWZwZDJrhU31162G0d/7lwv7Co3K3Lct0NVNXRoOXT3UtSmu3g3/
	 2uTgW+b87IoSwMHeCLxs97d/l9IRPgYzFMMqOSEWj1mXpsEif1oM2n6X/xbNdcw93Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
	b=jrBGD0nqzRyxmMUVM5SfKeLxjMKsqQvIyjGHxmkShrukc6o+xLEPYBS1bjl4XRYoDRTa
	 r1M1qu1dSpy7XjkWmlWfXGnVhvb1asB2G0RN28mqMoQMuaTIZTFS7FCK+mj+5a48wDZYz
	 fvH5eUW7A6f1RUTqY/D7TBRssuWfDKOHoCvEW86HHqKEk7ulTUByoUW9iSkMxyLdIuMiE
	 iik0H0xTMD5aSo2AMyWVohGkAN4BWQwk9TCFPkE1Hlc9IpFFPfBYaqI6AI5GiSkUAyGAd
	 j3jZspLbjJIOM4ZP9FMyipoo21tuW1kfvaJ2HRSjVM/8m+vRFASLJGzhesk4w/cCRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4096606A686
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4096606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b3a39d0dso702197a34.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014480; x=1797619280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=DqW8IwTh4pv89g3fqQj1qOV2qTL8o4nrBVrDsGseqUuYSE6uqDPPM3R0usuKqvvVc1
         +IIfdHOpog+UVRd3AK113+lXQDPqbq0AwSIvldNAXYaW/MGC/ksoIH9wF24oYhSUBxYK
         DbAbqVW+Qsn1vha4xNHKrFgLWbcF651luNUVuUrFgnKPwGSNOVIZAWyghzA08x7K2m/o
         AmCI5IkuyifkirNdnWYvxv8w7UR+mKYQ2k0uAUK03tj+JLeIRzjUyMLOm2Hjy/yugbrX
         9vAGP0lry/jcrDlWZrc1/zfshUu+uP17ui5Un/3aMSZXCLneI/Hq7tf/no46NBvZvW+p
         LtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014480; x=1797619280;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=NWY2eIM3G+H+M8WcVh7TKLIY8O5G8HNrF9y1OOVkwjJO83ZyjBk4Jx6PMUirm18qxv
         SUzTzARR3uDfNtthBTWGh7i5WrVwoYcVMnu0A5DQibAsiizrlWHgrUF197xO5h3JbjxQ
         Ih4Q9ATZk5350YNiA3OMeHlAXkOHQHHdDODBJg5voEFgl0tyvYnBIn4+JZnUDmjHMxb+
         7swkzsU5+hKbNHMlEBYEF9gKqCrEL28GNqh/u78yXSmWYD6EZqo6Jse1LHO8WGZfyOfD
         nY4M8d8VW/osjHgYGPIQEa8kRnibqnGFdLaUpKF9LWYk95LsD8D7L85nPxjg1+ReOsRM
         7XfA==
X-Forwarded-Encrypted: i=1; AL+hErHrjgQnHsCiY/lUzNDjs1SZ8GJ0HCSQFl0MKH/7VF4JCs9zTtQsVQ8i4PjS3t5hIH+ZFW9BMbtscfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r9RLWSQw8rVHNEgUS69fgz7c8CSe1rw3hih+mZxZX27xj9JhK
	kqcteisSV+c3z4RhxDuBmzUyvKhUOvNTDtVCkZnaFl8Ip+wpKZJT5lR577EtQNlpIvA=
X-Gm-Gg: AZFdTZczAavDgZNrU98FvZEScTr0g4brfZGL68N0kKPqliveWzYBZzbRsQlhkGUdOW6
	3pXKvhPObNSDN3hOBmJtHtJTKFO4D2TZKn1Zs5fntOIrJm2HwF2WAcyg7gJ8eKaakiVQe4UlHOi
	EKLjYHKH7Dz8c4GZJAvpAiznTZBZ7ySuP+WXtZXTmQK841/In28WM9BB6CaK0o2uQZhLuwPvahd
	FP8bfFFoPzrbN2qX6X+I8OK7nWhStP3osLNjWluIC7/Y/h+K/qYVoin5kXMu/eUFGCBdIFcn7D8
	cwjif3ofyySemvYTOM7yPnTWJxkZN4QhpnU+De50pvCmYRak3hPhB3Hn93EtVMouCs2o8YysP8k
	f3DcCDZ6FPPjYHXU+fA/t6lbkBF3O4E8UeK0N1Bdp0jdUoTLyRdSP/onlMVcQOWEm2BbJW1c/fv
	UUaQLwhW+99JgxqP0f5bLRp+5OuOhmTQFDyRO7BHjnI23MrBAk1iAPyF8+6nyfXNqLQN3zH2OyG
	pj5TPIXtTxJamjf97rvIzkmjYXOjxG+X0zqvIym4Mh0fAJospc06FeVM7tck3esDPF7STU60xDu
	xKDMEDYcuO43PhbVe14JBgCDPrx57ioP
X-Received: by 2002:a05:6830:411e:b0:862:bb04:b557 with SMTP id 46e09a7af769-8645bf02cf9mr3934136a34.8.1797014479804;
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Message-ID: <7f623110-6f8b-4387-8edd-9a92f52f0892@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:18 -0600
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
Subject: Re: [patch 2/5] genirq/irqdomain: Provide
 irq_domain_info::store_domain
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
 <20261211163655.830278959@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.830278959@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Interrupt domains must be completely set up before publishing. This creates
> a hen and egg problem if the domain requires that the domain pointer is
> stored in a domain specific data structure before publishing, so that
> e.g. interrupt chips can access the domain.
> 
> But that's impossible because the domain pointer is returned to the caller
> after the domain has been published.
> 
> To avoid that drivers have to provide a irq_domain_info::init() callback,

This is confusing.  I'd end the above line with a period, and then
start below text differently; something more like:

   Instead, allow them to provide the address of a pointer within
   their domain-specific data structure, which will be filled with
   the domain pointer by irq_domain_instantiate() before publishing
   the domain.

> allow them to provide a pointer to their data in struct irq_domain_info.
> If the pointer is set then irq_domain_instantiate() stores the domain
> pointer there before publishing the domain.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   include/linux/irqdomain.h |    3 +++
>   kernel/irq/irqdomain.c    |    8 ++++++++
>   2 files changed, 11 insertions(+)
> 
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -334,6 +334,8 @@ struct irq_domain_chip_generic_info;
>    * @dev:		Device which creates the domain
>    * @dgc_info:		Geneneric chip information structure pointer used to
>    *			create generic chips for the domain if not NULL.
> + * @store_domain:	Optional pointer to store the domain pointer before
> + *			publishing the domain.
>    * @init:		Function called when the domain is created.
>    *			Allow to do some additional domain initialisation.
>    * @exit:		Function called when the domain is destroyed.
> @@ -360,6 +362,7 @@ struct irq_domain_info {
>   	struct irq_domain			*parent;
>   #endif
>   	struct irq_domain_chip_generic_info	*dgc_info;
> +	struct irq_domain			**store_domain;
>   	int					(*init)(struct irq_domain *d);
>   	void					(*exit)(struct irq_domain *d);
>   };
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -356,6 +356,14 @@ static struct irq_domain *__irq_domain_i
>   
>   	/* The temporary data may live on the caller's stack. */
>   	domain->init_data = NULL;
> +	/*
> +	 * If the caller provided storage for the domain pointer to ensure that
> +	 * domain->host_data contains the domain pointer before publishing,
> +	 * then store it now as the last step.
> +	 */
> +	if (info->store_domain)
> +		*(info->store_domain) = domain;

Parentheses not technically needed here.

					-Alex

> +
>   	__irq_domain_publish(domain);
>   
>   	if (cond_alloc_descs && info->virq_base > 0)

