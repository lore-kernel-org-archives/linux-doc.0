Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014489;
	b=u70rWO6k3qfUaAE5t0lGl9rOyjlst5cUeI51PBWBAhL34n00Ic7HA5nBwxuujAajIudb
	 +hnwWdGhzhF2OWma/i79nzUWRHGvKUtltFiTrbviywnrf1ZRgeIYTuQ5bDnDy6WBch1if
	 1Fo8Jg7HH0Qd9VPk18poZR+rtYXKAG1YYjSBEnScjnaCZW/9R2vd4KiU1t8FnBUUfX5U6
	 jMr8kXOh2l2Nuf6G2OIH3N9MWJKGJ2Re8QWU41x2dRQaDSMKcFM1Bo5ykNnq2yBCdopXB
	 /wI1Mr9fkT4pgeQgOjjesDl/o6PaTPcoP/rsGxWifyUhWd5YOf54XPf95pvMRSP5GHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
	b=BNn7yzUrk/Tro0zsbYTmJ7EHtA/1Mkd9zOiIpCA5bgVeUWIw5EKeKjf0wAOTVVlZ0SfR
	 qVHHXL1vznBRZJoeRvX6o2LaPwcgVy30N7qitl1QJaGJyqLjKc6QnBKPwWc5Ulj3vrOEP
	 Cbfk8xfYt6wLrP2xoWs3El74WkXdtGbS++6wZn6ablTWGhyEa72sxa+oQ5K4TVG6jGAOP
	 Ungmp67bPhDmD/S5maBe0zbXmkt8zRCMu+OZgvwp9La5T0cw7lOmoD0ZSo4J+51rVtwjI
	 poDEWL1o9FPMMrlTZjyelDJGDgGIBkBe8HSZb8Jm53ZnitM76TAUo9n0nYPExr30zGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353D1606A682
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353D1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8629ef48703so669519a34.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014487; x=1797619287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=YUyVFdA14TGjgNeXcHyPCwqDKbKitvQ96hKCqU7z23Qzgw1z9txioNX+orPdvuI09a
         HqFy010ndsTZRhASoczbgXL/qqL41FyIVUtP0bm3yM2LCgKCMlFj9m0d21DCrwtgUiG8
         BeZ6H3w23ZIa/nZifeFKxzXFeO98aWwcbcIhpGhIL1l4ZxA+VM/DGT/ewoOkfC6WpkH6
         EsR2lqTN+TdYyEt6YoXprJuV+OnoHQRw61gRjfPZ9e+QZtIE8igtD7KzUvHc4IqWG4RS
         UzTxBqkPxg6lB3bS5q/2t4aqp7THYDhKkKcSLVBI/1ypLs0ud/5Y+SZQrsRnoLeYShA4
         emNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014487; x=1797619287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=C/xy1q4YU1Qu366YbQfmbkAsQCzUErM1rOkHVvUdc5rby2yEyOGAXPkuVAXVyriYke
         cG6GUolaAAKiuKq6IaAcIhjBwjWjUr7SZKBzUOFfzQ+XP0TVp148ayeMlkmz5GyAylxD
         2w2AzQAbjCbnnuVpi6B+p62oVP9H39keTKOwy/p6Sh+0MYxaWDjpHNJol9vbVEHvfGRW
         LgVy8xeoiHqdyYjV2Vmd4FnF83fN91Ig6pkOJSwPhExkqB87qVhp1CnMhuYVxMjn6+p9
         muSZUabJWDsEEi4gUWFkdAhQcfhIZqtpyhlgK19ZK+d4X62KbG0aQFx4Y1B6CA5OCwaU
         1HAg==
X-Forwarded-Encrypted: i=1; AL+hErGVVaQe1hHu2GiL2zH/MCfwmCCX/dW6pTBqkHwOT2pgQ2Lwn4cZfd+dnNVBHJH232knAxbhDDhyqfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HSM6ks6GLeCCb7RnFx5a02wq+z9+687fyKVzA0fp9iyxrmRde
	tuM01VyVuwrHVBHPWeIOW9kDQEJjdhsb5ZNkvEUAhC9jVkaYx8cPfnk0sFsMxubkSG4=
X-Gm-Gg: AZFdTZeYjWNypASN9ndZ1Ce7wfapWDnGUojeSLQRamZfs55nyGLp/1GV9TschaOfDwD
	OzMW0LRCTqRKvuOKKa00MwEy2v0bcepKnMjg97QMfz9CsbDV8LdiYLKN8cHRJqoa+Ue3XerQWuX
	l2I/aeC41HowqJL0di9/kyrtpJy6SA2rCPMtcQeY3y8sPJAIDjXQ/Ki1lnzk2w726rUvBZ+D5g4
	ApMA2IkZhnOwa8QQ4+a8PZteEvnDo+ochuD2/2LU7yZHWthdZkekG8qTU04IuoEwAHNg2M2TKIf
	lymwQzsKCYDjFjfL6tQsLOaqCcRlQg9nzq8O2nCkhLiXobi+ken9HzPNF3BJlKlT9cRBs2es0PZ
	mq6D1EHUg4EOY6mZTZQ2QkvcOMLL/VOQZwPMtYvsMnzSY31lEpNnBbgO9z38K7rL6F5JlVUBrtP
	MUKxKrNel70Robwi4VL9ZLEklgsliaMucl+iwX8Uhx4/9+B3ni2T0ka48sdUjY48bmOkiyDEhFU
	W37Xsa4AtDYNiQddbYbbD3xq0ndJt7vylby+itLQEQ92nuPzlWX6O2jC+dPqeZIlsKbp6ahAA7i
	yH/3dxkfn054xkuGL/xQ3WBMT0ZgLcRh
X-Received: by 2002:a05:6830:2308:b0:862:b3fd:327f with SMTP id 46e09a7af769-8645bf3908amr3850484a34.19.1797014487060;
        Fri, 11 Dec 2026 10:41:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:26 -0800 (PST)
Message-ID: <ca526bf7-7866-4875-b471-5656da500caf@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:25 -0600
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
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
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
 <20261211163655.960086988@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.960086988@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Demultiplexing interrupt domains are common and come with a boatload of
> pitfalls. Debating those during review over and over is cumbersome and
> tiring.
> 
> Add documentation, which describes the driver requirements and related
> issues.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: linux-doc@vger.kernel.org

I have just a few small comments here.	-Alex

> ---
>   Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++++
>   Documentation/core-api/irq/index.rst          |    1
>   Documentation/core-api/irq/irq-domain.rst     |    2
>   3 files changed, 370 insertions(+)
> 
> --- /dev/null
> +++ b/Documentation/core-api/irq/demultiplexing.rst
> @@ -0,0 +1,367 @@
> +==============================
> +Interrupt demultiplex handlers
> +==============================
> +
> +A common scheme in hardware is to use multiplexing interrupt chips which
> +combine multiple input interrupts into one output interrupt, which is
> +connected to a CPU interrupt or sends a Message Signalled Interrupt.
> +
> +The output interrupt is handled by a demultiplexing handler with the
> +following properties:
> +
> +1) Handles the appropriate flow for the output interrupt, i.e. level, edge,
> +   eoi...
> +
> +2) Reads a status register from the interrupt chip to retrieve the active
> +   interrupt sources.
> +
> +3) Invokes the interrupt handlers for each active source.
> +
> +4) Handles spurious interrupts on a source when there is no mapping
> +   for it.
> +
> +Demultiplexing interrupt domains are disconnected from the hierarchy of
> +interrupt domains. They have no parent domain and the demultiplexing
> +handler is requested through the normal mapping mechanisms from another
> +domain.

. . .

> +Storing the domain pointer at this point in the domain specific data and
> +handing this data to request_irq() is safe because:
> +
> +1) The domain is set up and fully functional
> +
> +2) If request_irq() fails, the interrupt handler has not been installed
> +   so the domain specific data is nowhere used and visible.
> +
> +   As a consequence the domain will not be published so no drivers can
> +   allocate interrupts from it.
> +
> +exit() ensures that the domain specific data pointer, which contains a
> +pointer to the demultiplex domain is not longer in use and visible::
> +
> +  static int domain_init(struct irq_domain *domain)

s/domain_init/domain_exit/

> +  {
> +  	struct domain_data *d = domain->host_data;
> +
> +	free_irq(d->irq, d);
> +  }
> +
> +So after that point nothing can reach the demultiplex handler anymore and
> +the domain and it's resources can be safely torn down.

Should you describe the (new in this series) ability to
provide the address of their &domain_data->domain in the
store_domain field of the irq_domain_chip_generic_info
structure?

(I'm leaving this comment, but I see that patch 4 adds
a description of this.  Maybe a reference to that here
would be helpful?)

. . .

> +The second issue is that chained handlers violate the guarantee of the
> +interrupt core code that low level chip callbacks are serialized by the
> +core via the interrupt descriptor lock::
> +
> +  CPU0                                CPU1
> +  domain_remove()
> +    domain->exit()                    interrupt()
> +      set_chained_handler()		desc = resolve_desc(irq);
> +        lock(desc)			desc->handler(desc)
> +      					  handler()
> +        if (!handler)			    chip = get_chip(desc);
> +          chip->mask()                        chained_enter()
> +	  chip->ack()                         chip->ack()
> +
> +That might not be a problem for a particular chip, but there are interrupt
> +chips which rely on the core synchronization completely.
> +
> +Spurious interrupts are a reality. Firmware and especially virtualization
> +are very helpful to introduce large enough delays at the right place to
> +make it happen. It's just a matter of propability, which means at scale

s/propability/probability/

> +it's guaranteed to cause failures which are impossible to debug.
> +
> +.. _demultiplex_handler_selection:
> +
> +Demultiplex handler selection
> +-----------------------------
> +
> +Chained handlers had been introduced to handle non-removable demultiplex
> +chips with a mimimal overhead by avoiding locking, state tracking and
> +sanity checks which the regular flow handlers provide.
> +
> +That argument might have been true back then when the concept was
> +introduced in the days of UP systems running at 50MHz, but with modern
> +machines that argument is flawed.
> +
> +Locking a mostly uncontended lock and doing a few state checks in memory is
> +not necessarily measurable slower than avoiding it. The MMIO access to ACK

s/measurable/measurably/

> +or EOI the underlying demultiplex interrupt have the same penalty as with
> +regular flow handlers. Especially when the demultiplex handler requires to
> +access slow off-CPU registers to determine the active interrupt sources
> +then the "overhead" of regular handler vanishes in the noise.
> +
> +New drivers which use chained handlers must provide compelling arguments
> +why the chained handler is safe and actually superior under a real world
> +workload and why the downsides described above do not matter.
> +
> +For modular drivers which can tear them down, there is no argument that
> +they are safe as discussed above.
> +
> +Using a regular interrupt handler is the safe and future proof choice and
> +provides better control and configurability.
> +
> +Safe usage of chained handlers
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +Chained handlers are relatively safe to use in architecture specific low
> +level entry code for dispatching if the underlying CPU interrupt which
> +triggers the handler is guaranteed to be affine to only one CPU for the
> +life time of the system unless the handler and the related interrupt chip
> +callbacks irq_ack() and irq_eoi() are re-entrancy safe.
> +
> +For modular drivers which tear down the chained handler there is no safe
> +usage due to the lack of synchronization.
> +
> +Generic device drivers which cannot rely on SoC specific knowledge are not
> +candidates for safe usage of chained handlers either.
> +
> +The general advice is to avoid them whenever possible.
> +
> +
> +Interrupt demultiplex affinity management
> +=========================================
> +
> +Historically the demultiplexed interrupts were affine to the underlying
> +interrupt which causes the demultiplex handler to be invoked.
> +
> +Since Linux 7.0 the kernel provides a mechanism to redirect demultiplex
> +handlers through irq_work if their affinity mask does not contain the CPU
> +on which the demultiplex handler runs.
> +
> +That has a few implications how interrupts which feed into into the
> +multiplexer have to be treated because contrary to local execution the
> +redirected interrupts run asynchronously.
> +
> +The redirection enabled handling has this flow starting in the demultiplex
> +handler::
> +
> +	active = readl(d->cause_reg);
> +	...
> +	for_each_set_bit(bit, active, ....) {

s/active/&active/

> +		generic_handle_demux_domain_irq(d->domain, bit)
> +		   ...
> +		   if (demux_redirect_remote(desc))
> +		   	return;
> +	           handle_irq_desc(desc);
. . .
