Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697034;
	b=K5Tnp+aNh4bPBmllUbVfJ48n0bT7i+eRtOqjkBTmT+IoTi6Lb4pE7e0sEgwvsZxWQ5y3
	 P25MdZysmGWcZK8qd3ubiYrNhuNZNQatcebtYCcQHajBEq7sVPMvQxlB+CuU7KX3CisTN
	 hduknNX2oTqCShLbhem+jWSt14GZnfpR41D5ptevVdxrSb7+KMfszsRYYqPN/ChoRSrX9
	 izF2zMnHe8yVQyDr+5wer8AnzZGSRH6ji8wW+/+buGdXqsIUNhWvP8cgzqbJvOMI58JJe
	 OYDA/NCJGcCkgmo/trkwHOYaXED8WKQk2NGUPNkfCX+aSU8Nx1Th3PniI44hbzOHblw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
	b=vCTbaMHfXDHH9WnCbGTMbkHgswKU3HDtTo1RCrmejObhDV76pLJ93bjEsDSaF2K0WxFm
	 px19PUHvM1iCdWNNYuBomYjNwsRPwd4MJLVaaUq/QHfimKXPcL9MnC5lseMBk5CnG8B/S
	 ENP5FWoTJcgO7jZr/3hJGf+ctFT/CDlmWUIHY7KCh3FUDBc7Ov0GP52EO0v4YdmhaJvPU
	 5MjbTWeKhqJ7GwUY0FdiXBJgzXK519g9ySDEHaThXTqDn3VuG64h6e6VScXL0PsieXzHw
	 Fwy59FtSnKTNfNWf6huh/RLWiECBMs/FxpRC3Y/1mcYrndohixhkxUpQ+rlixO0hvmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8308606A334
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8308606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c53f6d81a6so263442e87.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697032; cv=none;
        d=google.com; s=arc-20260327;
        b=cV3aHcQzDj57cn+AnJ1BUnuPzN9X9Nu0mG/ZmzwXqAlTCjKiMaGC/tkaVYDveoeH6+
         MjM5udEecI7rc20tmwEhfSHcipsZ/K6P0jWMIaq57jp9UTuZdyLT5BMfzjuooQ8pHdnR
         X2E7NsDTrg5jDm5idSmfmM2STtx7lUWO4S/VZKpNf7pMbWItMOb/7Jqe+pLbZRf4E0uX
         LStvCd/x51xaQMr9JZQYwvGpv6vkiKGSkhtLctE0pHfTl5dmFF3nvJGb/kYFp6M7fxJt
         9SzUdvtswPr3Os3Ir/aOhpIuGbFhy3S3CAMUGwJ5A6n2xzXlwe/MGWvOOj1ZSkKHB6Q6
         XUPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        fh=M+xDI2ULlD4LByKvT+BMJ1CuQjhWioBuoX3yBwn4mfE=;
        b=Ns8Llo8w3pmdqmH7EkQeyeH5zS18nnEvz0Ru5PsRL97H+njCn4WQQ4O2psFHWDuONC
         b0WGvOe9FCtKc4/bDTzV4roYsPn8enQ4EeqWJ5DqKCmgntMYyfyvlqS/t4+8swWtCvSR
         eEttJkO9Kg5r1Pk1n/mfivLO5e9i06Etd7k5bRZaImo9KgD+gYmnVSXoohUiWf12WBjM
         4t/oepSIta3xxFTycj617n6pRNF2DG7O9D+0dGsrYuBeR6UUs/SWvb6YvBQ6FfS/vB08
         fOJ1JvVw2o47+KfQ2PItGRrR/xGOTCxhFxc94ZS40Xc5TORaK+1xmF0nrfSyNuI90Zev
         FrUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697032; x=1798301832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=FuhlF16Ewezo0D9YLh7yIZ1o2oa5oNLtOLFsypse8bu+gJ84s/WeA8iqS0n3mTe3T/
         /I8bCGNWAodsiUWrRd7RynH3lqRTvRx1Nht6+MhX5AWieb7LhzmG4kRLfTk6rzQgXOgs
         7/j6joRLnviX+ewBvcSH1JzCt18y0bN3h9zmLa6YZWYcGKXBLt4s7P0cMLobN8rG5q0w
         ofIJA+zz/QofqfDNXI9dJB+8lRZcu90AwFh34q1UxBPQ776tDD8NpvoF/giLbxxlIU+z
         6YidYCZROL/kNx+FleiORXzk0ATcwvzu2b/flAya/L2w9BqSlXpVGoziQhM5URfYDZDc
         SjoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697032; x=1798301832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=MwsB2fl0E5ik1eD69JBhaWn6JaMlhGxNYTh6cWti/JYUd0szVUi768QQFeVRbE9lvH
         GfqMCFZ/90ebOEuEnYF6rWAI/nf/XAcRxxLUtMayKEl9bP+QI5BZoQycVRXM80EgyJDJ
         sOuynw4G2OO5dgqwEijn4WzNSOR7ezIKRf3bzyp1Qk0vc1AaV5sgrFhl0GNPUuUUzFJL
         FxlBapjh9cSs7Fxv7QLEBGJgKaYF62cMHtU074p1tIO+EV4zSCQOnERil4U82BsCRyXS
         QmJgHOgo3nVOsBi+han4RlacDTxPzK8AOQ6t0+iMtqZta7CWEhN4L8JpGFs3nJc4MEYc
         YsCg==
X-Forwarded-Encrypted: i=1; AL+hErFNzUObnZBzJYk8c7i6MWDnXIhC6mX0XWNNM9pkzuDY1j4aFaBHy7IueG7+9gaGt1KIKsGfeRqu4DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdHKOS6Y0JKvQAaxMcgJPcaqRzG0+QXo/K7PYO3KWvOriDXlGh
	tda9Ox8g920upEgs1cYBVpqLMEpmix21WAqdCQLb3n2h7DwDiEvELNANAcU6b46ma28j/pOKxw9
	gHlByzS8DYN5gp/HjFb/Ho4z4JS4ze48=
X-Gm-Gg: AZFdTZf5H0ecnTsL9eKzUnp4b1bXPr4yB/lK8EOugNbnOBL5lcbR+8FEQxe3PMhrRIo
	E9yMK8U2G2NKjVvFkcrLNoSer0q1w7K9ylilrAQS4FhPhvgoDmH9+uKROTLNqJ7i1HmFz1W40+I
	J34lfv9V+KEMvFnzo6FSFSM7MQT7nc6sUt5SRoyjqXtVeAN1JVddhjFdYjyN0V5gYw98M/ybOjo
	lg3qoBJjuBiZdwtP7glzD4Cd4q9HIjrvLJe/tqcme25m69NU9JSqX+cawUyohcPHeVPAkCnXTpy
	Aml1Sztrj3PEQKTLbihF92J26DTmCmGmVrut2GgEad8Cr8dSddVM+//t/pP60SJD2Meqaqex1xp
	/BCMn66yK5Vl2PV1NepKmen8euYktmI2NpH8qscbjA2th7vzxJMtn0vOcOD49eUrEd3IEZX3Exk
	oxV8ir6fCKIW920Fjs6fbEVebMn5URbBcvOLi6a3ce0/Q2NZPpLzm/Y8O5ewyWPeG2qXKinMYPG
	iuhPmVmTYxh52DhVcSjAZF0DT1Jkh49rPgXpIPxTnN0/6Fao2wvCp1vLuKSw3f+rwmLF/D8qnWK
	SCmPMQcIWduW3kz77GuzMYCG3mAkKm7YDXcOL5Iu
X-Received: by 2002:a05:6512:3182:b0:5c3:7e6a:2e6c with SMTP id
 2adb3069b0e04-5c58073a89amr452875e87.0.1797697031529; Sat, 19 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
 <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com> <20261219165142.0b80fcd6@foz.lan>
In-Reply-To: <20261219165142.0b80fcd6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 17:17:00 +0100
X-Gm-Features: Aa3M54rlxIOnWvhN5USZ5xyZOJWtH2heM0ZCMlAK8A4iaaG6H1brh9OY7svqhdk
Message-ID: <CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:51=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> The conversion into a table was intentional: it is easier seeing it
> as a table than as a list. It also makes easier to use the javascript
> to filter it.

I was referring to the anchors going away, not the table, i.e. it
isn't clear from your patch if that was intentional or not, or whether
it was considered or not, and thus I replied here asking about the
anchors.

> The description is a lot bigger than the actual fix, and it was very
> confusing to read. Just 3 or 4 lines of text would probably be enough
> to describe what the patch is intended to do.

4 lines are not enough for such a patch: 4 lines is already the first
paragraph + link that just answers the "why" of the patch. Then one
has to describe the solution at least a bit and so on, so it cannot be
that short, but I will shorten it.

(By the way, a diff being short or large doesn't imply the commit
message should be short or large...)

Cheers,
Miguel
