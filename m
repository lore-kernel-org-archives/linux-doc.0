Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014477;
	b=3puHuBe6RbqGR/bI6DJHkIi2NmCy/DrHFPiLemiuIqa8gVwWP9Jfr47bEEY1hJToq2Ol
	 /VrZ0mSYAVIjz1zftKbyWntAOThr9cQfFSLjqzsAkPAFbGUrnFvZCwb9Iqxoiu2Zyfc29
	 xQti77HaoTqGeAvs/gFjFMGWh6ol5MdXx0YL28h9kd+SF58rRSjFE46ina7WUJn6k5F8I
	 iN/ZVBY2V4AI127TjnmzJGGquz+O9MqeDXgVCKUA/yhoayKqZ+ZI1Fuv/zXNClc4nO91c
	 dh9K8C046pDdU8/jA50/1bV/7Zc1nf9g+cx9RtsmjVBBPyhWyKCF1pem3LY0BEY3myQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
	b=ZmQ84U3Bq+ve3dU/DZs0781+7bMwBsTwA2tlAXsUqtnOpWWegeJ1P3W2zAL+BynhYDP4
	 8QBcvO28hUJcrGUtkXqfs6CSftffCIcbZbcbpPSczPkqXJgeTrFVoV/BZ6wlViKI9EBD5
	 vQMhrrpeAGbaDnBVGLy9f5iFr+Knoao9zgDpHUP4s2bPwATsk4yaS11lScbeZml2Csq4U
	 YPxOvizevS2b2BquRVswBcJEPEs2pAdNir+dMXFGD6ROyHEkW8dIY/DPRK2jvJCqAvVR+
	 7G0lMJ7mzT5iNdbr5Or8nYdHIz4cb3sJZoVBi5Pz4KPlHtIRBWIfM0rLJBe0RFKgwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C735606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C735606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86448194350so709586a34.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014476; x=1797619276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=iPCLC1CK2uxq/WWiw02Y+i3Zoz+xz78nLyBqjstyqTuTanLqvJ5KQaaYe+HNIZYGhu
         YSSYBjr5+vGAZfWd2Qrk+Vn1XWES0RvgNCHuvBk12W0Aenhhlnpx/Vz42jKCooAWd46U
         MDTapwOhu2KGemq7c1HbDBE2nPFaX1vnmF5XZKB9FAZKaQQ80Feh2LyZs2MEzgMG2hLf
         Azrfj1I33ug14Xg0whh1fJRqkSHb7EGzsZ6AAvv68wcMZdaXOeNvedrSbOyax0EFZO2s
         QYs6l3kBPMDh+EcGOnLaiK7cKa2QMfqz4vrDhUANcp/6itS9FE8qa7BNtF70PM5wdtxq
         DtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014476; x=1797619276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=a1BgOBpJurc9/bq5c5nmqrBLQ3n88txW3QQUOaWEAUHdKJPhFdnnJU6ZPDEodlsm/T
         LTqOw/9m2qLkiWFFEYWx86985DBdA8CWgxXGrOvQj5P6cSSTpSz2/19mhjFrfEmFMwX5
         lKiKuYJ0wN7MbqtcWweqpT6/PXLNfK1UJxzH8fu6COrLc3t64BUzYyJoUb6vxlUxsZ8z
         pDYEUk6coPV+RELaUiBQLtBmLb9jn/nAbnkX/Vps47giMsebGR3dyRtMYUbZ9zVtPp2m
         BTr2tAzXgecA83tEeM36hif51hkUgDmUIX2OFaNaC4DSBzSqGn9eYljWAC/EaavLGp3r
         wmjQ==
X-Forwarded-Encrypted: i=1; AL+hErFtC/B7jFyM6BCpaYgFf5AjsLzQNjEYIbwyxhIOGhmbjQ6xgLEoKUM8I+tbJrYqposGP0qyp4I1KVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YMAQf5bxDyaCCphI8LNyDhj/JlEeI6BSu3WbhTsP66Lw0HFTY
	xKIuLca2GxiX7FDYBI3rGBu3hxAEeATbfSDv6UMUBDNF4LJx0XQlNg+/NZn1lGyWH7g=
X-Gm-Gg: AZFdTZeA/ihGM+SVUjFBTBGDuOqp0HPPW+WngPkra62jUikuGplHM/kulDHhIR9PuGr
	kFDN5BDg20Mmal9uPj1pjeMcbaaSCNYNXyqxHYhrPr+lYG9eImHsuy36Rysv+zwtfUt5Zz+oQe7
	//3Ryp6t5l+zgUy3OZZIH6rJGMqLtBc1yRm/nFWo9e9cNoowrcfaj8AcJ/QU81dIM00wCFH/n+e
	qgZ/mDccLGLHyQ03Ug013kBWKEPlb9P4xyPQMLc0eh8VSbyrV6ze/+dRL+SeB4Jj6KPpJfqCbAR
	SsA57Ci5GkGrqbhqilp9T2B5x1QjxnCNQ3XA20zkfw5Ns6UD7hrLHSDGF7U3UzMKrE9Q8Fblvw9
	cUcH82yDBMIdPG5vekoHfNoj4sIqnsp6YOwAjhfKN5rt7zoBbli/UVXD3H0InKsZDpZ25pwwQQQ
	8MqlGI34wvbh6Gn7mVVqA2vNB0Vqt62Jigeux5wuEv8JxC0O+OLnDGlYqIbJ/+CCZb1Ln5IEaaF
	M/mGiO1vXvhYvt5KWGqLvNpSPmFSkEL9LnRcMMgxR/VTbvEy2OWP6NwtXJyBaHVnC6ry9hYDHwN
	F3fXlY2UWcRCjGnqFHNjm+kXP8BdPZNZ
X-Received: by 2002:a05:6830:441f:b0:863:f069:4b91 with SMTP id 46e09a7af769-8645bf03f0cmr3907287a34.11.1797014476107;
        Fri, 11 Dec 2026 10:41:16 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:15 -0800 (PST)
Message-ID: <c7875df7-7dfb-44d0-aa2d-dd04d13d7a72@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:14 -0600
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
Subject: Re: [patch 1/5] genirq: Prevent chained handler installation on
 redirect interrupts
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
 <20261211163655.790324886@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.790324886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Demultiplexed interrupts with affinity (redirect) support are executed
> asynchronously and therefore can run into a situation where the first event
> executes the handler on CPU A and in case of a new event (edge allows that)
> a second instance is redirected to CPU B due to an affinity change. That
> causes concurrent execution because chained handler lack re-entrancy
> protection.
> 
> Regular interrupts do not have that issue because the flow handlers are
> re-entrancy protected.

You don't say what the patch is actually doing, but what I see is:
- You define a new function irq_setup_valid() to encapsulate checks
   done for __irq_do_set_handler().  It ensures a chained handler has
   a chip and does *not* allow an irq_pre_redirect callback.
- For non-chained handlers, the new function ensures the handler or
   (if there's hierarchical support) an ancestor has a chip defined.
- You change the type to bool of the is_chained argument
   to __irq_do_set_handler()

I have one more comment below.  This change looks OK to me,
but I'll leave it to others to provide a proper Reviewed-by
tag.

					-Alex
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   kernel/irq/chip.c |   74 +++++++++++++++++++++++++++++-------------------------
>   1 file changed, 41 insertions(+), 33 deletions(-)
> 
> --- a/kernel/irq/chip.c
> +++ b/kernel/irq/chip.c
> @@ -943,39 +943,47 @@ void handle_percpu_devid_irq(struct irq_
>   		chip->irq_eoi(&desc->irq_data);
>   }
>   
> -static void
> -__irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> -		     int is_chained, const char *name)
> +/*
> + * Validate that there is a valid interrupt chip installed.
> + *
> + * Chained handlers require that the outermost chip is set up when the handler
> + * is installed because the interrupt is immediately started up.
> + *
> + * This is critical for hierarchical domains because the outermost chip is the
> + * last to be installed. This catches the case where a domain in the inner
> + * hierarchy tries to install a chained handler.
> + *
> + * It also ensures that the outermost chip is not supporting interrupt
> + * redirection for affinity management when a chained handler is installed,
> + * because chained handlers lack re-entrancy protection.
> + */
> +static bool irq_setup_valid(struct irq_data *irqd, bool is_chained)
>   {
> -	if (!handle) {
> -		handle = handle_bad_irq;
> -	} else {
> -		struct irq_data *irq_data = &desc->irq_data;
> -#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
> -		/*
> -		 * With hierarchical domains we might run into a
> -		 * situation where the outermost chip is not yet set
> -		 * up, but the inner chips are there.  Instead of
> -		 * bailing we install the handler, but obviously we
> -		 * cannot enable/startup the interrupt at this point.
> -		 */
> -		while (irq_data) {
> -			if (irq_data->chip != &no_irq_chip)
> -				break;
> -			/*
> -			 * Bail out if the outer chip is not set up
> -			 * and the interrupt supposed to be started
> -			 * right away.
> -			 */
> -			if (WARN_ON(is_chained))
> -				return;
> -			/* Try the parent */
> -			irq_data = irq_data->parent_data;
> -		}
> -#endif
> -		if (WARN_ON(!irq_data || irq_data->chip == &no_irq_chip))
> -			return;
> +	struct irq_chip *chip = irqd->chip;
> +
> +	/*
> +	 * Chained handlers require the outermost chip to be there and not
> +	 * redirect enabled
> +	 */
> +	if (is_chained)
> +		return chip && chip != &no_irq_chip && !chip->irq_pre_redirect;
> +
> +	/* At least one valid chip must be available independent of @is_chained. */

s/ independent of @is_chained//

Nice that there's no need for the #ifdef.

> +	for (; irqd; irqd = irqd_get_parent_data(irqd)) {
> +		chip = irqd->chip;
> +		if (chip && chip != &no_irq_chip)
> +			return true;
>   	}
> +	return false;
> +}
> +
> +static void __irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> +				bool is_chained, const char *name)
> +{
> +	if (!handle)
> +		handle = handle_bad_irq;
> +	else if (WARN_ON(!irq_setup_valid(&desc->irq_data, is_chained)))
> +		return;
>   
>   	/* Uninstall? */
>   	if (handle == handle_bad_irq) {
> @@ -1021,7 +1029,7 @@ void __irq_set_handler(unsigned int irq,
>   		       const char *name)
>   {
>   	scoped_irqdesc_get_and_buslock(irq, 0)
> -		__irq_do_set_handler(scoped_irqdesc, handle, is_chained, name);
> +		__irq_do_set_handler(scoped_irqdesc, handle, !!is_chained, name);
>   }
>   EXPORT_SYMBOL_GPL(__irq_set_handler);
>   
> @@ -1032,7 +1040,7 @@ void irq_set_chained_handler_and_data(un
>   		struct irq_desc *desc = scoped_irqdesc;
>   
>   		desc->irq_common_data.handler_data = data;
> -		__irq_do_set_handler(desc, handle, 1, NULL);
> +		__irq_do_set_handler(desc, handle, true, NULL);
>   	}
>   }
>   EXPORT_SYMBOL_GPL(irq_set_chained_handler_and_data);

