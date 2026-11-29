Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=A1VYTpjthoumtZlQvpDGT7/FjfUezEZBNcLUWjSejeeVWusZ2LbAMo5pQ8rdKA/swlwB
	 RBMEhuPq61olyvqp4RGeVu3R/YgvQLyxXccV5wOV+1OW+PMFPJfes/ou21zGthQAWTr+3
	 HUJlG4zlo5SS3J9imQQ5wUtvg3n8BClZLynTpCZVBRI3EBCpqDX3hP7N4Er1K5S2YokxF
	 Ly0Mqc1GyFBEKt+6dV0jIM3+AnPT/3AML7m5VG9sEpeQ84UwzRsQBJQXAOaStd2KcfNpd
	 YZEPO8OeUoS54jF7XmutyXeKWHZvD/H9egqwvUldwT8G8a8YdRMwFB50DfOJNfQx/5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=L/f2y/xqSC333ML1gUz9PVhkbynHNUM3Op5oe1SqXrr3oFhgK4d2gEqCprVPgXC2KcK2
	 hR/VmiC2U2KPAnQUGrh2UFUudmICw8SrZzCWkKezgyo/3rIdMjog/IO+ucL+6p8TxTuli
	 rua+sc8cuO4hD+MaHnLM6sdlk4haso6E/PYy0F2slilAkmSzIsMV4CfscH7/a1QG3G/Ty
	 dId1XrYnFwdGBi07F+pUvGEZLMkEsdiREbhH1jULldou/s4lVdbmt2TZCSbt8oXA5KuIM
	 cmPI0KqJRFaHNblqgTh8aPxRLsSYf51CHzQJ+BmKBMP1UB7znJIFxX1s6nuigX3I+2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F64606A32A
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F64606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496577d4c4so1082519485a.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=jkHUIwXyoKaSobAY87JoBamPM/5aAVcfU+sBggQRTAgFxwzFE3/9I6VFHGKY3K9ZmB
         6LbJI2Df9lccPpiUmBec7VzHpdJ54MtLzWrArseAHb5hxfER+ziv00rRcYfJQL/ODj6s
         vmUxLtFW+kgXJovquMsPVNvDOThTxLe/CbJ1f10ZA3UDhfXOMZULGujybaEe6BfZE4Fw
         r2+WVw3RkoUnTQ9IV34c8H03Hjw0ra39o8cJYxn6vnzHt5vODecWTeAkAYVhIb5sOb8F
         VCvSNi5n+rK71v5+2boSXOcP6vUz6gYdnrN5LkphG/qTwXO8O7kZNV5eu7JMpQ4Mdpuq
         TbiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=VcUvuGeKsweP/cHRHqUGuxrH+D6tLwBXffctjHXzcy8=;
        b=h8CXfCl/HD9MhxykGLdhnYUEUCHB+v47TqTtk42sbnMinz3xE0tYkyhm9vpbuqGw7n
         F0tYFSfejdbboqHStRIcb572F9YYlZoNUbgaP6/75tH1cZL7HAHHXhzGrdPlWuaAxsJ/
         Pb1W0HRnrKPz2Rx+NsMjwBsT0rUg8tZcxq887MTn1b5QaQufUTImsYXu1ItVd0OtSX5E
         BOu4qRQ/kG9xmfI91CIf/hzqtWZNFehwzLPzAiG6j9GLap7exqcgoUkIFVtP5pzfAbg0
         jPAxmriym8j8NeDfzUURIyPF+BeYNQ6XmxEe62uQYQWjvOhhuQn17xEB/biT7iINEBjz
         JCQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=kcMHTdtqPxKcDsWbwcw9y4Qu4/5CTxNDjseTzabglM8EuovtkqtuBwA/1f7uCh6YtO
         oFBZRlLli5bv0BQJd/0ZYwLhSm0Q6nwXmyituqgE+RisDol3IvDPxUwTIkRkgtREA7Cs
         Me+JdLuNuaXNogrJiQEz20I4+xzposDli2Pj1kyThOeTpamTevhvVhrdX91tDUECiVtd
         +a9GTJhTi4CFSWD+I5xIQyC0t+W7a9emqttXbSZOSLm3Uw1RN5qpKkvB5w3rZ0pb/owf
         i8en+6yST21cd7eUJroEToFH7gGEOYJ7+YzbuGBQ8at/i1OuCA4/I0kgpl5iA3jN/U13
         WUKA==
X-Forwarded-Encrypted: i=1; AL+hErG25syhdCcWjk29JmAYACwAUobRcU/ndaZ5H8YZww89eDxz4afd8WL5n5GftecIVxRbMTzVH2IcVh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B9lXDUnPIPnA8mKfjte9RprFhXGrHr/E7L6XJ+I7RHFzZNLpd
	ISwTOSU9MX5rni9K3xkgbvokO7/Uz4PohwN//CMj92odqC7o9PtUvqgxCnfFzYi2ovTaploxFrC
	1341LSHNrA3oGcb5nQGDbJIqglm8SAHaZJmvBZjL0Nw==
X-Gm-Gg: AZFdTZdnhFmLpvqkpmsl0VzEGpbym/6B6JGLO5NncXbV4eINifEU/b0OyVkZk8mpj4y
	yOOlR0pqrlbROwCA+qLum/OAdizN8EeJ5/CeaQ4PXhJNmwG76+6EEcu2W1JnxH/g3SLeQGeEes0
	UU1iwC6tfgZ3NpsUOqh22D7rtif/TsG5u52nUzjGy+xad2V2sgWaoJ+Ziz8UcYlGeU5eIMs4BFC
	/U6FOl16kJaQeQvCJj80lwM+t+BcJfrGIAkm4+rFYozsIZtbn1fMgIm4J8g+kfB/rcY4fqhtlPX
	FU6mxXWA8srp9B8ph/B6o9u8FVU42SLxGlY1+ZPfdtqQBbLTYKa0dF9RjYX+z6BzxfK/acZNO1P
	o7VOYJW1C86lMeU8Bzx7YN/wYesJb0da4dMGcFXvVXBJGI87z7itfkjBn58MEr4/xFSQorHGtPD
	aEuppSiyL5fua4zM52HNs=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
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
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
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

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
