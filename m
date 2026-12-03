Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292139;
	b=dKpAnLCrXhVTlRlG/eZwfFDE2krJnP5tB+ADlRas4fQO3D6RBnWK1QsSlcsQHwGXD37K
	 0mQtq+peNrdbvJ/PqivH0v9UB8MoAJtMcjDyZFZVZewtqJJK6Efo1GGFLBdvF0WO8k4m3
	 Y/Hs4ax6xEAfGIBniZaXPPaspdD+6OogeNiRO4zLqMpkJhRe9fKbhL9xeyKiBORXj8JLJ
	 wQDjBvodyOwWQtRiFEBdWCILq9798NNmFDG8+jD2ooR1DKZshMoBleoYA9MG+yzTZlUyL
	 m5UyiG9jB4ZMBd/BmynKExsaVGZUcNGfKQsB9ZXYFmsZojhKbp6YNgeds1ZoeFyOsHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
	b=JtldjM7ZaccgRYWtrsFXUYYQf1iJ90v3gSwVl3qAAA+x2NBZxW7n6ztyxNBezyHiS+rk
	 XtXPsNuho43jicnKULizXwqwbmNo1WSv4eoCLruncIkRnQIO7344rIOPXPhoZmd23euSQ
	 Pe6ChjF2m1pixnsqtE5F5w96dl3VYp33abkS1AIHn2dK6t9E6cS7PM9F8wd/yATXzxNJX
	 45KON+P30KRKm4AQrM7NETSI7FYHs3r5BnTWOaTUt5c4AbT5iR96MDp5rLk1zaN3v6gWT
	 u3WXYjzWQhk6UvO1jfgc4UWUazx1k6qbQQX0NqLAqnhJCUdjrjlLuQ6EszNHkLjhvvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E2C606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 10:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b190cdc9feso8398958b6e.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 02:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292138; cv=none;
        d=google.com; s=arc-20260327;
        b=Rr2wuQFs64y1/EznsEJBm7kPD6B7gkXSZzJlFXku6+uBtVaV0wIQgea3qUqR8gj2CD
         HrCEbvlJXOwo85mTS3NksDeooEk/7cgUwdHytLfWfJBZCjk+QAh0rleaxsNoJqTzmacI
         2bwPmSyi9MZ3gVJ0vEvFO6nIrcaACkQ0bgUMHfmGzdr7KKZ/usP5y12AcNoFUccNSuVV
         zCu2EiTtJfCIBWa9tvPTmzvU92ICe+meJnkQcYM6i3z2OO7TW2eXy7uT7kXTNu1R3eWW
         wdmQ9mLQa7d1h3SJWDJl2niKKB6+5q20qqAOfiON3yWlRqf78C2S99cgYpXGK91rbbmg
         H4Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        fh=K7F0j3xmUGLCbVj9vTWo0Dth7+u2XFnKSpoYNLOvpJ0=;
        b=KpsWByEmu1BeD7hndxWM1Va1uBRk+2u4i0ZjefDtraAapyzEQ1rPum9qZJcwQ5kQy5
         BqjbnNMofeFh0syI5vcNN2guE2zPIE2H90YBFuC36y+sJ/1Vp+SgHYEjblq8t8L5APBT
         Tuc5doAZe+cr6YTTFQcnB+2T6rtUfv2jbi1+5pWd+H6lBsA6QecnNiJb/I+owcOWCzG1
         DNNBTyVjBqVjS5w1+VYaYZssG2AYdA+n0Rw++rK7x0KDyoIOfYzVWAL5fh6PwM2cFzBF
         8mDvFKv8JFAvX5kEzAZ6S9J6dLxHzwAOnjxYvXX2pDQKixph8b94Llywk2JuqArPLKMd
         oRYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292138; x=1796896938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=NYmXFTCx8pax2HXRN/nqhB6cvDIFjUouJs2hsKcbhPSm3xFv4avhM+yqZ9BB8ds+xa
         GtBFynjoawgU8rNydvyCGhby6/Nxr5wXdvHe9DZs31cVU93vo+FuIfsXxVDssgQR5po6
         x3PUCMQwSQwPcN8aPrpkFzdlabFD235c2FQWNUAMFQMmvshVAHorEih9GEMlda+chGR5
         Mu63WvGr/FVlTUVqxt+Ps1edewOvCxLB6Nk84iHoN2hnVbEZs6292+98JRy5EslDqWPV
         L8uZIMHdNKta4PjM4QayLtXnwKKah/Fu/T6D3/d6OWjgBegjOevJKBoNwO0xrv9rPM9j
         ZLkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292138; x=1796896938;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=Odx584FIzoeu1qIWGqbUF8ic7SXVzfYfe1oiuz71CepuR/okXGbRKXc50zMc1qOMzs
         C8ypV1pE2m4n2Z4GPwcz4Q5kwNvuor6AGWBUSqizeKqmOA9XFibsyaKiNZzGwtgZW8za
         YNI4TJYJhs+H/g5NOXhA1tHtnwGVjC9FkslRONwr6vSzR23sqGNpapqDhirc2TflfO4n
         dtfYEGJbYy0SC0TBB3lJkjsSNT6zdPGXskcmNBvJR7EtQvf6LE5LCKN7GFqn+P65Txm0
         M41p7v2Wkr8X8ezK70rrvoJ8qVUho1gY1rJVthJxqgtH3PRCSXNjg4QTaupvvFWDO0yg
         WRrQ==
X-Forwarded-Encrypted: i=1; AL+hErE2bdKpPiXPyKVvkpV19vXi3jzI5ucUVCJxUbpMeHM5ToSgJB3g7dhI80/exqSAADIJ/xnL6GxzwUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P2P6qCYk8mWNd/QO6ujsmaQnvC0xI0MbripNYs8aQwGgGekGd
	Yg3SXS0OcqzPbKHZ3cGxu0jwbmJ3ytpSazqczctZywiZlbzNg9nE7xrNlNA2ohRiLGoKf4NufpX
	uL/ud5jxlwJqtGLBOMpZRrTe75FKuIU8=
X-Gm-Gg: AZFdTZfQD9VqefMy4xZQXUgsoPFCMMqmGHlishOuOTbM8xddbHJtWLkAfSK/tI9eSQ5
	1hEK29tjabiCaW8Mg4pW6yQnlbnqdP0N72cRjomTiAQNmSVkIm8UXeB0wmpK7aaS+bKr4DuG88V
	9Sz1ifQaYy1qopkzFoq4fHZzeWpet/rupaoHUtI8J6AJFCXEzLqSoysEq3a+/lfjzCHP/BB/3+b
	QxS2Oq43QnquGCbX4AZjC/O7UdZj3/ZqYn9b2nkC/kFUbDU50b2w+Hqb0SqWwjNj2CbcYQWe7wV
	8Sokk8XgeW6dQYJTjsM7qCSrH6XCx4mI/9I4/ySNyIBrej58hQce61cjU2CTt7eXDIlPvdu7mDp
	s8ZWFFJ+HKRwBs5/KocaQhCTOSLPMzXooNybt
X-Received: by 2002:a05:6820:6fd0:b0:71a:f390:ae61 with SMTP id
 006d021491bc7-71b39605c7amr28425794eaf.86.1796292137990; Thu, 03 Dec 2026
 02:02:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com> <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
In-Reply-To: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
From: Shiju Jose <shijujose2008@gmail.com>
Date: Thu, 3 Dec 2026 10:02:07 +0000
X-Gm-Features: Aa3M54rwuvp3Yux4sfjS4cn9kWSWuinTU9-N7lwYDDtX4Iv6R5gc_B2-Ak7Qwj4
Message-ID: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
To: Borislav Petkov <bp@alien8.de>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org, 
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	tony.luck@intel.com, lenb@kernel.org, Yazen.Ghannam@amd.com, 
	mchehab@kernel.org, ashok.raj@oss.qualcomm.com, jic23@kernel.org, 
	linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com, 
	Jon.Grimm@amd.com, dave.hansen@linux.intel.com, naoya.horiguchi@nec.com, 
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com, 
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com, 
	gthelen@google.com, wschwartz@amperecomputing.com, wbs@os.amperecomputing.com, 
	nifan.cxl@gmail.com, tanxiaofei@huawei.com, prime.zeng@hisilicon.com, 
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com, 
	wanghuiqiang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:34=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrote=
:
>
> On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> > +static int ras2_scrub_monitor_thread(void *p)
> > +{
> > +     struct ras2_mem_ctx *ras2_ctx =3D (struct ras2_mem_ctx *)p;
> > +     bool running;
> > +     int ret;
> > +
> > +     while (!kthread_should_stop()) {
> > +             mutex_lock(ras2_ctx->pcc_lock);
> > +             if (!ras2_ctx->reenable_bg_scrub)
> > +                     goto exit;
> > +
> > +             /*
> > +              * If ras2_get_demand_scrub_running() fails here, re-enab=
ling background
> > +              * scrubbing immediately may not be possible or correct. =
In that case,
> > +              * the admin or firmware may need to re-enable background=
 scrubbing
> > +              * after demand scrubbing has finished.
> > +              */
> > +             ret =3D ras2_get_demand_scrub_running(ras2_ctx, &running)=
;
> > +             if (ret)
> > +                     goto exit;
> > +
> > +             if (!running) {
> > +                     ret =3D __ras2_hw_scrub_set_enabled_bg(ras2_ctx->=
dev, ras2_ctx, true);
> > +                     if (ret)
> > +                             dev_err(ras2_ctx->dev,
> > +                                     "Failed to enable background scru=
b ret=3D%d\n", ret);
> > +
> > +                     goto exit;
> > +             }
> > +
> > +             mutex_unlock(ras2_ctx->pcc_lock);
> > +             msleep(1000);
> > +     }
> > +
> > +     mutex_lock(ras2_ctx->pcc_lock);
> > +exit:
> > +     if (ras2_ctx->driver_active)
> > +             ras2_ctx->thread =3D NULL;
> > +     mutex_unlock(ras2_ctx->pcc_lock);
> > +
> > +     return 0;
> > +}
>
Hi Boris,
> Uuff, is that part of the functionality which is supposed to reenable
> background scrubbing once demand scrubbing is finished?
Yes.
>
> And it needs to be a kthread because you cannot know when on demand scrub=
bing
> will be over?
>
Yes.
> And that "logic" around kthread_run() is an unreadable mess for which goo=
d
> reason?
>
> What are we trying to achieve here with those gymnastics?
>
> Why is it so important to restart background scrub when demand scrub is o=
ver?
The restart background scrub was added log time ago based on the
feedback/requirement from the
Jonathan/community.
>
> If the reason is a good one, why don't you have a simple thread which che=
cks
> whether demand scrubbing is on and then doesn't do anything. If demand
> scrubbign is off, it would start background scrubbing again.
>
> What is that unnecessarily complicated synchronization even needed for he=
re?
These synchronizations were added in the kthread scrub monitor
function to fix the corner cases
reported by the AI based code review in the previous versions,
especially during/after simultaneous
cleanup in the ras2_mem_drv_remove().
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
Thanks,
Shiju
> https://people.kernel.org/tglx/notes-about-netiquette
