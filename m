Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632544;
	b=MYfgH9B6jMVpYt498rYFrkaWane+hsCKCjfUGYiWKJFTfvTBZusv25O0O3PRmfRRjI9p
	 KasPT1mwzi4gE11GHh30FAa/Jd85zcoEm1ECpF/5dE6Mv3V0p1JTvC+Ml2DdWW6R+V6Ux
	 P0nMSYo6JNQ2fbMzeLm9G5BPRud5+dn6FW0Ub5mKyOh+ojxu3Q5QLSFW8Y2N2xZjatsvl
	 RhjqgLk8lN3t6mKF6LN1HgfaBlYnyNrxSM2JrV2QzqgOjlEc/btR3JJlmOgD0vdtAOv1R
	 j/dBiFGBVGYO3/LiqlmOrA0UDPu5TxB5HbZg0UR10KQ2xE0c7ckKOZETmDA7rre1VQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
	b=Zzne6eTN82y9jzodg0sWlxP9kRggcuNs4s5GBUvC08BSdNty5n5YJoWZxxwyyYUV7DXP
	 0quNrtEf1avnu5UuSKuIFQ4TSbGFYUqetNg7+pVIPptYHiRUEZhKBxCqJap4PpsNCJXmr
	 LEJcmmsNgiuAJbOYfi4TpOIY5sdAjU1nq6lInoLNMSnlDpoSGfYrBHVY4J7727+osX9ZA
	 Q3n0R9xcVU6yDID5RyL3nSUO9SZwQAGuFvPHycmYwv6omCmpVEojXBKhaLeR0MYA8WaLK
	 0Wpkpg6gxzOovCnDooxoENyjqIRyh06T/ULK0RXnlaYGciwrzoqka8uoKtlAbc3PFeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59FF606A332
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-5803c3f1be4so116342b6e.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 14:22:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632543; cv=none;
        d=google.com; s=arc-20260327;
        b=Ixvy7iZPeQaFFfGTgUXsNZrPxHDAPrq7Y4aRS8AstoY/GzXud8nGOmaMoNleh3DX47
         47PTGrjERsScffUzOoFPXrIc+ln5T4stxvI55DLNnMUSsnJhx8FI0yWyyXyQtkx+CGAK
         iKpnr3exrJXuIXuAYH0kdxVEBomR16z5IHfeFLYG6TBF4D79hDJgB9x4wD+DeQH7RWed
         oe1zo+tE994yteX/EdXIstfp6xGHiMGwFn686NQepNV9i7YTYWs3hFlmVuGTgrlxhPSy
         e9LMNbJ0OsLR9j2HrLt0gygMtdJRFde6l3NL4iLa4mE1Y2CPQ+GB9pGpcUPJ5/2EWM8Z
         iseg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        fh=5znKT2taFl6LRF6O6lwUOVOUk+46Dq8XrAwWnPgKxZs=;
        b=J6bFUaZb3ZFR8WOWaNGYwP3vod/+jbLmGTOxcJI4dt/f81F9j51+/3nEk3jCSozLuK
         FwkbdaVMrCNkUjIChALDViNeIzVLtHiaB2L/ULGVVmQcg6zhtyh2PY4F32tTTSUm95tS
         3x3iZaGzYg4ygs9hEOBSxEbwHwQuVMmz6CQcYDczHS0CKqjGPFRXeDYw2b8R0esvpzdd
         mRtiSzLAw6vowywB8JpNVdkTSr0sntI/+fLvGGwz1VjAGogsyT4zGeeDLn9WptRkvb/q
         FlDq8BmSPH9KnzabGpp4c3YjjczLGB/WwZiJvyozP0zMJibOyXXf5MQXx22ozJckIOia
         RHrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632543; x=1798237343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=HLIY4EC516/RmXEYoZvThAEWpdeYm1jmCiY0L1+MRKUCKrhUQQw0us4PX/1zleTrtl
         b6UH7lW/8IMgsHNJeDbDnOfz17ZtiA7oP9I9IGB0CpBH+bfLhwK3D9SVjYCsx4rEzIJ5
         bWtmxZHh/gb7KEJzyJy+qkQ9cvqHg/174qGNA2rm0dOckSAoDmTVP6W0dY5CflvbC9FW
         gO+JS/UfPxrczhveQJu0AHlWP6G5I4+vyS81fC+vFS6jwyUXtOI5q/FSPDpapLCTxAve
         XeuH6iIok40aRN/TCnUz8ux5YzDcQbBAPQ6ole/aQVydUAHLgcqKSzq4Lndk4NQfGTDN
         ss9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632543; x=1798237343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=pYGqu3wXlVg1lOITJo+fgWYP0jwdy5E1fokjGfoyxy1VorLfC8sWFQ/2hcpIcLo/cc
         YDlD/op2GxIoXK1CP5So8CivfpIFWLPLKmk3hZUkHlQFr6bVCfDwqVCUTQB7rAozTtCQ
         qPGFyDTH+1CqJEbPLaNi1kjhSiwRiz8ATQsDXAK0tfkS9eJW1ZHjNtDTs8R+cKyq0nmu
         p/TCDCSqNCfmQZ1qtOwvgRI4OpugPQ/Eu5ywrNfnUL4ZGOHYbDT/Cg9QW02XukpQl5Yr
         jXJFo405KvI5112dWYYB3o6IluAjyMbEvo/VYZJrhm8kLvejysbv/M6eUTwOXAm7CPzx
         bzuw==
X-Forwarded-Encrypted: i=1; AL+hErHO4tQuKw2aJQLTycz8bzELitXS9ySSlWCMRyIr7mRgL3UkvinWug5mtj9bt4rXL483YxhC0iJ0cOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyEZnjs64BoQmlRq75NcdrI6Yc1ZBynx/x+4fuYLTQchm88vuA
	cQpX664OXTvtw3VWcyxEJbOiC4IaDZQapHimXDdz5Rs0ainWGnm+1SV7s4obIN/9qcvJ6q/DohZ
	IlpwsKSsWMGXWuFhSlTS5ySoE9kdfgm0=
X-Gm-Gg: AZFdTZe+PvRWb6slCnfvJUD5HcTpbiKCIjqJ8rqNwSd/yqhb784voZltdq7e1Y29qzf
	kE6qFwlURu+854jYX1NmPtyW1sHOhiO3vE6E7T1GM0fGbW0hgIIQdXvWiWDozTtVd/s/GNX1F0P
	GEClzJ9yhAOEcX1bDePEM0qTH35fNPdoPWotBgz48Qgeg43qWxmGa89AjpDxOrHbEV/DQ0QM4re
	/lCUrKWpVQpItSrBIz9xZNsfjqbBWKucrcpT8auQG10EIw18oM06ktdtgvRixHZZIBWJ2JwC3s3
	asj9AFzST25dysvAl8Cfu83MQ/YUDYSsXvsAvU7wK1kSrCQ2/vBWUSM9QYkTwPHoR10XL3ebB3Q
	P/HZBC6xAXl3p/CtZDP/YvzMvy63GbZq+LIz0v54Hao3vRiXT4+ySWQy2SPr36C8dPtFeH6CSKw
	==
X-Received: by 2002:a05:6808:8412:b0:4b5:7880:14ef with SMTP id
 5614622812f47-58542d0093fmr90407b6e.6.1797632542657; Fri, 18 Dec 2026
 14:22:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:22:11 -0300
X-Gm-Features: Aa3M54qHu8_hWQYZhjoFhcGRXoaehdyGeM_-Z_YcGL0o5tnQ1aac9KUEV8Mr61U
Message-ID: <CAGSyskUKQHbtG=L=drv0fkkrN7nAzJ2ttcqgPea=eCq2Q=JEmw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
>
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
>
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
>
>     sysfs: cannot create duplicate filename '/devices/virtual/console/net=
cons_target_0'
>
> and the target gets no directory there, so its loglevel can't be set.
>
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole=3D are created first, so cmdline<N> still has index N.
>
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
>
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
>
> The netconsole selftests still pass.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
> Fixes: 0d97bae9abbe ("netconsole: register one console per target")
> Signed-off-by: Chris Down <chris@chrisdown.name>

I would have kept the console name as netcons0 (without the
underscore), but I guess that is just a personal preference :)

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
