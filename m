Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586292;
	b=gN4tebMDj0vo1GQ1Cl1HrvmCfnpypU1hMB0J0edeLv3arbsgV2uqhkWR9PKGE8/FCqTf
	 YkoVoB1IGHkI4OSJNGzVOl95YQP4kdUIP1FGuHQLUhHn43iNgOsmRqsRGGbepW6s2t3vN
	 LNx/6rGQ3iSeHvxBJmmMr5zcYi/ywxI32u4jLFQnMQk5VHrzZfEpbN5LLe++jmpvR1PSS
	 /HxcXM6NtWAlV+1v4HquhKgBzhKAyUiM5siR1Flm7Z3ws5OH3dVbHFHbaJcQ0JejCQmI+
	 VXQNSrWbAuFHLf5wv+ah1w5X7aw4Vt3CBoBSyrdzRGHNLSkTkYUkRIsmHSnBJh6JHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
	b=wTeAab2lMc9mz51T1cdBdajC5zacnKDsGaea+uEkEwRQ9r5k9IFXffWSRiEccKVJewgW
	 0ws/3z2lE5gccbUp4MXRkE+cKiC8L+8/0jQoNgjExVDNWAuYn5KZzk3iUNO8ZqGg8Du8e
	 Dok+qYZ/w7ioyqKzNpkDACxYEIVgBGwrPYI/A8LL7wJOGKbjrzxIFcSgKTBRNuNlQgxmF
	 vJp785jGPDKJAMIXIxI9uaK6MiOwGrdFK6JM4JpVP6n48C55TX5dBAiRF1i/06RABr7Jv
	 uzIps2Q/42f+aRibmZHIgYcVpKQTIzscey4Jz0svqM/EP8Tzp7FYVAXW5YtS/kAxJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE26606A33E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE26606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NYRc1fMr
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so12548695e9.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797586290; x=1798191090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=NYRc1fMrMY7GPDuTiEsFmpqOAlNjBt1aoUynY0HDCLpR06CY2qwHAEPiAXA8R3hant
         56NboLNwbX/6gc/R6Xd7vPJNyx4BlNEdE8rrmKMDkGjITeMnox+RVofflG9y6lAhfDRV
         SFAs0Qusy63gfgT2H7IhQwgTytPJz862pWBzRYMTd2k83CBHEKgikDy0X15QstZEVF7z
         MZZI+rnia3MnspsmMD09A8SYIH426gENvAJgme3rCp8nvfS2IXSX137D/zBhg/rMvUSS
         tbkLtWEyWKehxAlDbqzAiqPWL9zvlGvkcY8soaBZzg5TcW4bkcVPWDnGu9iyLxkcGqit
         BX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586290; x=1798191090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkzdVcNEdYmdeEQ/L8oiqTsCw6eifYVPzmI8XpkseVs=;
        b=rTnR5xIpd9gWwQf+6uWlZ+Wn+a442HfjZqpN5tus1OgguObMNB79uxQE5mQgCYZ0PI
         H3z21aB4WGaM7yjy29xuWXzdUmjKUzJgdMvyPqvSRKaRCYbvpmUg/Xhu2La/N3yVH8U7
         hnpn+Bbp/ntBVM8zgjGJgUMN6KMPnj76nzGSts3jWortYwu9zYf91Wf/Um14DLQ8v8Vl
         Lih/uYRKvNoOoIddlC4xglpf10iJna8pPP5bZLnNqp/2+YIvWO2VFUJoe0vlzwmoCX0n
         3PMI2XVx5PNdCOpYBPhZ6kGnOH2s8zGP03GblatnmE1//ifU3Ji+++SKcgLgtDlvftrv
         qBTg==
X-Forwarded-Encrypted: i=1; AL+hErFUgphurUpfYE4OfZKpEWD/inO1og5Vh+1ks+l9dqVEBYJ3pozwUKZhtccDYnoNPs6nBhrZ44ReItc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW4jRthPjfkPZCccETNEEU/qMHf14Rx7l/ENInI15y2GiHn0DA
	UjPyuukLVUfCWAtGSqbAwITzWmt7KLNpdkH9RZ8NmzaZDVXiMRlPA1t6M1asVqyBl5o=
X-Gm-Gg: AZFdTZccRCR85uJZlZct5WZ3pHhzzMNJQVKbmrcNXUQfHrNEZYKxF5M+mRqi3ReSF7b
	KUiJl9TAEVUY1c73vPHWYjD1Ise0g5lJ5wTaUv5VU0MsrSB+3csWUN9Z/nANvLqWfQbiEoOXAY6
	rmyh+zyMd3QUBTpti7tzYyB5lUKmBqAR3gDBaknjwuemabjuebtR+YM3LU0Y0s9h8/Ook3uzzmB
	jSm2u7/BgUi5JVoaFnU01UTGrpIqxFNdjV5GXPPNCvY7Mqr9cAzmo0FzDDlcA+4c645B7schWCE
	tPWk0/TFsLCECrD6DGcyvz/5zgyk85LcTna2zqm7J75nvpTJvmeR9ae6966S+HPMDkR03y8B/S/
	EqE/nnwZRho1ne0TUdaH3Gva5ZPR+nWEOjthB7+LAuhvm0akZcoR+ejMZIu3Xb/2btHvhs6BiSP
	rTf6ML/Sxz+Rrbg1DFRs3F8OAL/iWOAdzNHKfib1y8hkB0NwHgv8OpE155DWZUyBVBVRwErptK1
	wXxULc8fYYmeBxh9bvpjULQLid7j945OS4UB+G1bJ+mIfhk7nCqOgj2vw1yS2F66qTPMWRLqj2u
	LteRWNF9ILv2NSDacEYfnyKTByjY1iEGt6YIu82a5nNl1EMd1OrJD/U+kKsS3ZOO9tJkdTT9XqH
	l57LgVc0xUX/COntwsrbFyGT5rLB/7CAzXrvXzAzh3OnOdEKq40M9ELDFbDTx1d7IddpfdDm1q2
	gNXdFuDPDCzH3fz3XQYUepMBHXs9xqHC8lpTWS
X-Received: by 2002:a05:600c:3144:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bda1f263b8mr65763525e9.10.1797586289835;
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm269088185e9.0.2026.12.18.01.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:31:29 -0800 (PST)
Date: Fri, 18 Dec 2026 09:31:27 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
	gregkh@linuxfoundation.org, jirislaby@kernel.org,
	dianders@chromium.org, skhan@linuxfoundation.org,
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org,
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
Message-ID: <ayT9bwODv9bu0WdD@aspen.lan>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218022301.31414-1-evers_chen@163.com>

On Fri, Dec 18, 2026 at 10:23:01AM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When debugging CPU roundup problems with nokgdbroundup, other CPUs
> continue to run while kgdboc polls the UART. If kgdboc shares the
> port with the system console, a UART interrupt handler on another
> CPU can consume incoming GDB packets before kgdboc reads them.
>
> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
> to connect in seven of eight boots when the UART interrupt and KGDB
> ran on different CPUs. With roundup enabled, all eight attempts
> succeeded.
>
> Expand the existing warning next to kgdb_do_roundup to mention
> this failure mode.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
> Changes in v2:
> - Move the warning from the kgdboc documentation to the existing
>   nokgdbroundup comment, as suggested by Doug Anderson.
>
>  kernel/debug/debug_core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
> --- a/kernel/debug/debug_core.c
> +++ b/kernel/debug/debug_core.c
> @@ -132,7 +132,11 @@
>   * all other CPUs) is a problem [this should be extremely rare],
>   * then use the nokgdbroundup option to avoid roundup. In that case
>   * the other CPUs might interfere with your debugging context, so
> - * use this with care:
> + * use this with care.
> + *
> + * With nokgdbroundup, avoid sharing a serial port between kgdboc
> + * and the system console. Another CPU may handle receive interrupts
> + * and consume characters intended for kgdboc.

This doesn't read quite right. Your patch is an extension of existing
warning (that other CPUs might interfer with your debugging
context) so making it an additional paragraph seems odd to me.

Also we don't need to describe the mechanism of failure. There are
multiple ways for this to break. Racing to read characters from the
FIFO is simply the easiest one to reproduce.

Something more like this would be better:

  In that case the other CPUs might interfere with your debugging
  context. In particular, sharing a serial port between kgdboc and the
  system console will almost certainly be unreliable or broken. Use
  this with care:


Daniel.

>   */
>  static int kgdb_do_roundup = 1;
>
>
