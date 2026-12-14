Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236423;
	b=aOaYHHf16v3g7PF49BiZGICPlUIT0dXhN92LX8SnyAcFbxxrR2mss4+RWCkDB8bOZK98
	 SrrUJkV/m38ZleU4ZXGVU98if09FvB92b03PEOEUa4qW1V87tWQWKbQ2zl84BZwW+d0m+
	 Ijth8fPeTMvUGhnzKAfcqDJt8kIGqDFj0NnEdAyOFRxYACVG/mDx3QFW1frQC10jBqa25
	 82DJe9lfgh/1T0LejyKJrmaYA4AvphIakodYGHR6ngtkmhZYF3VCcN96XDhyHJWPXhUue
	 xi5eF+lK65k7a6cNywmXAmqLk8FnJy5/B4B9HMgca2fjAhwNctLFZtsMZPCJz+TgxJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
	b=u+dWbl+8DcYX4usWgeo5anPUCfod65GD3D//nAEiFcr+DXQNDUftJ4QQCAYtrAQN2aPT
	 22DH/MJuSdg+0k6syJaFfKkNo4kh2Mpcp0554k6NxZyXBK8r/efqcVP2j5bCjZsFRvWNZ
	 atph9YQm/nCt4B1ipB/sY2RqvToDDOyykljtT8wNbTUdqkkYlbGsBnTieR6dvpd2p5VA2
	 7N3OzB+ENK3mXAH1Z8nWh37J/r3rpifKMhAqh57bNKBYTEykSk5W/xYR8dQDAH+2wYdX+
	 eHgYnryZgVSFQZ+I1OOGAv9mZ93J0yC09Jmmm59XKDA6y9oBxX3InXCh4Xyh/W+NMHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F95606A329
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 08:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F95606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qys94Bpp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so507897866b.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 00:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236422; cv=none;
        d=google.com; s=arc-20260327;
        b=cfVKQhgQbqWzzD8r0g5s3Qd5OzOEHa47bP3DZk5yQWOCnbS+NwUqy09rloiZfeFAx4
         nmsJ1InpU4f67FndVbP8HoWPUdurbey83rtCnUll7KDGIT9WSwllHmZMVzSF6fRqZvio
         Wz0oU76CEhLPP7NE+r3QynJo1lD46AmZBh5otdD4TxxCbazPmuPgAfkAgRF+Ec6/J4xq
         hAp79b1wORuUF3nj3t3X3A+TF4fE0LIG5pZ6IWOd3mHntrN42sbQnnAoii+EHMLTeGny
         5ZY8Js3Om1ygDjzkA36biIQ2Gfg/N2dLET4DD4x62Gs/XgoML4xEVwW0utsgcVI4r8JL
         xt3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        fh=dtzuXeNzkfMf+CC5SdENvM6W91eXun40BDx0zy3XAVg=;
        b=CR2n8LZGoT+EXL7Rl+99fY0RJoywiSSdjGqeLKSMNar3cmNGKxu0RpLtf1Z8uLy33/
         FLg6HvEaObhXq8iezFkHdBooa6Mqc08jb+iAmA3zWY/1TkBYFn0ZD7WMonHOCuClGiWf
         JPdY78gaD9MtNyDel4MpH2EcYoa/hb7ZOFuBxZAzAX3WryXPNmHUShTrXW0yAwIgAYJk
         fK7/xOa+camj+bqlYxLfKGBPbRb+Q5JDeF9W5EnXQokjQ8ZxrcGuagqz3MrBx+Fj7ySQ
         nMXC+NCmxeDo5PJnIfwRrxHuBCYFl9IYnKhrKOU5T4n7UoGkhiKTMSYqpUYx6Bg1lOal
         edfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236422; x=1797841222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=Qys94BppGEMmP87CgjjSM28ulGw1j/j7X5eQmbNmhemFNm4XdAXfcMvg6NYa2ZFHBJ
         DLHV/1lb3zE2GFaHxbnowZHS3Zg0f6NeP98WOJCrxpRjp9HrXMIOTplAeCbgjUihYXoC
         cYjheiJRYiDDsaFkn7oTEtlV99x0hODOxT0Tqcg7ENPTooIiKxP9rf8fMwdjk7gshKEy
         ezBiq+xnUmpC7L1b5i2slnlscx+nxy2eSEaHZDVSsyXvVGZkTZFueLDYDY+vYdMpatua
         e1RQ+RGVgpxEo3TMUMMGxGSFiU8NsQw3z9k4I4j6JhnCf3BF2LbvheXP0l6JmRIAwFh3
         amfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236422; x=1797841222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uygSItDMfysgDjknkV2EoTsnfrpuc06gtWF7hiyd6Tg=;
        b=SkSHFVE3J8NMh5GvFjU5bopsyn38yBpvFi1638yJVFwplKkoEz17BDQytIz2XsLEJr
         qpE1gg2wMHADVGmxH4NiJxpKHQm/m4yIOY7PIgguxRghRHuBigPHecvByoc5WBpnSwd7
         mktzmKy40lQYMLq+hHzVyOc3vqtYxJW7OLJjHp4shNKLhImDfpdP2LGGKHIsJFOu7+ur
         K+vKzGYyK+4isJLnI55jbCdoPjTkmOKHU8KGwjwTkVJjOzQ5nyC6czmTpv6+qi/Flsjl
         EwVwuhfUeVcR/gGhututItEhkB29X3fRPjYfNLbOuAiK+RaTHIY5zSFTEdQ1UoaLBah+
         805Q==
X-Forwarded-Encrypted: i=1; AL+hErGC1u89lCMhPe1RezTCPSHRSws7CGYY7ww0FFIoDe0PKsFc3UTiuRmVHy3n3AeCb0bmjrPgV3tgv5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v6bjyVJKsT9+nOQfM4usHwDIE0xIlLxRM8QkYS+MzWm2CrdQF
	AxqWxtSI+wh52toBVJD50vIeCXkDkxah4U2uRL8CBE0IwoZkXgVR74/ySuSYcNybplinOTCZsgm
	Zdvwi/g010Y8JdRsJQZiNs8cTc7hzvPs=
X-Gm-Gg: AZFdTZcQJOgygRLPFEgO7cZL5XRHhD1ic7TJICxBvssVe76cBdYTsLs3M3nIwFkd0N+
	DaUXCG81+S1b2lo0DbGRS7x+TatyW8/rcvnDyolQFv0RMCMMVfwMWYUtxc0zeO/v2vmUEu6fOZl
	5JZHA2jJDHNBN2zvu+RIXnFRApM/pAlSQZ0Ism2Fr6pOo1BdsN49jMedj4TwFGtlFaYIhxQWNCR
	UU3b/OnQmso7xpMBaFYkrOPvPFvS5Mq3GIELLaQeX+e8AJXt+yiCheSyhEu9SEjWphcUP3eru1O
	GKGa0My7zIst/i7WOMNFP66rotvXXGgmNa4snQFGCuBs41/boHvGAj/q+5pFwLMvCQXPdIVMCUN
	1Hb58uHWN7VVud97kbwNZQwthM8lySAhowZLCoUeewsZvAwkbji6sEQwfmJ2xpUuiJf8D5A==
X-Received: by 2002:a17:907:2d29:b0:c51:5f6:cf70 with SMTP id
 a640c23a62f3a-c55ed8d892bmr406931966b.1.1797236421798; Mon, 14 Dec 2026
 00:20:21 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-1-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 09:20:10 +0100
X-Gm-Features: Aa3M54pmFdceLBPclCUg_6wMn_uOg4DxcKz9xzfx2rXMYEhmTYLhI25bBt1F_sM
Message-ID: <CA+=Fv5SUVjsUo2BSbJOGzW05kwgzwT__wEgSCE9xzF=H1GFtsA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] alpha: marvel: clear the console CPU rendezvous flag
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,


On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> The SRM console leaves a CPU rendezvous flag set in its shared area at
> physical 0x140 when it boots the OS. While it is set, the UNIX PALcode's
> interval timer handler checks it every 128 ticks: the primary CPU (the
> one named at physical 0x100) sends RBOX_INT<23> to the other CPUs in the
> console's bitmap, and every other CPU acknowledges RBOX_INT<23> and then
> spins in PALcode until RBOX_INT<22> (HALT) or <23> is set again.
>
> So a secondary CPU stops at an arbitrary instruction on its own 128th
> tick, until the primary's 128th tick releases it. On an ES47 the two
> ticks are about 1 ms apart, once every 129 ms. If the primary is
> meanwhile spinning with interrupts disabled on something the parked CPU
> holds, it never takes that tick and both CPUs hang for good. The parked
> CPU ignores the CMM's HALT, no machine check is logged, and the CMM
> eventually reports "EV7 n ... needs to be reset". A parent reaping
> CLONE_VM children with wait4() on both CPUs of an ES47 reliably gets
> there: one CPU parks inside wait4's tasklist_lock read section while the
> other spins in write_lock_irq(&tasklist_lock) from release_task(),
> exit_notify() or copy_process().
>
> The console's show_version() sets the flag during power-on
> initialization to
>
>         !!(vg_controllers || mc_controllers || datafire_found)
>
> that is, when it found a graphics controller, a Memory Channel adapter
> or a Digi DataFire SYNC 2000 card (PCI IDs 114f:0021 and 114f:0022).
> There is no test of the OS type, and machines without one of those
> devices never have the flag set. The ES47 used here has a Radeon 7500 on
> AGP (1002:5157, subsystem 1002:013a), which the console's probe table
> counts in vg_controllers.
>
> Clear the flag from marvel_init_arch(), before the interval timer
> starts. No CPU can be parked yet, so there is nothing to release. Only
> SMP kernels need it.
>
> The console computes the flag only during power-on initialization, so
> once it has been cleared, halting to SRM and booting again starts both
> CPUs with it still clear.
>
> With the flag cleared this way, an ES47 ran the workload above for 30
> minutes on both CPUs. Without it, the same machine hangs within about
> 30 seconds, and writing 1 back to 0x140 on a running machine wedges it
> again.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/core_marvel.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index d2e1e45cdf1e..f534de843bb6 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -444,11 +444,46 @@ marvel_specify_io7(char *str)
>  }
>  __setup("io7=3D", marvel_specify_io7);
>
> +/*
> + * The console leaves a CPU rendezvous flag at offset 0x140 in its share=
d
> + * area. While it is set, the PALcode parks every secondary CPU at an
> + * arbitrary instruction on its 128th interval-timer tick, until the pri=
mary's
> + * own 128th tick. Clear it before the timer starts, when no CPU can be =
parked
> + * yet.
> + *
> + * The PALcode finds the area through a base address at offset 0x1a8 of =
its
> + * per-CPU scratch area, which Linux cannot read. The UNIX PALcode never
> + * writes that slot, so the console sets it. Console V7.3 on an ES47 set=
s it
> + * to 0, so the area starts at physical 0, and the other fields read the=
re
> + * (the primary CPU ID at 0x100, the CPU bitmap offset at 0x130) agree.
> + */
> +#define MARVEL_CONSOLE_RENDEZVOUS      0x140UL
> +
> +static void __init
> +marvel_clear_console_rendezvous(void)
> +{
> +       unsigned long *flag =3D phys_to_virt(MARVEL_CONSOLE_RENDEZVOUS);
> +       unsigned long old;
> +
> +       if (!IS_ENABLED(CONFIG_SMP))
> +               return;
> +
> +       old =3D READ_ONCE(*flag);
> +       if (!old)
> +               return;
> +
> +       pr_info("marvel: clearing console CPU rendezvous flag (%lx)\n", o=
ld);
> +       WRITE_ONCE(*flag, 0);
> +       mb();   /* the store reaches memory before the timer starts */
> +}
> +
>  void __init
>  marvel_init_arch(void)
>  {
>         struct io7 *io7;
>
> +       marvel_clear_console_rendezvous();
> +
>         /* With multiple PCI busses, we play with I/O as physical addrs. =
 */
>         ioport_resource.end =3D ~0UL;
>
>
> --
> 2.56.1
>

Thanks for the update, for this patch:

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
