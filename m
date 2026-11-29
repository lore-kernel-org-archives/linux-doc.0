Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795943351;
	b=Kzs9ZrXR+OKIf75y36hSmqFtibIjXDXhA+/PvgvgesAxlye8O/F//WFSFpEOdRqOo099
	 bEPDo3co2hdsiHp1oH4c5ddAZSzTfX3Zk2PPqVLBf/b9GMYtbycD2T7goTbmxCfSEDDZ1
	 +m/so6JYEbfDuppNoWf82x4JkjywWyBjKQwWc2SeuoKhRyQVBAfBaMbU9Gz+OBH1LtO2D
	 HDyU4YWqxPU7nhgkWXyjngQSLPGbLkdaTXOtTKytOcFWQsVdugx0vrpaA6G2HHEt5W65n
	 U/0Dm9R5thU1qz56rL2FGLCNC71xIwv2tJt5SPZAMrZ1UGrEvrgLCdkSIpaivYk/htA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=s9YDruyvpeTe5yF4Dn5kDPFyT0PcSNVBpTHVH5WHoZqQspnFtOYzrJHdG69U8TmP5hXm
	 ptWBrMeOcpRXNHmkAw7RW5zVIYs1/v4Q8knREiO+Jqqm/W8bn9t709v0LgSdho/9phK+M
	 GsdjmscxjdBk5LqkIreRYnW1SqjAQjBeVdA4BB1A7D7+oAMAwRcLca1sss7MdX8ZPh717
	 LWdZ/OAR4YCkJA2x16YRAM0M+F1LtT1KMRRS72UoIS1fGSVyGjHlFhiva5SOozFeuxcZs
	 xe0j6E1oqCdCubWVrwyi83dSuHgHKFLs9f1qu4zF+T5I+O+moiH5vUe4z699A7IY8rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=fail smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBA9606A325
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495e8ae23aso777197085a.2
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=RBZ5qv1xRGY6STbobhBcvEYxVzFPay960qi92X/5wAq2p4PpRwMYa61ZiFSMDJiUb8
         MoZjqtUuopMDj8O7d41dkD0k4AkyQmlITngB7MVmuw7iLhyYNZ7VCtlqoo9Xw57st2I1
         aX9Ba+NdJ45UKO8lDv/8pC5TVGFA4X2WSsdQPT3RZmZPhRF1xLN3WngpAZWozgq6EHC4
         ZSI7lDdWBjsPEpggx7SbCSizpJHsqA3r4Oz8/xU6SStD/wg1N2ov3aukvYWNsYqGzZkK
         +hXkbdAKYxxgJVBwta4nakTYzRgzLcULg0negO9MhKp11ZrpxUNqPryznum0PavnQF/d
         yMnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=2IpjAtehL6T+FbGH0CKNdU5k7gR3w+WHEXaqhW6d2mI=;
        b=FNEcET+z37HN+orYr7A3PkDNS/8MhxkV8AV98wauL7PMRRtnjnzkjZDUGbbU3UPohJ
         bKkGn2x2vnX7KZDm3nFDvRyzMZdcxc4PQTFHtquNAo80hsBdEryFh2SflPcgGakfvXtc
         yfpM5KlEIu9bX3Q90YWsxJ9xcYVopY+e5duC7DV2dVXkwwjAX+JPIuA1cnq8jYvg9RZT
         TDu0VY4kRR8yYVLkIb2MpNYnk1TgVkAyzufuWu50Tpjp6f0qDc44z6k7sQOGR/9layvG
         owxJQcRTq/jZoBZtZhmaNUX5j7LKX4gey0pkp3u6DEpIrFtGpuYObp7UwlWTNyUlV+2b
         u5sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=2HdrjYsY/CixT1mhjDz15nrkBnfPA7t+pfZ8Hw3jmwGLp5Jmh/cxz+UQ3lP7XtmMBf
         zoIPWmlXrAOENiTN8OaBa6DaXq2AoVPztzAt71iL+2s1Awh5q8IX78Now4UnQQ42p9Po
         NnrcsfL4KYTAHxpNTsb4BZkD1lXUq4qF7PmFFUMmP9DZMoSuxI67ngo6K8K7Dgt9gimb
         RUA1nZtfcRRXpruTUlmgzqNqzjfXN5Zlz+8g3M02TTd/pfEDsm1lRX/IgxSxr+FAVkSd
         lBvCSyWGBShXdbRstOw2G6fpbUNayR/KD9yhz7WOIENDXZZ67Ipk5I8e3YUvcJHw5lA/
         3CjA==
X-Forwarded-Encrypted: i=1; AL+hErHNWmzD1AIFho/tP80Ez8ef/s10xd8/iB9B9J988FY8onxWKvmOwmgbLri1WHXvUFuq3dPvbkPTjMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HXIRIO355j1+Mq2dFHugCL7KM9kJc3TqBPPdNoo1NKp/1ALsH
	md33uMj1m31P+4c5XoZB0Stys3KBGSIMz0jXjdSnDWdDhB+7OSALoVxIWaHLmn9TSIs/RQh9VKS
	7ZHXWCebWzT/0Js3761tp8L0oNbPfMzSYL5q3o3X7EQ==
X-Gm-Gg: AZFdTZdcoeSqK1y6R8qaWmYF6ZVOojX3RNkpCBUr2yRX5Cu6/+1+0jz+VwnmWQIGSF+
	NqbNcrusiJUvNZcHvnfduBhbILJWg+qd8mU2HEciEvG/qc0OUSD2C/ysMd7sskLi37J/ftqGDP/
	ff4m1AgTuNr1JWt7+xOhb0ztrGjTdhlGaR4bTl+iLy3VqmdL+C6uZAegwlt75jle/xzTRMGF5gx
	6KXpVu7HRvoHai5i0p595F59Cc3efCwk7mGBNA/xcH+Myi1Qik9Y7XZGeUmdMeLwK/2Ai8cHpn0
	e+K7o/lOnxLgxRdHxUUQ6icZaOOCTPo8Cna3UrFWm8bYuIfzkKGfKNok7wHCYaf64D6kyatfr0O
	kO9t3V9/b1u9S2QLa+b3qplXAC0LBNhhsv5ZqOyesyQ6uiBAllZuLN1ePQYSIZ3uUCoDsCKTaWv
	uQvrltuU6fGewI5bz5bmA=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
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
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
