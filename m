Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416413;
	b=kFRFKLi1QWrPUsUqNVTpH6GeRRCulzuD/y+OHgdXExF/9eGrwoiqcalgGUKy8xSecDIb
	 Eom74vy6lGU/OKFjJkzVykAq+kOLMSkl7GMOSb2yPzAmHP8eG4EEJMtbQcEagmXbx9zsu
	 f2BeLr26U1hSXzHVIasDSt2wpEI8BFEhnIW80esONFf2fOHgdx4DgOIFMZFc4xMy5rpmH
	 gRrFhd7vukQC+Y6O64wGUg3QKX2jyHmBpG73Pymce7IfxFOVYpkV+TZkFZIdftlYaWeBV
	 0kYV8Tysn9KkyrjN5e1nzhZSyjQaFF5j5KqDg4GUG2tNRLvdSmC30s5HM4GtKcuWjuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416413;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WzbWM8cT4C47X56K0ScgwsXQlHwJKbHhJ4TNHX/vZGI=;
	b=GwkO0ZejRibToZ4NPXB75FkJkk34jVIMktDT6vMgmgjFLsGPBi1VhjJivXmoCDoGdujY
	 5ujiAupOLyBuKs1iy++NRrEVpfSZg/79a26yAyo476fgGqCgWxze+NKzNZe8aAyQ420ja
	 cr9QhtiepkioZ/ysNfOKhrJtmCEpL82LGMX8mH9/o//dYzjyOI2MS2uYXkRMVCpXlQzBT
	 tV6m2TukCTDLzLLuNMI4/ajVngX1PypCL3HqRvfk/Ud7q4cZbEDHhT7EJwSbqZSNQj8OW
	 p7wQboN6WzTEpqq16U+250KsWHAYUEMqn7xYmSz9KMwXpd6w9xR3PrcGWbKoiYNdDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zvx4xDAw;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B96E606A321
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B96E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zvx4xDAw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 172161A1ADD;
	Wed, 16 Dec 2026 10:20:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DFFA060887;
	Wed, 16 Dec 2026 10:20:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B287A103C1E64;
	Wed, 16 Dec 2026 11:20:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416409; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WzbWM8cT4C47X56K0ScgwsXQlHwJKbHhJ4TNHX/vZGI=;
	b=zvx4xDAwAw/OhX6i9tdgpHtVcIiaz2nvIT1jJWJprbevQcnFbQhombWGcor6ChFu0XsRjq
	rNCvcb8+aWLSGh+yvUkWMh7J+aaW0HGeBI1AU8M9gXy4EWhwqpqzkUyFbK7Ke/S0dM1dc2
	saX5Zjqj1fNmDQdueQq5UOCSw7p7x/f1WP3hAS5g+zbaki5enBZ7djGuGVJCJJfttP6qXK
	k4m/K4y8kqwLIEb/fbURKWqXmfFxMc8VKRDmyLFcOMDDJKdaH1TRKX13mM1YO7fsool9oL
	1Dkj0Y++xAv+DuHYa7SolvNcieLjZPQuyhKhui+nRorcsUXRlkB/qzJllDPUSA==
Date: Wed, 16 Dec 2026 11:20:02 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu  Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>, Fil Dunsky
 <filipp.dunsky@gmail.com>, Ghennadi Procopciuc
 <ghennadi.procopciuc@oss.nxp.com>, Alex Elder <elder@riscstar.com>, Mark
 Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Talel
 Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>, Johan
 Hovold <johan@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: Re: [patch 3/5] genirq/irqdomain: Document serialization of
 map(),unmap(),alloc() and free() callbacks
Message-ID: <20261216112002.0a513261@bootlin.com>
In-Reply-To: <20261211163655.872885687@kernel.org>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.872885687@kernel.org>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Thomas,

On Fri, 11 Dec 2026 17:38:27 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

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
> ---
>  Documentation/core-api/irq/irq-domain.rst |   12 ++++++++++++
>  include/linux/irqdomain.h                 |    8 +++++++-
>  2 files changed, 19 insertions(+), 1 deletion(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst
> @@ -277,6 +277,12 @@ For an interrupt controller driver to su
>  4) There is no need to implement irq_domain_ops.map() and
>     irq_domain_ops.unmap(). They are unused with hierarchy irq_domain.
> 
...

> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -94,7 +94,13 @@ void of_phandle_args_to_fwspec(struct de
>   * Functions below are provided by the driver and called whenever a new mapping
>   * is created or an old mapping is disposed. The driver can then proceed to
>   * whatever internal data structures management is required. It also needs
> - * to setup the irq_desc when returning from map().
> + * to setup the interrupt_descriptor before returning from map().

interrupt_descriptor (with '_') is a bit odd. IHMO, either keep irq_desc (kernel
type/variable name) or "interrupt descriptor" (without the '_').

> + *
> + * The callbacks @map(), @unmap(), @alloc() and @free() callbacks are fully
          ^^^^^^^^^                                        ^^^^^^^^^

Duplicated "callbacks" word.

With that fixed:
Reviewed-by: Herve Codina <herve.codina@bootlin.com>

Best regards,
Hervé

