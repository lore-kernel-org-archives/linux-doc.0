Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264818;
	b=SW0YWt91Z33o9iKzGCCZfKmgWq27RX9I7woOHZvJFDo8BjdjA+LdmjPzSF2mNK0oUr1V
	 2Lf7xxVluOueruVczrrEJu+foUq7UG61WeRlOfIe8Dn32Ci9pF7opIRE8ai94+8sx7ABD
	 9CBxfgK3i+0LM5DxZDa4N/MyupUPXkvbG9Lmwa0njySqYsfH3Uy1We5iT9GxElplGSTpS
	 oK3eP69ALkBPVZs1QXbH6C59OcFiBMF9xPgF/OPLFXc68RqGRMhC7G9X4wPSW3K0+PK6m
	 MyEmmS0nyopV7yf/ebRWVwmyUQHq3csYeFwWa8+hnyO+AxnZEDhsp7SfLpv0ENbQJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=ay8T6zezW4aGWqnzDPNksmrnKTrdhDFyFAMwupehWq63k2Aksn0xnmPAFiNEiAkbHe96
	 SkmQlzHX1KS/Hhx/vvmbMJab3CsbHoaOVJJVAUE3TBFrgrhsy2ILIAYo9vPB//+YilVpD
	 bgCINSjwcm04wQUFGCBf/dbqYIX/emLDX7nYqX/DbGbamDXdVSpO47KQ5l8WoHQ/YFOd1
	 e+qA61SyYLvFmt2cDnzvdm2fWALU3+WdiRBoF/V10rna5cZsAGRqwsiGqf2+LfbdBTWZw
	 NB3VVLZ26pv+zhxK/L3PcTZs28VM4WnKI93r3qITvH5IQz9K6oi87GkhPQaJqkUBfnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A798606A330
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A798606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070781f63so6603400b3a.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=pWER/iTOtqV0rtwRpo7utPzaXSC8w2FbXIALxyKqb7ekpQ2X/sOAIXZzq5J9sHaGVS
         6fOULo300gNQyst7LiVAsG1sHM8Zrahk34qTEW12Dzl6DmcpV90CkLQL7cqxu4kz79Ks
         KvdLxFlNjG3cvYhrQusjs4ICP/h8FPRHZu9OD1oGEyqyJ6T8NdWboQ1nvkjfA1gDlaTE
         U4njgKN+JsHXX/MqOKIfHtS1Bn+mr9NWzUAoN7XY1I0XGp1K5Ke1AjK5hdgBhjcZfnEe
         RzvgadhHnZQ9w1byNl/038taDkE5SFojOD+in5MrVriDiA6dkv4O6Isn1AQ+bzKnieoC
         nLXw==
X-Forwarded-Encrypted: i=1; AL+hErEa+a7+ztMhNUuj5Mv3zIDzs/09JSz9p4UW5DkF21pZ79VGo6w8DSebwb0hDHTdLzC5hoCbz77Xwwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qr9P5MIebdLcqq5VFQqz99bdqx2NjX6moST859lRkD84gb8eA
	WgoXYm+y6/0xTa494HB6bLNyEIGhD1yGjcX1m6QyLN3BHjRIq5E4sFHKGvd+AIvvcQ==
X-Gm-Gg: AZFdTZeQF6Z+74nxgiVN887uoc884qwc/hG6LQ8ckbFFPD2sUk7sIxgjB/3jidb327x
	PkPgccgXDHTwJk0AtFV0RVcQ4zZyYf69Ya4LkGgtk+yAtsCIVpRr/+zgX9KtA4c2/YBuEG0rQpw
	YkA6GCcrNKQpbYEhVp37YKs7SfHjYUHTqI2r5jLNQ3c70wlfhi2KOOUjhyZiJyPovXx1qBmDzXs
	8G7Z9Te/kF37fQp25fzxT9oFc/KsGbZSGbh94V3kBBh0zKRzmGiI+bEHGIE3KgSyLuZvftZzKZW
	5eFRDMB3DOaJ9GlxSpxrXf+Obm/yOqaqPFliY7hma1iYAZsR9bDM7MMyJcxwENqUSNk08IXUA1G
	IZEfYz3uYXQo68eptNAnz0zSzqpDh+DaHRNlTyScm6oXwbxdvdunMYP6QNMxF1DlnK8QVNHq5r2
	thZB8vFPcZWwwihxSAaFRlalynXvjq/S68+o1YdsA7b3trGZhducRTJZh+tS+IpZE2U/h1HsCBz
	tOPejK/D2ljTDPVd9Lm4XgfQ56qLoTp627QlK1Df1IF4MYkN8rfH5IzSHfgfhyaPIxT1sh5OTkx
	UbqggekjE389RzRsbuILhqb5est+nEA1ym51An7QWNhZqVK/6XfYTLWxLM6NDWrkU270uw==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
