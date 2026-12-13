Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173911;
	b=Kl5AMTfdpemmo29Qk3xYgv4TLH/AtZDBiR5vht7uvMhFWZoXo+3nViBZSnTirL3raTK5
	 BLJEv4oWghQJK/hBkiy8mn++q3WTnEyJ44i6vwF8YeCdd2UOvlNPW3UHYKYKuqh81lfoD
	 ZawQxNQElrRUI2bUnS0UkH+QXIF6xLnCoZg5Hn/K8TIH2gDWzNDjPPSp4w0IK+vCcY00R
	 lbBusqPZsa0QB9knO6NjI3Kc8QYljtJaLwQIFX+NSrQB/VQ5962kl+Un/HR0o94hHldLd
	 3Ir6HSJFo/8QBKxyEN55ZmuJinenaUv5r7uLQTEG9QXL+/rCP+NBs082uIh7doTQnHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
	b=CMvtFu/l/siDC9B1XpX7zFZ6WJgmfDlGc+JuwDSiJ9A9e0Ri7SaIDRWm4c/d+v5JZoDr
	 E6JoEYuBu9lck9Ku965Vk/lEIPDHh6u4+Hbw3kluwroU8qrA/lMfSN113s46ZnUD5DWZ6
	 eUqzQ84DNz7vUsWk7D98tTx6sn6KgOKyIEl7mWAn9BuSEXyP/1IVvlVbjy36/lHFWKSeD
	 uy+rNhhrRWWuqjuMbnE/2Z879Y9Wps8V0p+026MIL+oGVNuPXpmgKwlDFaN+OkCf5Bw/F
	 L/77OptQOVG7A7p2654D0QBWjhqJarL1l3MDFBV0TLwOxjCPGFS6mWR8Ppd2oq3T68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C19606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C19606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b945cc4a6so1681991eaf.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173910; x=1797778710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=BdfWTeIi0u6puxnD/7aDUf45Pf8znU412yxmknXihgLk7vB355/8Iu1sQ1IUgBSoSz
         RJ+jMbTD6y8H5r8YXzEeo6IHwyrIEuxPmLC13FHujHOTFbjz28T6CXKJfBQLx03aGEwc
         tz/0EAzwwPL1A5p+sp3q6xu/ilK0eJXn7quOON32a8iGzqYGcUxml6ZXyNGz9cteKoXe
         ypRRyn+sAxqTzRNW0RIG7AayVZzM6nhhcnaYjVNA1+r4J1+F6Z7wfswiBZw2af7tRCd2
         O0ZbcBMHBpaJCOi6ZFVaXVd/+RkkaEAbUSOt7fZrovo8K42nV3vf1lgwyFPNtf0FtYp3
         94Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173910; x=1797778710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=1dG1Q9oAkvg8Ed3nMPPnHZ3JV5E/KErHalqO22eWbwjSbi++Lzykvw5qdFopIInFtm
         hA5msp6apMdSYJxycTxPjQaE+atrFnmT7paDIm2rHkWw1FjMDis3bdCUQ0Jl13AJiZHJ
         /lz0xtIu1RcX8K6jzpDLfHI3ZE0wBDwXxxEkHEQSUA+FvaEfEONPCNfhrUkm12JjoAXJ
         ScYIzUbqAiGYyCDeqc1Yu7KrtINBUBFlcCnpFKv1Q9YZk6K3rTlUjh4m+H6V1SS1HyF4
         14ME5yXAeDiyBFz8kYxNjlqkAxHGiHuj/7Ra3JG+aPCF887dDMT401XJMyzXI92sOwBf
         1Mrw==
X-Forwarded-Encrypted: i=1; AL+hErEkLH2m/kjgbC5LbzakpzDgZ2TKZAbR3ahZL7nCjAhz81AE8oUaSTfsaArnLgWh1rxdhgxHdugSPGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ib70ayQ0YI8jCc+DqRXNoYmnDi/r8BgcdvUTp0WGLdSk6K+UY
	FqXX3BmRzfyBVN+nRIJ61/TgcQHllBu6dWD7DD8lgXav5y20jeD+gbf5
X-Gm-Gg: AZFdTZd4JbgZ6OLRi5Ryp1FgX2B9QlrLQ5P/14cFF7/ypYTdVO2CGDyiNirQTKxZBzE
	aWn9hBDGw33yaqQ9HOT7jbQADeIT983u2JJoxKAIOrr1Nm8jERtPFSyz6yRSYNZBjOn+0CPH0Ds
	3ipCrFuzfJRHsgPmhk2JsQy2dbIqbbaWgQJ3po1flt9oYNahd6IIQD6fQt3FY/tvHtk0UDt4kKT
	q6uGylL7g5ztQLsULGiUH25qu73hICMImUmbtRtLnl66zjldnBTHhOkb7pKsXuVaFw//Z0sKPRZ
	TIZR9+jh2NzJanp3CacRSfMX6LN0WjMhgi+BgwyenN1HGLEdajIaSYD7Ti9fAwxlXjf6e6TsS/h
	+glDsj9jrmdV+GGtT8nQogD4Pb7X0+OrOOtmZxY/TMfcUPKt2IHhTrAb5RfVWQPtt+VO2kc/qww
	PRfC52Hh4Q4nEfmrWC0N/SLMalLBwe1shBA1V3CaHSItDHMZy1sPcz6ZBzowo6+SHNfhOYV9DY1
	jkiANlkPXRaUoBkNGlhr48LF0dtYeR6ONExwYsb+ddWrMr28FroxKY7nCt+tDU4yUEzLF8rbD7E
	sXmQw/06MDkDw9IaYsHoN1ginttqcjaRUQgAigS4PfyONyWkuLfeWIrkpVejkqu+HUiR/QQx8LY
	RojVmbwQgZWN25ox2VANsDJcISdoFWpiXOwK4Pt9IG9g/tmLEk/qeu7E=
X-Received: by 2002:a05:6820:2016:b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c5fc9d404mr3764467eaf.65.1797173910024;
        Sun, 13 Dec 2026 06:58:30 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3473216a34.19.2026.12.13.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:29 -0800 (PST)
Date: Sun, 13 Dec 2026 15:58:18 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-ID: <ax6yivwZA0cTIWIc@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140538.d235cdb9ec748da8@gmail.com>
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
In-Reply-To: <20261213140538.d235cdb9ec748da8@gmail.com>

On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> pages match a registered shmem buffer still returns
> UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> buffer index and offset in iod->addr with the server's buffer address,
> while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> The server decodes a bogus buffer index: kublk fails the write with
> -EINVAL when the index is invalid, or if the bogus index hits a
> registered buffer, the server silently writes wrong data from that
> buffer.
> 
> Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> Documentation/block/ublk.rst.
> 
> Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Ming Lei <tom.leiming@gmail.com>
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>
> ---
> v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
> instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> corruption when a bogus index hits a registered buffer, and document in
> Documentation/block/ublk.rst.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>


Thanks,
Ming
