Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005991;
	b=Uw9dd6sn4LfY07bKPSaek7oIx4rYpTIKqDeXH2VaEC04GrKlbGMFJvFR3FUgR9mxxr4T
	 KCnUPab4DMshNqTSlkgjzeXG2CStDTsyYuK4eUkpeEgulZa56B/YxS0G+hEs0sQ7wZknZ
	 Gg6rVEhaDxUEBnOEpxlQrY9RS+MjLzmIjmwqwGsYp3Pzpol86aolrWhI3Pk39vF51p3/8
	 Oa4aaHQvbjewZh9SsqETpLlAxP7T1DxCJWPXRDtsfU2yEKkNO4vVg/wnmaTvI/teJziPX
	 HapKe5OOE6On/KUNwcX+iW0c31TMPoa14p9jbkpTFqa+0HwopjNT9SHdoPJ1vw8UaWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
	b=c+3GowgNyWZDye/8Gxa9qhfH891NaoroM2b7L74W2iIDLzu1nz4wvfF5SYl9Q9rXEBil
	 YMteHuBbgw2QlwGh35fyrZKfTZPvNQ0Y7S1CWzGkedGgbtG5tLD76HF9pcskDttTEIrGW
	 ucIxHwcGzoFJeK37xGgZvx3ThjNrqAbUNEmom7mEGJo0+ErJZc15zSI545+yf+jPVCkW/
	 mhVuQiu4vtUY2kEGNLESw6Updsp17/tS1LKUozrVEBkiNHEmgflsWsSqNt4Wpx4GeYzQG
	 sNy1AXwTX/7MW1Si4eM9F842S7CHJqTgVD+eaUFn3nhhgxNanmi8+1K20pUJIYrVjnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F0C606A331
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 16:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F0C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5578d07096so132926066b.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005989; cv=none;
        d=google.com; s=arc-20260327;
        b=UH/sHB8tCBum04FZGV63eLfiPQMDgaqjiO7Un7lT5DYfUIOtzeddbA/eTZtNGCsDBL
         eDCXfmdDeGLV3saPRPAnjF8aqKEb8PonrcO2+Yf2hsAflibYQ5AbDhY/HBveVmgEhOfs
         Lufyu3r2e1cp8/Pbn9aIzi4ianJzDSAEi4sgnx/hRCz4T4Yw1g881K9sdZwNg78qm2z6
         8aBe9Rxc8syFDL505py/7o99FVcG1qZqtHPLLnQ3NwyduyyMURqEhYx8JBvCmegaU37r
         eHP3AvBILqadTxRFr+LdLwnLsalvzEXZBBG3vvu2BUFI349wYKSTHCzH5SGLkKwJLbe0
         ynBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        fh=nEHzOWNAjL9QHUDEBqXFxKd2/1LGGa1Y4TGbNlkchiQ=;
        b=cIxnS5vID+T+qy61PbIQzERLebf4gwwbYKyBfENPcznWcVGnYoMf4WYH/vUjILeedf
         cf7DzHJV/FYMO0Pc5mZNZVOilrNmiO5Ksrr9IpgJMoFxHkNAlkod8JskmXmLv0w5m7tY
         48Dsfo8crEHTDndvifWYRciao1uyw761AoFWS5NsWbHUZYcisAwxcgF2q++ahJTrIcWR
         hw8VZzPMbyCT/XkQ5SvxpVrCIup/Z4qBmlFcyfJVD9Bt/MRlChf00E+6mjc3PDOQrORj
         UwejQp//y0eY16mkGH+FNnsOJufap0yYp+MDEOxr088hLULrxxgpmWhw8a1eB3tobPcz
         7oWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797005989; x=1797610789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=7NV7TvmAjyn2PsfKZnMGSE7f+XCDwrWqM+i0OLxF0wkBmRs1Y9QX5D50UXBiqgXYfR
         d6S7kP9gnol/CG+HYG1sX2gRTNo0pr8klmCPO07M0Ew3R/FgZE4dw7pEorgWXM8WPMXT
         BHhlxeJLn9u7pORv65s4xD0Aon0ceBqyCGJePiFHyr3e0/FBwCD/W8twFWgXPAXHMi9Q
         4FANbV0Si4f/yd6n3mXrOrFSnKx8KAj14NMPbtrNtXn6DqeB6jWe7pphDnJm3NhwNIn+
         /j1L/qz2N/kjKI6VnkIBJ9MMwWZVteOZGuSs7QTuxTzulaIzlV0cr2gBRKhweUCHL9RA
         wHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005989; x=1797610789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=Bf/aZ3Rqi5WHr1hs0iSSlqVGQ+1dGVYlFpA8DOikuO0eYAr2mbSxohpsU+vNO3fjqH
         O1oNpi6SbssQDuZiAONEy5qOMosVDWlx0uVMjxU1F0aaYkvJzVQ9KoUOGKBwFbjngrb0
         rsasTLxrAKPtbJ5GvBvAfOPg3VnVUcONJhE9ExzymFfdboFF2PTNPSSvWWBeyNoedDeQ
         hRf23FXUgu0A+wnHd+PJ/WZCeCReC6Dlc/uyv6gp1MSJ/IGlp1VVfXhnKTapJobU2Rg6
         +RSc1Xvd6ESmEj32KfYsAoXkcutqGdukkwHzJuLiccDu9WzwOGcALu3Nn9/yhaALJJac
         JTTw==
X-Forwarded-Encrypted: i=1; AL+hErHI31yI4CkO6ddSOTSP/ZrZCSOoYKTVoL82ZNg5n19B6OgwMLdoxP4Oq03orzIc2e4XfOO+O7GkYus=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw/mwmZNss4NuHWRAwz7fKn3ZSNQfVTFGGd4FsatRN5BvUVEdG
	+1JrRIcSzL3RydxtSn8yV5oEnOk5B9yenwycy5TL4FeMQn1rZXLEXlp8MvOw3r+191wEqVWIEic
	q9Rurb5WBs+7el0Rv+ON236CHRCC5XQBjr3wjL1xd/Q==
X-Gm-Gg: AZFdTZdLQUngj70U+l1nM8e1XVcJQE3GPatUOPAiNJZXJCiSncZ5PmSigFWZCu0fXrB
	3Q/znIwci2bGMqRC14WEwXPWoa1UivmTV3d2jnFVJRSEepqZPWgZZda2iBUd7KMHiEXuAcoK8Io
	RqOhDe6ryZkx3DnyM5DXMkSmK6ZeOrgtGALvUl5UazfByccua8tD8Fyquh6N232grZEDXexOaxs
	YDsPKdA4p9i0O57eCZn8jCmQA1SxeusAh/oBzswyUOAZN2JvGsyp48EdpkBVdA2yHIPI9BVTrVI
	xHEJ5F/YFBBB1iTHk/krChDd0TU+IeoVm5Y4JBU0JOVdQs2dphuJiHOAt/1yh44L211FZ+hpkcJ
	k9m8AZ3VHhP0Y5FvgHpNWAgQgXLtINf2ubbLuTA4GZHipqbd7INF1tHa8iETCHCiR909b4wllCq
	8b9J+ownjbw7hiDPY=
X-Received: by 2002:a17:907:da5:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c55d7b2995fmr155409166b.6.1797005989151; Fri, 11 Dec 2026
 08:19:49 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net> <axwReOHVfbXb35LH@ashevche-desk.local>
In-Reply-To: <axwReOHVfbXb35LH@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:19:37 +0400
X-Gm-Features: Aa3M54p2DdJr9ujpq37yvZFVTm12hytuJk10Em7Ok5C8KmljxakML1GNJuvho_0
Message-ID: <CAKTNdwGjdknqfip4ohvqSVuh0L0Xt9qLCm+9zWok4mAXuLpW8Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:06=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:32PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt before taking i2c_lock on suspend instead, and
> > enable it on resume only once the registers are synced, so that a faile=
d
> > sync leaves it disabled rather than disabling it again. It still stays
> > off for as long as the regmap is cache-only, and a still-asserted
> > interrupt cannot keep the thread spinning on unreadable inputs before a
> > failed resume disables it.
>
> ...
>
> > -     guard(mutex)(&chip->i2c_lock);
> > +     scoped_guard(mutex, &chip->i2c_lock) {
> > +             regcache_cache_only(chip->regmap, false);
> > +             regcache_mark_dirty(chip->regmap);
> > +             ret =3D pca953x_regcache_sync(chip);
> > +             if (!ret)
> > +                     ret =3D regcache_sync(chip->regmap);
> > +             if (ret) {
> > +                     regcache_cache_only(chip->regmap, true);
> > +                     return ret;
> > +             }
>
> So, this can be written in more traditional pattern

Indeed, this reads cleaner, thanks for the suggestion.

>                 ret =3D pca953x_regcache_sync(chip);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>
> First question: do we still need this since we don't call disable_irq()? =
Is it
> just to restore from previously marked dirty cache?

If context restoration failed, it means effectively the driver hasn't
taken over the registers yet, so GPIO accesses should still be in the
cache until the next resume succeeds and syncs them in the correct
order. It's not directly related to the IRQ itself, from what I can
tell - so yes, I believe we still need it.

>                         return ret;
>                 }
>                 ret =3D regcache_sync(chip->regmap);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>                         return ret;
>                 }
>
> And second, with this, better to split the whole body to a helper and cal=
l it
> here as
>
>         scoped_guard(mutex, &chip->i2c_lock) {
>                 // find the better name
>                 ret =3D pca953x_restore_regcache(chip);
>                 if (ret)
>                         return ret;
>         }

Will do, thanks.

> > +     }
>
> ...
>
> >  static void pca953x_save_context(struct pca953x_chip *chip)
> >  {
> > -     guard(mutex)(&chip->i2c_lock);
> > -
> >       /* Disable IRQ to prevent early triggering while regmap "cache on=
ly" is on */
> >       if (chip->client->irq > 0)
> >               disable_irq(chip->client->irq);
> > +
> > +     /* Only now: disable_irq() waits for the IRQ thread, which takes =
it */
>
> s/Only now/Lock now/

Ack

> > +     guard(mutex)(&chip->i2c_lock);
>
> + blank line here.

Ack

Thank you for your review!

Best regards,
Alexey
