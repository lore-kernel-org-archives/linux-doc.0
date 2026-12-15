Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325042;
	b=gflJsG3aXeIHhZ4/vl0tDekOB2C9MxRE8qEEHp4ffZkr7wWPZt2W+R4msO6wBfF1AA1b
	 hnM3GMKv82rJilzP/UhoPXRhCxfaT/3XznYMzGmr6F8Tr+mgkCaUb8R1XXCnRH1nq1us8
	 30AXF+hg+4upl6vx8YTtzmlWJZyHCG8+oHCjXUtE32WijQfxhhO5DcC79Do9I46jMuyyl
	 HysXuJC3jNAx01NWkpUWKxX1jhl9KBHBLDsmtt5i/ZmOQBOs2WFf3IzltFVQKCsORJIEj
	 vKEVwxKAXn7wxnkfnZcvr3Z/MDDQNNFIlhcXKzBeqjLlK1cDsIJ9QijCGIeoaQGphng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
	b=CwYRRczmknopbyCtMh56RyOpnkHTJJph466xK2wRoM2+IZ9E1VBZKUcGGDUdljlAMewj
	 5O21cs5LfTi7ze79l8x/rxg/59HH2SsNz3QuLHAexWI4vYCxSvtsNy3N5SzzYX4xCmGbN
	 B9H4mE1KAL9RQn9rYcWdHLWl7hbqXy7THjQotLKjh1Ml90wPWlw3NHab/hqHzuEArL4bO
	 XdRGiQWrt0bdwWVWer5TZ+fempUK8jsCi/VKU2Ipd797lf/PoBO2FObOhSmEpuSD8ym3a
	 9jaDRevkaF94xj9fpAOGYGuYiYWgrc1TMjlgPiyszyS/0sL+daxUrAjugSLh8VKyJeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OkYAkWrh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1F2606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OkYAkWrh
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527383d51eso83899866b.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797325040; cv=none;
        d=google.com; s=arc-20260327;
        b=rjkE0/PQgZjJgLXCL8+dJHtMS6hO2m6aHXYCp/Haj6yAbTUZsIX31rP6XQZJARZBhl
         W9822fAfrcmZX9FxtiPm3BwXoTjt09jJQCi17Y+L3ayAS5v+gIghXU53h5CiOhOS9MzQ
         GumlJlvVa/sEStWR2BCehNphIf9OAk4N9SngvHsoWGMm0wPvZmQPqj+WNrJ5kViENvrO
         8gPV55C53k3K4JBP/5sqCYzCZNXfjGcdXHqgK1Z7s4fJZm9M0iU01Bhlbn/GCWSWlkRw
         7Kh55YZ0uVfHHxe42xQ0D/Zy9Wh2hWxkaB5YwtERrP3tG/X9d7lGij3nWSl9i9gCSiIS
         fA9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        fh=+ZuYedAkypUoEL0OjnIMmi5s/rLcSGVI15xDIyvoBmM=;
        b=UeuL7sMYs9umPM6Vv8ZpTogm7+OzQVwSXViiCbugi9HG5XFVmiE3pUFBfLwg8OKsrT
         K5P7NZfhmCD2mFPrXqDbYyavRbLk3LQsm0eKDuZo06naj023Hp7YUtJwOZ7JBjDGdUN8
         SW+BACdGx1g93kB47E3kLdNGpYPo8S07y6neW8oj0lQda7vRRP07RfPEkO6LrfSqS1W/
         ZpWR51KjjArqGZMAMOQHqGYoJtxA0fPOBOOLFuAtp2JU8woB1EEmsw13e7YgPO1wpREu
         osH3enm3ShWXcitPTDxmO/7ABNGsZQyTxvnG7dsd0HqF6J5Xqh+iNY7h0E1hy57wou5A
         eR9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797325040; x=1797929840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=OkYAkWrhWfgI3E0WnpkMojN6uFIeulfKi9CvZdLJLCfeP6b/l8VMehgbXFVaU5eDG2
         DLU0uq5Mu/ixiPo0jVrLPMgfnQ4QYXz506+1VR3X7PyR3sqRe0r+bu0PB6fwR2HhE8UJ
         fA3CWYjoDM9C3Do7W9gMvmRoMwFOImUOStARlVxo4/qOwYwyHhCC8EWWu0UbGY4NhAo4
         8y2UepcRRXF523D397kclKFu9O/bR8mTcSbTAXGw+ZfAWqlR2t1B/jYz1NiBGrK3/zk+
         n4FGd25NoTkz597AIjoGJun6CMyWQ5RA/BEeNl2IZyg6T8WRbDsthr4dd9f2Yr/e2vfw
         N7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325040; x=1797929840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySXAfrBXa1cZq/3886ima8XVkkbFE0JJB4Czt5AXks8=;
        b=DRREnxqoOZFkD9kQYXPIV06aUMYqKfeRdKBuk4+EiQJwVn9xs4hJr6WcSyKdQfd1Bl
         aXMSOumeusBywsRyBsgB0GUVtDDLTs2SxsYiCH2OUWz58bdqcw2UZJEx9Ak1s68waoaX
         UCHSzVPNBkBDa+YIQtYuOGN3whq5fFovWnhXv02YoNlHRPYfLf6YQJnzHhweGFtfv676
         3W4cUVHma+c7STdqW3OOXVJuimtxwYztHhjgn02r54AW+CdQPCsVZ1LEln1XlkcF/oJ6
         /uvyNGWeHEf8FP7iqQLktTXkitSDpxkk9BjCN1P7DpYfhDm7gZ2TXl/TTV/TLvM1Jp+6
         5W7A==
X-Forwarded-Encrypted: i=1; AL+hErH1RMUCLK0Ec/Gfjpgm7N/KedvPkKXRPqQ2sG9P2n2lJLewZ8cdaNrNaHvVHClL+AhlLQvRE7Edd9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uhD9XZnD9CO8OgpJEJYJWW61bhpreGno7w/JlrV0v2aLNmoJE
	1yGUoxs33fDxGlapUynL7oiubJPe2ZhONPL+NaTtdJcYDyDFd5TuHIG1z0mETfm1JmOhcO/v7RX
	8G7bXq5IOL/xxgqGFREe012A9fJLZVAiAz7Dl6JETAg==
X-Gm-Gg: AZFdTZcsNnzfdg4Ja+JiH3GvLG3/+GlVr8kAALTMwsJZ+cQiE88kgCX1lySOyNL3itP
	zABwrGDW0YDCPkMvDCprpXxT0kJZGOoeSGNUMqodUlsXzZjGTgPYZlnGURbn+/exvXfS1Nka9Qe
	ERDrI13yTlXh91BVST0uBjKzZoEaNwQMqKsdOwkYjsQwG+EtHTOy6HOxFbsXI5pSA11coeTDf0L
	MsEREJRV395UWO1ttR6IBuo3OBXHNgUHegrhzLNpnCrAFMbMufik64K80pnAhTvVswIZA5YrxA3
	mStN91tr+y/gP5VxYL2nXxZ8JRqvXniJayY2UMFqIc9m1KPmwHTo3/7dEVmaY4A2wbhxIZiINsV
	vpkBGqN8KenjjpvdZzuLfjMLmgTCGCsWsWwt9vAjDkzilqbgsUhxnx3Y1CWftmvmXiYUaxeDlzq
	i+QjcLqlE9FLZlqNQ=
X-Received: by 2002:a17:907:1303:b0:c56:2d8b:e701 with SMTP id
 a640c23a62f3a-c564b36c697mr80814566b.9.1797325040348; Tue, 15 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net> <ayBEa72RIKTqoOkb@ashevche-desk.local>
In-Reply-To: <ayBEa72RIKTqoOkb@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 12:57:11 +0400
X-Gm-Features: Aa3M54pSRsm7zzKQmen97xQj9L1hMr-PqSs_2VKBof7YyLs5fxRBQgn51xAtilg
Message-ID: <CAKTNdwFtBM5h9kO0SR4qmAeeS1g9_+VWAuMsrKT6vAPOt5tEWQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines
 after their handlers
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:33=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Dec 14, 2026 at 07:09:31PM +0400, Alexey Charkov wrote:
> > The expanders only interrupt when an input changes, so a level-triggere=
d
> > line still active after its handler raises no new interrupt, and sits
> > unnoticed until another input changes. A FUSB302 behind a TCA6416 that
> > handles its interrupt in the IRQ thread stops getting interrupts within
> > seconds of a burst of USB PD messages.
> >
> > Rescan the inputs from the handler while a handled level-triggered line
> > stays enabled, as a level-sensitive interrupt controller would raise it
> > again. Stop once the expander's own interrupt is disabled, as
> > disable_irq() waits for the handler, and rescan on resume instead.
>
> > +             scoped_guard(mutex, &chip->i2c_lock)
> > +                     ret =3D pca953x_irq_pending(chip, pending);
> > +             if (!ret)
> > +                     break;
>
> This tempts to get some issues in the future as it's fragile against movi=
ng the
> piece inside the scoped_guard(). The better approach is to have a wrapper=
 that
> issues guard()() and calls pca953x_irq_pending.

Sure, can do that - thanks for the pointer!

> ...
>
> > +                     /* Unbinding frees the descriptor under RCU */
> > +                     guard(rcu)();
>
> Oh, this looks like a hack.

I had to take Sashiko's word on this, as RCU is black magic to me.
Having to do this in a driver, though, _might_ be pointing at some gap
in the core. I'm happy to dig deeper into this, but that will probably
take a while, as I've never dealt with RCU before.

> > +                     d =3D irq_get_irq_data(nested_irq);
> > +                     if (d && !irqd_irq_disabled(d))
> > +                             rescan =3D true;
> >               }
>
> ...
>
> So, do I understand correctly that the same issue is basically for any I=
=C2=B2C
> expander that emulates level triggered interrupts?

Yes, I think so. The expander only reacts to input changes, so it
doesn't natively keep its interrupt output asserted for a
level-triggered input, as a "proper" level sensitive interrupt
controller would. Add on top the sleeping I2C bus, which forces
threaded interrupt handlers for the expander itself, and the level
emulation then can no longer enjoy the benefits of a hard interrupt
context which would have kept a lot of things out of the way. Thus the
rescan inside the handler itself, and early drop-out on a consumer
disable_irq() call to avoid it spinning while the handler rechecks
inputs it had just been told to disable.

Best regards,
Alexey
