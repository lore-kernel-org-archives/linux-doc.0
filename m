Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946584;
	b=hDAAMRmiQxPfOlgJZ6efmXzGwXGHs2Qf9NGUTu+sFYc4BDBvzLnEh53O72C6fyAT55DW
	 pnembdLP/7ASKY6k7kSzNCSYgzws6iZTOfK9QnZ7lVegys8tJL/tkkYzDjLDabuIuwXeB
	 ZPN/ZSxCuZbJKHU+BvYqM0ilGvSzm6aT2ZWx8VUhha14gD9G1Ny/q5HYILwVKhg66ggRI
	 SLOrjyaZLTaeTg65aSzutPjVCYmIi5qtl3w2i5esv7QFP1+TOaYIR0/rkAoeWw7R8XDy4
	 +BgVJYDeySfFf98Hmvv/zvEH0C7NNgUwZUbHnCup6QfDNgd3eA3hxqyCkgngsawPPKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=SzRgluJtpuQNG7ti5xtw8tj527M85OttuB5ONmJ3cXBD9af6YylkD0v3ZwGxuc4PdM7M
	 Ik38lnGK6BZ+qnfk4CpznsyPS26Vel00nSDtuAdFcn316PQvi+MEhFIrtcW7A8jt2bKvM
	 LRNh+8l43hCR4pTTQmXDrFLDRe0KhDz8hziCiUOyjrL3pInc20t5fwcFh0ygR0QCXAy6y
	 VSC3RhKO10S1WtXZlCclbuDBW6auwO0LCYC61RZcAS37LYE0pI+AkwRGZxwu2mFzW5GKA
	 pMMt7m5/ID0EYFN+hYZB3/GCnV5bqtj3NEMfwkMbdUhjTXKaw/eeLinAMhJFIKGnD/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB73606A327
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB73606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20b304c0so863828785a.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=p2HNEsei5DtYYjOF0FzPtAvzCH/c1KN/SSEPEh54xau4lv5QDyuJrzvbfUeKjMp21x
         X9G7GWsCwYsHDJtPBEbdkekUVAVKyn5wHRib1k3paKFpmJY58MoHBHCEeUHL1ZYsWJVA
         Y7g4WyeOQwnzpZEtNnip0Yy6n52ESiniX1d4Bc8O3ZeIJtyyo31/Rf5fpVmRdOzf4F4+
         r4XVyuBSeE7eYQAB4HIIikPAXrzNL9DCK22DKlX/AUdDiP+nCn905y1nNV4VJLTolhZF
         WR6K/tXsrUsqB1iy6QnI+RWBcMAURw7URQpo3dXxYZYf2FXb21BwW2P0hVw5JR3nLvI5
         CQXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=MlYWap7TMm1T3X2OdxED2GMZzvVW84JFCBnaN5YDAbU=;
        b=g8D+zBRSaQAor3CYN7g5SElHDmm8ECg20Wp5BdjCCK6GRgIfKWXwQAp83nmU9NXO/7
         AuSKm7O/cFEcY26HbGQ98mdS5pKycg0yuoIJMz3srQpED7MuNUxu/FrRwQ8V+YIzinhD
         EreYYaonopCG+KP6xbvUg9A4VmElgty4kwKiqVz091xtWaW0vhmLOgcbiDUBAAdgeQHK
         15439ZRbK22YAjrvC+zKgNYh9GY9rQL3kWP+WBoMddnEoR0VaSf9XPb94a9JZcvDOK42
         ZziH/fgm+odGd//xBE+k7FIExTsq0b0ORwC+PegQcA5uRDjxVL6UTAKIk66wfPRpw0nt
         oUYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=ujPlvpUZvHaOuFPtjUTd0IXQ3A/nlt5gqWsAQv6mK2sWsHMqcGNpWVmcqWEmy8lSVA
         eIeUrjEuzt1wo5pa7FzgwwUaVdnceqEoQiJvVxpPU2B98z/PhVQHePOEApeI9XlF5hIA
         Y0S7OWV+ljy9XsyPkijdP4ObX+AE4AjXqz1BqFzeVNVrYcBQ5XExIvW0c/YOvoja/hdA
         1QHNUi/d0JAzmkRLsXPD7DVLPg//4lwvI7Za2IskV7vOfXJW1u9qq7hdjICfyuvW14gQ
         hluuhZuSyb1YeYV9GRw2rcc3xeNmUr0mzXz+Em2x718+DNUP1LsnZ9gh5kPTrIFUZpWw
         ueEg==
X-Forwarded-Encrypted: i=1; AL+hErGpH058fI9N25ZsoK4xSjwD5pt5WpBCNYclyNOvAZUNP00ZI5u4qqs5nP+uMERNXPgGQLIryUvspd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8g5WjiGE0SbQ6MjjR2RC81ZTgjgjaxsyuAbSUw6aDf3NkhH/iw
	0iG7XOZ5i438a8YJW/9szC4pzSrXtvcWXlRPRFlkyrF6ACIQe3ENAQXIdULnt6oXBo4tm4L/AWa
	ssAaS8Xqy6ryanQlLMYn3JecxNVvw7ItbZCV7FTcTMQ==
X-Gm-Gg: AZFdTZdTeG+DUKa0hHcoGgQ1BSWaCT7+cT4XwjOeJOE8qG3nJESctggGprTh9mSB4zA
	sAai7NC1RmOUKJYUOCP/VfCPkmY8QQPyOzZvoO92TO5oXo8AXEj/PeT+ycLsynwbntedJJKLx58
	HXdoHoZtIyEh/82Gjtknke4oEar4JN9112N1tmowjoly8V8s0tjdxNbD/fzN3cwuvNYn/G0oZLp
	rxcLF7EhX7iQJuuJDw24vJrf5lgE4nSFo3uSqRO6OGSMXdp9LAkP8B9UF2KV/NsK1u8mOKh2ivQ
	OVIgQStUe3eIB2otozEJC9oYaOjZQweB39hh9dXtI92Sh8QNy73x8mlVH1FAHI3s8Ih2shn34fp
	eC/c2MuwaQhj8XO9GkGmHps056xyE7vJNDGAW6V4ud4kw1bS1UjFh+PR19wGFARjbVCGz5bdpnD
	w05BYpOWsc9UwSiSOXvH8U6TlLjMpzTQ9DGZRuPiF4
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
