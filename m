Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275037;
	b=QQLIj9hp0CjQ6UiSVawjKycncrkB2dmuqVa4R9ivw3zS3skIJkUt+0ws8YLKvzoSpKGi
	 nq3KkPkWbqstKZIrdZx68Wq4wAdxMj1jmV6n3EnxSLAmcGbfKsiPMxXJAq70uuERbUHn/
	 YqVWYLiwepBX9ZYOx8r4O9sR5PI4aR9HMNkB/IIEXaeraYfsdcB5n1YpZrEYgASa28D0A
	 TtS/9XW4uI+CiM2vsUbhIIDLs+KuxaMcp1QVjW3OXM5ieOheyzVX7h4yRWXBhcRwM51TS
	 HFx2R7tbPhn+JbRYtb1DM2BUbrkQSsx9z6MxmnPEvWnqcngITSHiEk9Vz8eIT2BmBEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
	b=uwjPABtq/5+QTpd5/ZvgZtiN3BvKcBwWrPQc5mb2cE/XeKI0kQ8CWvOvuf+rMeakCRaT
	 /y57jik/3s+HaxPN0vtC4yaQlRbJTa+pg9bEGS4U4JzCn2FwVQLD9gWcZjrcwtoxr6b3Q
	 sHWi1A69qhrFK/wfyi2/bykI0Aa9v1GnEUBCb2UJTJimMHVsPLDJA5q82yUiA6fWnkCRC
	 FzsRqSqX375uSxwcqvpsqGLXfnkqTWCoUIxunKq4fOpPEUpXOuOUTz2OnDJQ0tjau9UT2
	 P+/0QpcKb3fe0LwDv96Z2si6kFSVx8LHeSebNiQTbpbrncrDF7lSpkvdW59QD5vO26A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA62606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA62606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c7445cf85so31411cf.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 11:03:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275036; cv=none;
        d=google.com; s=arc-20260327;
        b=GiEGV91H/BjurJOIjHF3wN7p8zQMjxqTHhbDSpXNpkYSGyytUWLunSyBJ2ActDnCn9
         FLuNbfEbnL/+IkrmyrOvUnBm0r3/EGZWJzSSPdqxs3WKdUj+GLWK6tpUVYrNaN0CD6W0
         0gRCPuWPQPg7WJqPuVGcEYmDlAyEPMpyctkfQmftW/sDd7eN0f85iZ4F48bwNL4ux9T1
         xUYnSqkY7rFhQCj6FultaP+GRbIWXcSl14VzJxS2VYMshrKh7C73mi5VKCPFYyK2gb4A
         /e7fMPHOLzD5oLQezgvHpcabCaSAYcRMj/BhfEl86Q8vICp7a4NXVfUkXOa1Tzv1eI42
         0Nhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        fh=nqru2uKLqyR6xbQ1VAFjyQa6q+qzXS4D6MCeJARdv98=;
        b=CUeGB8ZGUGO5j2KriOLQrmDjI+145TJmDcGnsmOmzSQCVDftN2NActMZR4Hv8aS2Et
         2W15akzxiFZDM/xhAFVnC9SwNlrdZmfJTRBR0+rqplovh4j3KQnrxlTF+PaI2Od0q9a6
         lxQJlxs7KcjBULrEh6P8utWYDVZeJWktLSkLHsUL8Exg/KCHDYk2hog/KXAukj10QYO1
         QJ4k19EzPyHAx8o+2X8k4KkRCA+e3pSJZmuSR37StpLckriM4+tQLjN2JSpgBfpDzMle
         hdGYU3p48sZFJv5X4kcEy+p9c4e08QpH7r1vuSWvZ8pAETEQ/1TLkjtxQ/ED4y5+dqw7
         NnSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275036; x=1797879836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=HpMRegsAp4brFGoecDwIxMa2ThO6Zt5jPZmjZsst64BVgPmmJLRtufNUGB2kXIlQi9
         QGhXjwVMRF2FrIxto4Vlt57TZqTs3SBK81n8Ng55sCGHClzd/Bs8EyLWF4wuSV9DveCM
         tZ8W+A0uvm/tTLdRfchV/5Wi9Kcc7ZPlEjjYzIs3itsIw21M3nvmKocIs2YgtrYGGiuD
         jgWB0IuY0REWpctdYMRLsbyyRHf73vHobbXtuyUVXNeuQ/DhhZDhmeL3PBFsLbg6n232
         nkxELcy1fISE5GCjYybLHDaP0qA2C0F5E2oCYoPBKdMq+jP782VYnVx9PUU1oLA+HORP
         259A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275036; x=1797879836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=0QEF4CqcmdWPM7/se9HNUo/fKdvAQY6bvFNTuBQpCOw4xnYSqb3EftRLuT1JXSe4bQ
         Oe/JKPH+N3TgxzDETHxMhs6czYbLH9InTyOYzASrrVipY/Rd5e2Tjsbs7wlcHrByiV6u
         LPiKdn1LkTxA1/U70TUiIPTvKh8XYbnvrtr4wwCrXpTFHC1iBc7nUgxOtBaAkRaSh+hA
         74XWemGYN3IKvqD2GsEwN9/tQh94bBu2QMA58WDb9Nzuq5UVF+4KASFoMQeDC5RKFgAY
         MJbamKYOFZjAsTXOWroM9DUvu6Nk0a7SkG1PMYkf6MZxlD/lUpUQdxXxolt5umy2iXuo
         Hq2w==
X-Forwarded-Encrypted: i=1; AL+hErELTCeBur9e8pi1zZwzbtbZ3DPMnOC4W1UEaDXwbz+6gzc49PCACo+oNu71fN/66gXWOGBECaiZlNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aUvEYvBHrV6xUUv7i75PIYtAHVzko8LGly5Zxinlv4eAEvLlE
	vyhDeXEV2Y37VaVZekUi9NwxIKlX9xMCfMkynd00lB9y53JuclhZ7mbS5Kva21HsbQy0WxANVI5
	6LPKQuDyoDCrHQ6qF9GRPsQyI5aoh0wNv1qfoAHLz
X-Gm-Gg: AZFdTZex5B2wGbY0mWj73xbRJ8MtDDcpnmwe2Q/M12ARTKrYJuAYiz+SzrBjnrN1jCP
	/zuyV9yqX8hutWG5EvSbKUQ3iKSYexvXef2MOZRl0PPYDLZii+DFFr9oUHHkIzSeN3uTpGi8/dc
	fPrnkmTfpLUlnP5WXfSGXtg4523GC/FgOg3b54dnhOSZOLgXC+68Su8dMftc/ovZG+q7R8zT9vy
	BaZYWdkqpaP5sInXGR6X8KLzRfQlS7oJRv2xpjpKZbinEhFV9l9o2+pwFH9smY78NWiFf3jz2Hc
	kTMIMF72SbXsyBPJlAccQAjEwATq0TTqfURh43mQFVryOwb9QsfL4DV1FIY9fkrGMUvDlG4DbjB
	zXFDHJeEbOaUn6zsfxbLoAlkn2QZMVpAFFszzmEEZPEK7r6GbBdQjn4ch4NKu8UIaNaQkFMG8h4
	TpQNXCdlXwwjLk
X-Received: by 2002:a05:622a:4c16:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5602f406597mr561661cf.27.1797275035737; Mon, 14 Dec 2026
 11:03:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com> <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
 <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
In-Reply-To: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 11:03:44 -0800
X-Gm-Features: Aa3M54oxZCo7T-dUC85Fxr7xAb6Hs9WwNHr2mZPJVhoUs0ql81xDVmoeLw028Sk
Message-ID: <CAP-5=fWRD0AgdF6v70=t7sStNV8VDf-aJGj4hMLA8S-+aTsD5w@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:27=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> Hi Ian,
>
> On 12/13/26 17:38, Ian Rogers wrote:
> > On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com>=
 wrote:
> >>
> >> Motivation & Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> Currently, Linux lacks a standard perf-API compatible driver for the
> >> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> >> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> >> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventi=
ng
> >> integration with standard Linux perf tooling (`perf stat`, `perf list`=
,
> >> etc.).
> >
> > Hi,
> >
> > Friendly ping on this v19 series after five weeks:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-iroger=
s@google.com/
> >
> > Current status:
> > - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> > - All three patches passed Sashiko review with no issues.
> > - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
> >    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
> >    and another contributor independently reproduced the v18 multiplexin=
g
> >    timer starvation on BCM2712 D0 and verified the v19 fix restores the
> >    100 ms polling cadence:
> >    https://github.com/raspberrypi/linux/pull/7671
> >
> > One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> > it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> > message limit), though it is archived on linux-perf-users/devicetree:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-iroger=
s@google.com/
>
> I am intending to give this a try on the Pi 4 and will let you know how
> it goes. Would appreciate if you could also submit the DTS patches at
> some point?

Hi Florian,

Thanks for testing on the Pi 4! I just sent out a separate 3-patch DTS
series adding the AXI PMU nodes to bcm2835-common.dtsi, bcm2711.dtsi,
and bcm2712.dtsi (with the BCM2711/BCM2712 VPU monitor at 0x7ee00000):
https://lore.kernel.org/lkml/20261214190113.793840-1-irogers@google.com/

Thanks,
Ian

> --
> Florian
