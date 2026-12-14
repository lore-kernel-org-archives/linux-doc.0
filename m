Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234567;
	b=QX+6vFToyEskjWltFB1XpRK4Pif467uqor71NW21Ewp217VATiQBV2Q27zEmpVLlSaxN
	 ne5LXDvOriYDr6Of/JrIXK1TOzvLjFzEH3K8sWTXFIIID8kOt3X/zDUK3Q1nOq3I36fbV
	 EfF4pCiOhLB8hIjE+hRc1WPF5Rt2V1RXRCN68Y5F39keDl91yukboHQjAOH7jmALywGyF
	 KgCMRe0gq5Q4eNRIN4AEoWTxRFw3ojvvS5ed7D8yOJhh6riJnvA9nrE4/RzWl6W+0nsv4
	 NBdmSKytsyNMgJBt5cKeazLkYEpOcfsyevLOSGcHoupOz/yfOr9Btf3pJJs2Ih2vJIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
	b=VY7ullbJ5foQYDhPjS+goBHdyQ522VicEh7k/BW1LN7YvT6gXXf8BxUP7OMQzW6fHI4q
	 F1B99n/xa4nTDQFSJxfjI4xUOkKZr9zWK9IlepRHAlLW7AbYGYdpM0QJmFy1gSIv4XPwc
	 u1145MFlpjandMtcX6kiP5bkAtpg96DabkdtFtFrRG9bQJPmg5OtCAc4JIX7ycG3n88rR
	 EnFUvX3IaqWb0k/MXGQ7kZ5D5OdbNTP3Gqb6/5VLj8bMGTVyAG9O+A/+5MLIvibjjMiwN
	 SL71SndsEHGXTnltzcs8SJYlBETnTIHL533ZZdac1YDeaoQAgPi8SekuIueQYQeeUSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E29606A336
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E29606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+L0g7Un
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso451881066b.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 23:49:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234565; cv=none;
        d=google.com; s=arc-20260327;
        b=Xj1Ga88/ync8ovBvqZSSwDe/gmSszZtcuK2GTirqjKivkTO+adH2FLMkYKZiAJimK7
         ylAPLyzsMw+p1d9ZT69foB53mPx3rygPNllunK/8ucnyH5q/Oh/3q54CBd7TT3ybomRR
         pzeOW+Z/WO5DsLNhFSSM/FSIpkQIinsP/aWlJJ0bVnWq4qKTue0cVtSTxZoO2Qiu16sd
         jLDTKx8NvYMYNGhzCgqsA0NmyG2ElsvZwURgz/rk4gYiCVPaUDZDhlAm4K8xu5KrkbqR
         5JHq1qM/JO8czVJrMkkn5r/5v8JC5SaUSwe4yJDABwYe96F46wuRKG7p1D/i4ORG2xHy
         vXCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        fh=96RqkC6CA96n3Cv6mR8Xbi0B735BeTSR71mTNSnYtDE=;
        b=VchqRh8iC1MswSp4ATHv0oaqX7t4fOFHj19d0HJgJXqESt1M8w+4U3rv/JSyutJAcM
         eyoDX9PUNTkL9ArrIcmh9MhPkxjYyu0uQCzhdlgVtnuVci0mAuMMwgcStBiieiR9Iid2
         oLKaQfhhHkHtdJ6dWrlTaDTZew+yFqaZtackEvTnH5oranglYnrZYTXbW1uc10dw2LZQ
         azLmO28aICxOKoiPgCPlM0fQQcdUYVE83+Ok0pzqQ9umuPicKZgd3ODkMGgNVkvUzGuu
         60Cwzk2VutR+sjQP0oYm+Nso6SyQ0kGL2UjAcLA+skrbAEcV0Gubr6RmziWaQ+q5XzsL
         1MlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234565; x=1797839365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=s+L0g7UnpzTi4z7c1q6WtSMSoFFOe65Cp6f9k6ZmN7bxWsumnKUGaFf1fZhEkVtshV
         ggbFmHd9Y75aDvO3/zmbQmJs3niQYbpf8QAqyPu9JXsX8hjTQoe/mZAM4L34GI6Ad+/5
         3+xLqzh28k3gaEX4LL3F7kPT62qWs6M9odWJOpJR5gEBMkenainaI2ApEB+rt0f55iy3
         EYciGATfsAAQiB9oVEs0qaGWk1JwwF95bUOQ+vyfZn9MnXVORGigj/PwFrNVUhV5JiYf
         frtDrlEedqbs6XjaeR8CRaAskFqZTgz+QygrGnCnSIqWXyzdVQkWNdL7nusei/Uxsm6F
         tSOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234565; x=1797839365;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dtPT2IkqVmP5iL2kaRb7se79e/CihseKajt8/oXSo=;
        b=zYL/6J2H959Hb6j/9B9qXXyn90uf9sL6sR3H+OYAPKx7O3n6PqMKpNIzOCLPjo1zyd
         4Y3Aj6coHjmw6fHNM3PUlhd5nYOzd283OgWm4un1FL1uTW0KwCvKGXUAc5/AJQcHZcWT
         nrQXGezYwoNBvZvbeaVUW+YG15EHkcQFu+8Yt1HCb8v5sio577z6G5NaGK2cdWwpks4Z
         fq2HJ5NMswY7LTrKwo62X59SRHQmCkO6UVNvHOWRMgeRag7IzI/c4vIuENOLRU3FN88j
         5Pzk7ymfzPOI26cy1C9GZ4jxnG4RjkZkFxEtc0tQF9kNbQ2PKnXCrQ9qINZD5JGWO1uE
         3H3A==
X-Forwarded-Encrypted: i=1; AL+hErHh6T9IkxwB3XbGtS9JXWzRrfMS2qcHA/Rsm5Hxu/fCAZ9SqEl2q1kJYin8rRbPmaI8UuyhHOhOWhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyV5xKEqMN+J6PtOgKB7HCeDnRsVfRD+7uLe5NZqTd3oOW3sAd
	wOZFyWn2CW8oE5kQXCMM4A3fF7RoOTH/eUvNpQMVhOly6NiAVb59ERdocFQPebQmx2tbJaFqH/W
	8gQ+VmMrefXFP1cuYJ9RQNUX0cMWJHjRYiBxr
X-Gm-Gg: AZFdTZeDK+g8cnUAzvSAybERlmwkmx9EJ4upAgbjb7ZNHvOGLfsg3f0br/o6fBMkBC2
	JXNxYvDwivMgU56vLalh1ENMTpl89uhG27k/sqOYL72utzhCsNKwGJjwebnmRCXHTFI4HhFEtBn
	SncBmIqqTCXVkY9G3+Y4Mj0Cio1jLuownlOEZoU//r9J9MZpawL4UM1rpj8qxNcEnyJt9wwkHP6
	cZL4epMm7Z6E04ME85fsjskyNihEZd7Edpnm3w5BZzglZWY5QAoMd0hLs5m8UZdk5RZB10jZ+Qs
	i4yn7HFILYqGzN+rNaJB9Py/Dtp8bwJYNHeqAkgHYiD3v2Y/3teyeoY7FE68OnBE+m0ULwTtWWw
	NhOX3SrRqVpJCjNeaSt0oX9Gm2uqcWwglAOK7Hxq2u0En+u7sGr0slruZn/VSQRQjvO2YlA==
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr415367166b.26.1797234564677; Sun, 13 Dec 2026
 23:49:24 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-marvel-pal-rendezvous-fix-v2-0-3d848b6ea719@gmail.com> <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
In-Reply-To: <20261213-marvel-pal-rendezvous-fix-v2-2-3d848b6ea719@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 14 Dec 2026 08:49:14 +0100
X-Gm-Features: Aa3M54oqTKsy1IrcC84rfSd_Jr93ISgfI6dwfqV_M0mFI6EiYKGbEigcSDGOvEw
Message-ID: <CA+=Fv5SvFURYNbnKD_F-0X23ofRgS=nTEp511sMhU-bfAiTX+Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] alpha: marvel: keep the console's periodic IO7 reads
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Mon, Dec 14, 2026 at 2:28=E2=80=AFAM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> With the console rendezvous flag at physical 0x140 set, the primary CPU's
> UNIX PALcode does more on each 128th interval-timer tick than release the
> parked CPUs. Before sending RBOX_IREQ<23>, it walks the console's
> galaxy_iop_mask (the EV7s with an IO7 attached), and for each one it
> executes mb and reads POx_SCRATCH on ports 0-3, discarding the values. A
> final mb follows. Clearing the flag to avoid the rendezvous deadlock stop=
s
> these reads as well.
>
> Nothing in the console, the PALcode or Tru64 says why it does them, and
> they change no IO7 state. Do the same reads from a timer pinned to the
> console's primary CPU (physical 0x100) every HZ / 8 jiffies, which is 128
> ticks at HZ=3D1024.
>
> Start the timer on every SMP Marvel boot, not only when Linux found the
> flag set and cleared it. The console does not set the flag again on a
> warm boot, so after shutdown -h and a boot from the SRM prompt the flag
> is already clear and the PALcode does no reads either. Linux cannot tell
> that case from a console that never set the flag, and the reads are
> harmless, so it does them in both.
>
> marvel_io7_poke=3D0 on the command line leaves the reads off. Writing 0 t=
o
> /sys/module/kernel/parameters/marvel_io7_poke at run time stops them
> without removing the timer.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt | 10 ++++
>  arch/alpha/kernel/core_marvel.c                 | 69 +++++++++++++++++++=
++++++
>  2 files changed, 79 insertions(+)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 0b3c140babd9..aab913e0e9dd 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3773,6 +3773,16 @@ Kernel parameters
>                         different yeeloong laptops.
>                         Example: machtype=3Dlemote-yeeloong-2f-7inch
>
> +       marvel_io7_poke=3D
> +                       [ALPHA,SMP] On Marvel, do the console's periodic
> +                       POx_SCRATCH reads of each IO7 from a timer on the
> +                       console's primary CPU. The PALcode does these rea=
ds
> +                       only while the console's CPU rendezvous flag is s=
et,
> +                       and Linux clears the flag at boot. Default is 1; =
0
> +                       disables the timer.
> +                       The parameter can also be changed at run time, bu=
t
> +                       setting it to 1 has no effect if it was 0 at boot=
.
> +
>         maxcpus=3D        [SMP,EARLY] Maximum number of processors that a=
n SMP kernel
>                         will bring up during bootup.  maxcpus=3Dn : n >=
=3D 0 limits
>                         the kernel to bring up 'n' processors. Surely aft=
er
> diff --git a/arch/alpha/kernel/core_marvel.c b/arch/alpha/kernel/core_mar=
vel.c
> index f534de843bb6..33157324125a 100644
> --- a/arch/alpha/kernel/core_marvel.c
> +++ b/arch/alpha/kernel/core_marvel.c
> @@ -1188,3 +1188,72 @@ static int __init marvel_env_init(void)
>                                                                -1, NULL, =
0));
>  }
>  device_initcall(marvel_env_init);
> +
> +#ifdef CONFIG_SMP
> +/*
> + * With the flag set, the primary's PALcode also reads POx_SCRATCH on ev=
ery
> + * IO7 port on each 128th tick. The reason is unknown. Clearing the flag
> + * stops the reads, so do them from a timer on the same CPU at the same
> + * rate, unless marvel_io7_poke=3D0.
> + *
> + * Start the timer whether or not this boot found the flag set. A warm b=
oot
> + * after Linux cleared it finds it clear, and the PALcode does no reads =
then
> + * either. Reading POx_SCRATCH changes no IO7 state, so doing the reads =
on a
> + * machine whose console never set the flag costs only the timer.
> + */
> +static bool marvel_io7_poke =3D true;
> +core_param(marvel_io7_poke, marvel_io7_poke, bool, 0644);
> +
> +#define MARVEL_CONSOLE_PRIMARY         0x100UL
> +#define MARVEL_IO7_POKE_INTERVAL       (HZ / 8)        /* 128 ticks at H=
Z=3D1024 */
> +
> +static struct timer_list marvel_io7_poke_timer;
> +
> +static void marvel_io7_poke_fn(struct timer_list *t)
> +{
> +       struct io7 *io7;
> +       int port;
> +
> +       if (READ_ONCE(marvel_io7_poke)) {
> +               /* Same sequence as the PALcode: mb, the port reads, mb. =
*/
> +               for (io7 =3D NULL; (io7 =3D marvel_next_io7(io7)) !=3D NU=
LL; ) {
> +                       mb();   /* order earlier stores before the reads =
*/
> +                       for (port =3D 0; port < IO7_NUM_PORTS; port++) {
> +                               io7_ioport_csrs *csrs =3D IO7_CSRS_KERN(i=
o7->pe, port);
> +
> +                               (void)csrs->POx_SCRATCH.csr;
> +                       }
> +               }
> +               mb();   /* complete the reads */
> +       }
> +       mod_timer(t, jiffies + MARVEL_IO7_POKE_INTERVAL);
> +}
> +
> +static void __init marvel_start_io7_poke(void)
> +{
> +       unsigned long primary;
> +
> +       if (!marvel_io7_poke) {
> +               pr_info("marvel: not doing the console's periodic IO7 rea=
ds\n");
> +               return;
> +       }
> +
> +       primary =3D READ_ONCE(*(unsigned long *)phys_to_virt(MARVEL_CONSO=
LE_PRIMARY));
> +       if (primary >=3D nr_cpu_ids || !cpu_online(primary))
> +               primary =3D smp_processor_id();
> +
> +       pr_info("marvel: doing the console's periodic IO7 reads on CPU %l=
u\n",
> +               primary);
> +       timer_setup(&marvel_io7_poke_timer, marvel_io7_poke_fn, TIMER_PIN=
NED);
> +       marvel_io7_poke_timer.expires =3D jiffies + MARVEL_IO7_POKE_INTER=
VAL;
> +       add_timer_on(&marvel_io7_poke_timer, primary);
> +}
> +
> +static int __init marvel_io7_poke_init(void)
> +{
> +       if (alpha_mv.init_arch =3D=3D marvel_init_arch)
> +               marvel_start_io7_poke();
> +       return 0;
> +}
> +late_initcall(marvel_io7_poke_init);
> +#endif
>
> --
> 2.56.1
>

The additional explanation of the console base addresses my concerns
from v1. The early initialization also avoids the race associated
with clearing the flag after the secondary CPUs have started.

Looks good to me.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
