Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553660;
	b=OK9QrAP2M9R8M5lEBkD6lBbXfZ6yc5A9uylSrF7CFSz+hrpGHo7xCMu1h1gSf+X4QHhE
	 Z9dcuaxjyHIR2zQtUzq340K4of0/zVqhbSS1YipPxWypJprlkFNeSv1BA14i7xqSf0DK5
	 vrLD3Vtnbj23xEP9sE5CWggJA2cXptkhm2ZECpUYFgIXtVYds77XHJszZuBC/eq0CMw9a
	 qnEJ+h++904a+YfVpejIzDY+reTiQojDkP+eR5niIrK0PpdAKd7SxZTpMQEafMXVk9F+L
	 s6Ugg3QgOHy6iD/qJFiiPodjnqZ3U9/6qkyiYMJRZjXuAvE8HCNdh0qA8iBupbVWD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
	b=SBJtRgkLt0Ts6uJGrnVuPs3HRJY6n1og2JJ3ZzhMKOkq5R31zP2ah0rVTcZZNySXAfi5
	 KBIxJYrzSSENjbqP7LCJbhUXI4VosRAvXtFWEJqkOZiFix/CGrDTr3cMQ1jEyMS5uH7GT
	 RAVEbS3Jc2SQ/102lUj6QyxL/9p75Qt1o0yxR8ImwybCtak9S3LYcrn8ufaa99SGuYmUK
	 ByFgKgoOkkM00FD+PZMaweLtR93SRJlmBSHSStR95J2JcyNCABTxPQYVHCWvzUl56KJPg
	 5mkEIEmHZC1mDc20T/CbMq7yizfeCPVsMFnRSklBViyr+azvpi9eEcSGifWez8D4eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SqBA6ES8;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9EE606A31D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 00:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SqBA6ES8
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c530a7692bcso207355166b.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 16:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797553658; x=1798158458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=SqBA6ES8Lhb9pttGRvDk4USXjYMbpwLqxjBNTOdBE5rOFHnzjjYi4w6xl4wQcDJ1O+
         pAvBPmmVAUixngxMJhfci5j2MU9XNny6rodKOG41FboVWscyViVCs2+2yZk09PeR94ku
         u4GwQmpclgn+iXtp49PbEwxTPWpe4KlTbKdeA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553658; x=1798158458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=HHJVLBKjyOBzXfns6fKCStIgsoQLyWgTWV0IXzF5xvi4IE36IBhaxrdxYX0n5i5hgp
         X+9kOenfJIHvR4/kX3hW+FqoirnTyKa48EXn1SM7ePH49PdjJ6GZ4NHI4ZsmENYRdPgs
         Zrh/Ho/FYtslL4dZSU+j0Min74qvDXCPCi1TQm2/bzP0vtUjo2pofk/kmJzFbVjW88JD
         UoKLu804xQ41RuIiSLbKcm8ObdL3/IeIPUszY/nnjf47uukigFAh4H0HgpYiBT4SO+6l
         hhM2Ys76gqRsqtvGefkMmD4AGHazEu1IEGFJvqpzg4kkYMI9iQ4DlsG5daRfiYwnMa7W
         /JCg==
X-Forwarded-Encrypted: i=1; AL+hErE3crlyR7Y2pM3dkUTTlXLcN5uFpL9bwB1rnGrTAyN0S2h6warvLkmF1ahi2Q80SP3OJ/R8I9ir7JI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfu1VDowEQ4ZQdrTqYfCjcquxCQ3YY/5eh2XCpuYM9+omSWfLA
	7U1XNnjjRUxcM+gDvrF2i7q7ofs2EELcMriHYL/Ed0TiZXImf+2HPuQGufHtPAqrdgLg+SYCFuC
	hAdkAfF6Z
X-Gm-Gg: AZFdTZfgWi09p2pXh+F5paaRxt/ZEGtQA14sG9Kq+55QwRLiF8iFF1uoyP9SuOl3Rsa
	dlZZTog2EhM3a3RzMsPPB9ep1XlZx4UfDw4iK/OL77C8aWzTqB+Ms3pXDXGoGrZlI1iJVizPUjN
	hG/1IhlM9dWhxbkS1Qjv1lAgAVk8R/wY5fZn7LjMHgQMeKu2AVHs4aZZzcTLBcdg081rc0nyOrF
	B+pOh2jLoWwd+K4OOAsVwiPSUd+8l/fmprLgPgGUJMIO6FSY67txzW86jwcgmn2pxdD5ukOx5FV
	bbTrKIO8FkxHFfTc+X6s+hzJjInJBG/8YDBM9xFYAMp9NjRBAu7E5kH1DkAFhdaxmlkrMJsge+J
	DUHVMTIa5FaCcmr1BqrmDxs/LMp0q0NUleIKsSJWT/ILB/mAOpBnwSGmeaTbbPaptPWF4Pgfsnk
	oBRcpMzitxrLjRn0aNs24Q9TA3rw3AueAk135PRJZvoTjVr1YBbjdAjmoxAzJaTqTAGSbBgHPa9
	2Abqn1TIPcpcpCfmQffGQogA/3boCXPPsrKSd4GcGYfvFAin0zKzpWrmuSO//xbOw/5TBedqsd5
	ZqOJfXEY0+GEJzBqxYfpja/S1wNsvVO0fOUnSsmVz9FpQLZDdeUKMvNnetSBy3jpoWRGCDqWGVI
	O1yeIGVO9BO6ijA==
X-Received: by 2002:a17:906:c10d:b0:c55:8852:5272 with SMTP id a640c23a62f3a-c56a37eee28mr251165866b.47.1797553657994;
        Thu, 17 Dec 2026 16:27:37 -0800 (PST)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com. [209.85.128.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f14867sm217490066b.85.2026.12.17.16.27.36
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:27:36 -0800 (PST)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13829135e9.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 16:27:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpdcd2yodFdDNYK/UMmAJcziRgwtsTTbVgpnbNVgwRu+lphNd9nsXxr/8mZoOARI36W5l+ojTKU+g=@vger.kernel.org
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bd9df4516emr55595565e9.2.1797553655959; Thu, 17 Dec 2026
 16:27:35 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217073956.16265-1-evers_chen@163.com>
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 16:27:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
X-Gm-Features: Aa3M54rJQI8KToNKS3zcWKKhdH8L--8s5BchnQWhSXlsDUxXKnGYkAzT5JL0sTQ
Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net, 
	gregkh@linuxfoundation.org, jirislaby@kernel.org, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net, 
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:40=E2=80=AFPM Xionggui Chen <evers_chen@163.com>=
 wrote:
>
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> The kgdboc documentation describes how to share a serial port with
> the system console. With nokgdbroundup, other CPUs keep running and
> can service receive interrupts on that port while kgdboc polls it.
>
> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
> eight boots when the UART interrupt and KGDB ran on different CPUs
> with roundup disabled. All eight attempts with roundup enabled
> succeeded.
>
> Recommend a dedicated serial port next to the description of console
> sharing so users can take this into account when configuring kgdboc.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>  Documentation/process/debugging/kgdb.rst | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/pro=
cess/debugging/kgdb.rst
> --- a/Documentation/process/debugging/kgdb.rst
> +++ b/Documentation/process/debugging/kgdb.rst
> @@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only m=
ake use of
>  ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
>  a built-in.
>
> +.. note::
> +
> +   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
> +   If you share the port with the system console, another CPU may
> +   handle receive interrupts and read characters intended for kgdboc.
> +   This can disrupt communication with GDB.

Hmmm. Documenting this here seems like it makes `nokgdbroundup` an
officially supported way to run kdb/kgdb. I'm not actually convinced
it is. In general, I wouldn't expect kdb/kgdb to work particularly
well in this mode. The debugger, for the most part, assumes that all
the CPUs are stopped. While things might sorta work OK if they're not,
I wouldn't rely on it and wouldn't suggest it to anyone.

Grepping for `nokgdbroundup` today shows zero hits in the
Documentation directory. The only hit is in code, which it looks
pretty clear that people shouldn't _really_ use this option unless
they're actively debugging roundup problems.

/*
 * If you are debugging a problem where roundup (the collection of
 * all other CPUs) is a problem [this should be extremely rare],
 * then use the nokgdbroundup option to avoid roundup. In that case
 * the other CPUs might interfere with your debugging context, so
 * use this with care:
 */

This makes it feel like this isn't truly a documented / expected way
to run kgdb, and thus it sorta feels like it doesn't belong in
Documentation? ...or it should be couched with a lot more warnings.

Maybe it would be better just to update the in-code comment warning
that if you use the option, you shouldn't use it together with a
console on the same serial port.

-Doug
