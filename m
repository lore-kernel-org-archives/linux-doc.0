Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898423;
	b=wI6UWTJ+I/B3Tu+Ow9gd1omjTGfEobYGTlyn96BUhVna+OUmFF4Nxx2estLyOoBgxvWw
	 4OwxiR8Acf7m8fsoiSmTu8Tyke469ocMd01I3Pwr5B2HJJaaokASXl8dv56b6wlZHfg1W
	 LzZAeJUJCHr6tN4vkYf8PBlmlbd9yTWOOwt5OVVp9HKbf3Mw2G/Fav5uyJC+CB0ChG3SM
	 +bRqsKMQTdPU4CDYcjNhNVi8i867WYcub5376ONTcyrGbpPSkjLyz+W4NADgQlWMQNlJL
	 7aHxdvzBi432EIvCYso6UsMQ+U52v9L1XtfQamIptpmY5Zklw5g5ZAeFwy1Yz+7DQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898423;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
	b=38Kifw7u2gcNMwq0ISaGwOaiZ3vZhJrh+BUT6MEunvEdXsZu/kU8CgqfRO1qmBwbyKTG
	 4EERtXZTFKWLn31t1bHtWyPbaayEtqR6Yi5u7o3dFkthWKf+sxWzrsAQbXUUuLbVosUpO
	 w0pfbUJ0J24sGt+f0xhlBJHNiAOl/UrzZ3moo2GSaqYAc3xhfOGQqNhfX407qhOF29SaO
	 KcqDCfnR+pG08x0ppCgl8DeAzMOv8crcm3x+PmMmSh2pWAVottpYgp+NpFQufSsjLJdZ5
	 9dULIc9eb3hcSo86ikbly7AKQiBD5CsujLAY1l/JSLKGYvDcTziailrEoIcOeXCVE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E35606A323
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E35606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f046d57d99so615575e0c.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898422; x=1797503222;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
        b=FXc6qtpyTfSYFSE+BK41o8YjZlL30XKTU1ktX1XpElWGPJXLBtKVY+lUYLUwvWqY09
         X6jyaAtzGjdd4DdtWH+SolxB5aoxD2JOii9VXCIUN1QXe194AlJp3g/ZEgqsR9HXGfZS
         Qvg0dgzp7pMWXwNTxgQVs4HSdqLnT0ahftMiE5fw0Vtdv/nZPz98hFtsf0yJ7MEMIpWk
         TC5WNvW6MtnokMFqYVL7nQ0sqY5ANDN0zFjc70TUvFFzuTU9X7vLAkL4jUxf2QDkNjEr
         WZNjxmF233+g/TAofkJSLOxtMfk8rDas1vuchYJIfPiDV8bHctx7SGZL7+I9wOdaHf06
         iEUQ==
X-Forwarded-Encrypted: i=1; AL+hErGllIymnoYQXQ4NeZz1JLwKU/lGr5umZbW/YvsIFcF1kgqPZM8Z4sGdROw9IUq4+rMMDdtYhoN76Ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfM/ZVtr+Ynm7/iE6hwwBh4IeLLlKAKMhLioEJBSWYgvPEoSh8
	21mDNU39vugEQKHMCsmHamu1dfsuRxayI11CVM4Zx+yXztkism+GGCUsFzH8ixLp
X-Gm-Gg: AZFdTZey7y+feR1pq6ivajWG79hVG+ZfSM4DCun3VyGudaqMUpCUTEEQfProTQLy82H
	qZFS+ISfo3WyFk6AZyxwBM2ZamQasLRPOtaRlfDS11Iux28/n1N/betFg6i6KyvYblFqmHlgi+m
	r5er1Vl10bQtit4YdmDG6s1n0m8ErVJ9K50GMgtQAFqYe32Xh7G6DWNXxbY0UrYDim9GAYw4a4j
	rtR71NnM4ubq8kQL19eNOqdW078Ldpg2aq1DRpHx2vN02w2X+ZGHn6nI7Pm2KSt12Vybg5Qb3tf
	LvLmStvpNn8UbzQS9dkpaFzNRkw9Dnv5pAgbHBOIiUBmHHqJuZYGoMJw44H0BJ8POMLHy594OxX
	zlov4dVu9zCL3tyXS6oI7PZuZY63ENezbSVyFrYo0Dy8woMochmk76OtJXYsVukDmt0wbubC3Fg
	WVr4jxLgdwoirwBZjEwv6JD9DeW65FLVxdmJF2Lbp7oQ8n6HhrLnSSMZWFs7TGeOmhXpWWTBFrf
	c3cGucz0IW+2FSMW8R1Oil/5qGM53c5lRXuk34fKYiCednFxdQrIzE2ZgwYjHpTvRUHNGtLPrLI
	pucrJa24XugLZp0b3dSZebOua47cFCGysM6OPLm+m+LxhfwND/4/zDe741eeviuASjs=
X-Received: by 2002:a05:6122:e267:b0:5f0:4722:1432 with SMTP id 71dfb90a1353d-5f0532900f0mr2902985e0c.12.1796898421826;
        Thu, 10 Dec 2026 02:27:01 -0800 (PST)
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com. [209.85.222.51])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a110244b53sm1620132241.3.2026.12.10.02.27.00
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:27:01 -0800 (PST)
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso637068241.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:27:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEncjIHvYG9Kl4N7MtxVK2tAn0GCWDMFxKdv+SdlVGUIBiRDTWVzXZaUALJsqmSLzJtaOU5A2w5PUM=@vger.kernel.org
X-Received: by 2002:a05:6102:943:b0:7cc:2daa:90ee with SMTP id
 ada2fe7eead31-7db48ee0944mr3708124137.15.1796898420737; Thu, 10 Dec 2026
 02:27:00 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210101755.2043272-1-johan@kernel.org>
In-Reply-To: <20261210101755.2043272-1-johan@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 10 Dec 2026 11:26:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qbvGzhBtuXMYY9xNJzvqhwMeCuYFxt3ie0ZdyJ7v0kAIu4qu8reiSOxjo
Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
Subject: Re: [PATCH] docs: security-bugs: add key points section
To: Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, security@kernel.org, Willy Tarreau <w@1wt.eu>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Johan,

On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:
> Add an introductory key points (tl;dr) section to highlight some
> important but commonly overlooked instructions when reporting potential
> security issues.
>
> Acked-by: Willy Tarreau <w@1wt.eu>
> Signed-off-by: Johan Hovold <johan@kernel.org>

Thanks for your patch!

> --- a/Documentation/process/security-bugs.rst
> +++ b/Documentation/process/security-bugs.rst
> @@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
>  disclosed as quickly as possible. If you are a maintainer and received
>  a report, there is a section dedicated to you below.
>
> +Key points (tl;dr)

Upper-case "TL;DR" is more common.

> +------------------
> +* Always verify findings against Documentation/process/threat-model.rst
> +* Always verify findings against mainline (or latest kernel.org stable)
> +* Always include a properly formatted patch with LLM-assisted reports

Shouldn't LLM-assisted reports be optional?

> +* Always send reports in plain text
> +* Always CC maintainers
> +* Never send exploit information to a public list
> +* Never CC the security team when sending messages to a public list
> +* Make sure to read the rest of this document
> +
>  What qualifies as a security bug
>  --------------------------------

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
