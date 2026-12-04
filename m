Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419317;
	b=XR4tjo0X5EHEoiekzdwLSg04XfPzM6iN6ZGCKVquxIKRo8vfeIeSP06/hhjv4wm74iTW
	 Wedx06MeZsdF1Hsq60y9FXgNCucoNLfcrypIZjb4qspahnNWKJ4e5529jVpAqms+eb1oZ
	 2FDMLPubwNPI23l4BewiAk6632whllzKUYuV4M7tZffgUtGHpKMIOTg+3+4CLsU9oqai7
	 m6FDR2gCMowBBS5aU3XPHX6cakukaqNuttH3A1KkNUBYCcQHdBvrYsnBdky48b4nvs4So
	 JmS1CdRJ09oFPeIqvLbFe1MxK6RjMHo9EWiohZ80lUFVNz0RbxkwY9cL1hvhJ1PDaZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
	b=Og2N0neh8qMzZg8dDfgi0p1lDa0qTcdvcKeymCuKHt69xmKicG0/JaScaS7iuQ+lN5nb
	 YhZ41x/W7u73OvIHGhnJPY4eM029nIm3Mj/hjevmj1r2qvxyefeDVzYqo/Arw7kEUlN7I
	 Hs6JLSjJFEnDDoqCofbNnVERJmHkA9D9anVKCBf1vpS0ozIeCXHl14iK4fqpX297CaTRu
	 44Wj3+Iz5WWYqtf/rAf7fNWEyAxx3S9z6wcp7ghC37LbJvwioJdJigNVlRuZoO6ZBbvRi
	 P8TolYVe9pnH1eZmwbLqXd7mJNHPnTAPt988Y6weng37du5Iz3mQhJEGHRKbgjGtaBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8JWMMHu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32576606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 21:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32576606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8JWMMHu
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1209042f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 13:21:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419316; cv=none;
        d=google.com; s=arc-20260327;
        b=rnunnP67AGY995FwDo7GSO38gZsT2p+e3W8JkhyFwDfJrl+JjKYHeTFpqex+aWa15O
         npYYIDV+nH7E9u4GqrtnV/kRjbSWqbQ+OVrEF3llOcOPC0PwyCarV//eMA6EbjQe3FbF
         /gmXW/mxwZ85NQNhoxWacKUjjXVxTvoT6oFmhVinZK723XpimaslQMf9EdhrOFeNsdPX
         vUoi0Y7rdwhID19WLz33xOruBe/H4TIHL6bIfITkRnRjtx6INpU3jdD37BlTd673J85x
         j2NbAHKdgAroXetAlbqAzBMhtevQxDwX3lnKTtl818CN7/O9Hhjf30yNQjjTSM6JSaIA
         QJLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        fh=/giV31fd+NGZkksmdPXaABVft1fmg5Oj/0DeY2yasEE=;
        b=K0Pe0Q87Z97b+nu9jEimSFn3Rv4ht3O3MRLf/ZsxQ4fl7XD3wSgC1RrPqyMccyGKen
         caB76KMTQsHvDb1NAxRL4dAI8IF9qhqpaIDRkgwaWVbyuZ61yEH0VI3noQZHPBtA/iGS
         msM6eGiuFCCQVQh+YT8mdNec9ZDf42xCuVeisiTrqIEDmXHn6Dzded9556KiDj1Q7Ldz
         TqAY5mvsxmBGTv31iz74qowGav+Gc29PxioPKI8+zWFShoSO2LN+1cgW4zz+iMId7qbb
         OEplaFlL94oXB1Viya6y4LCvkPiL8RsHEfctsr15pHjcAhnwAYal4He/6v2HICVwcGl/
         msbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419316; x=1797024116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        b=S8JWMMHuh9n7Cl+g+J6iOubK+pSwx/t444hYoyiXsdgYtKl0pMBUQWJxJI6uUEcFCI
         1OECfYJWQn5mp0Q+nKStwS9mPthz554tqlVlSN1s4GdwLHp7uD71+EJsduOqMdY9l5MH
         q7UA3vL8shQq//hV9GJPTYAabzGWcPGsGB2WwYx1L39v3wHepde4aIPSzit/sXoHi8dP
         y1R2q+J4yyB8miZBadQiaoCrSUrfpTNPbiZjylyT8wWeg3fMZQBYu93F5rtoeRHCSqXE
         F4Oo/V11NSQTKwFDN6U1fY1BLs3ugcSqMdHGAi16PfWMeSOasf/1P2g0CRrIQcc/+dNN
         xkrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419316; x=1797024116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD5eW4EndIxLjxZNHpmu2zpqXVStGeGk/EYU3ODKXDc=;
        b=QjU3ylEGdqf6Px6hvQNM9gTuebztHn7QVKUB0EdmJ5NIOHWSTzmo45eJ1RJc94YCmb
         2KWe5a8NOZctgivo9F00fJ4NBj3XSIpX3VgS6lm4s2ZW9IHZnDkTjULcFtV97QJBe2EG
         ObdO8lo2xLAFQvID/7kCkP915IadFIwmA2JzAd6saPWwbupg9yJ3B/vOpZ5aSjSSrqHc
         rDSAjZD3k8RBVMXgqz+90FqAPwcbT8WG+f76Cz7o2KpRX/AL7D7AN138RDjxxKX0fCGo
         IyX7i2CNtAWFZ1KpI3RCwCKMMdRns9b5vdEyQiDp+Cqy7Xy+eQ88js4++aKP70yeQsj2
         HTaQ==
X-Forwarded-Encrypted: i=1; AL+hErGAXX5SmhZk6yFBXVgTsvZN/bYryaBHTQt1X873cNGNM8wGrzjLTPuxjQ7tcWA2BMFNMolFPtwLvHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8jS3tjtLXVOHM0m3BhN6ZWJji4GuV1PI2lNNdObTXuNuQzgTf
	7UksyAQ0WjpGHu92EACVb6uQsO2WPblND91DeAdF5nk3ZU5inTPV8oktRBic3M8dVJv5F8oYpfY
	WJkRv1hxzg0BQjax/+aTGIi5DBwvAuJ2DLsnJbZM6
X-Gm-Gg: AZFdTZe34OYP7CjhxLLdk38ecxWZRmFMISTu2TwtJhr87QmG+pKZNE39Lprw5GymDeJ
	0/Kji/yBCDp6YRNieQlrTURL4ZVGrRMP3RZwtT/eE6NAZ6GgQh7+Iv5eTQaamXGxVzhy8TlpC/9
	80lLvWWBStA5lWNUnxOqMhLvKkUHMfhCqTNJUTiLjsS6xBklKkrw9aMs9528Ckbt8vKLxP7J0sD
	YWTTxvvmrBuCtCsCY/NwXeJpcOAk/+pzq2QSfXLX3q4qNz6ZLUoISJHwO4PUpjqzHaDyfXyQuE0
	RFswrGuO5+gpzIGsMyizbWCgPiXGbdm8B+NtuYnT+xisfMdxdGN3MduVaXtjm8rzWKOf4tmqWBd
	1uLmMQFcKZu1A5BS45C8Rlev7EJCRc5T+r/mgdFaOD9PIW+VnrxeW8SbzFG3D5uez7h0rwYvoQo
	ElX9o78ZtK7nMzlpTgCf88GUBiVvTz1/WDIRpfqvGYmabkTEI8lJcgm6KP9wcQ2Y+S6YVjq7LSk
	jG6BtB8ap/O4AJQjik8O3KfzdpaeFZS0IMA
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id
 ffacd0b85a97d-4d1e291c322mr6217609f8f.3.1796419315217; Fri, 04 Dec 2026
 13:21:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203072001.97054-1-srinivas.eeda@oracle.com>
 <2026120327-prudishly-marbled-5ff8@gregkh> <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
In-Reply-To: <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 4 Dec 2026 13:21:44 -0800
X-Gm-Features: Aa3M54pU1xxWtkPM8Iw1pc0W4NgGU2KqXj4mGY-j2BtUl8GkwF_VpFedv78ETr8
Message-ID: <CAKwvOdnCWQaHGRPFmgCJv2rM_uRydxmYhzHMsTrgJWh_8pdxBg@mail.gmail.com>
Subject: Re: [PATCH] docs: process: Update Oracle's hardware embargo ambassador
To: Srinivas Eeda <srinivas.eeda@oracle.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Daniel Pereira <danielmaraboo@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>, 
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, 
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, Will Deacon <will@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	todd.vierling@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:53=E2=80=AFPM Srinivas Eeda <srinivas.eeda@oracle=
.com> wrote:
>
> Hi Greg,
>
> ...
> >> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> >
> > For some reason you didn't cc: Todd on this, trying to sneak them in
> > here without them noticing?  Please fix that up, AND get their
> > signed-off-by on the change for obvious reasons.
>
> My apologies for missing to cc Todd, will send a v2 with his signed-off-b=
y

Is Todd incapable of sending?  Why are you doing this on their behalf?

(I'm happy to catch folks up to speed on using `b4` to send patches:
https://b4.docs.kernel.org/en/latest/contributor/overview.html#what-is-the-=
b4-contributor-workflow)

>
> Thanks,
> --Srini
>
> >
> > thanks,
> >
> > greg k-h
> >



--=20
Thanks,
~Nick Desaulniers
