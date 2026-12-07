Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639056;
	b=Yh5Gb1kz/VBH+DVfbQ+EQi7T90gLVUTmWS69k1wvhnAFa6ZBuPBF6zA0M08wtmUlDwJv
	 Gs4RR0/KSatSBUR8LOIqsr3tz0fYgqE2rQXjH6bwujuGowTOueE916aunQm3/sLCtKioY
	 k38ng9QV9XlHCo4RYYNr/IaEfw1TTRyiu5ec7ybu4Gx+fIOGl96Wzn5SHy0hbY1UkzEx7
	 8QFOwYPgTGOXNweqoHavDPHN9wo4IStZhwYBpT3IUnOrY2ARS3sw7nDmIhXLLbv1L2CTO
	 OlzJRh4CxB6HewGWVkMxwBUzY9rR721HLcXYguriuM+g1MgROZMWr40U8f4AQACaXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
	b=lIRMOzWzVsyivgf3Azfoyk9s885UGEgiLvSuFd9CjnqFaD8Y2K6MAIek8lq3xOYXgiBZ
	 20TSC509LFG7Zgmg8ojo2h/2bly7dJIwrdyUFkdIS5/j0iu99DWX9wonuQIVdqmyIwg35
	 qNrbN/uvKYXU0BbVg247FPMxFMt2Ir8dKrsxooMEn9kYA4wTfKLSzArUj97UcEBxLnNnb
	 0NKKa22H99Jqhmc59LEg4E7+5xFbsE1HKc4kE073Qf9XPM147ZVOILXxsEt2gbrnLDzHO
	 b4I+PrlGqHeyfTabbbCvVe5/91nOVle27Xr4PxH1cgYe9yix9zq4HK3lbUGCBWVZ/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5407C606A324
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 10:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5407C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso2954576f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 02:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639055; x=1797243855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=WtWrR4jPp3g/nu1pmpSqjcxiudi7HN9xCWVo2IT/bMDCoYsTuSNsIb3YAogrofvDPE
         Hvab1PJceqihd4gbE1oUp4rnxsk3k/L+5gISlIpya6okMjk9eIkcQYmQN7PmNLNOIdS2
         io1QB8SswwLDKK/80O1UGnK3dLk1ar3AxFa5/YsrZ7oUcRb2Kg1bAcnUsJi87gX1gA0c
         gS/CDcitbMZyhZYh2wFzofN4+feBP5URGouKANstp+YMTRfep/rHehiP0gjm/RQpHDM6
         v7aVg7a0ZW9T0dXHyndRGHI4/kKc8bgMCFuCmyCrCQVCVJrLi1hQHpcfjK72npd10plM
         ocMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639055; x=1797243855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=nb/rM2mggm1TRFk3waAFVyUrrzW8yvqSlgfrHy3/R9vWwc7Xj/E1xdyQi9JGc6ncLP
         +TuwE5aGVsidHmAhUaZcZMLZwyjsWShgmSQnCpSwk7j9zbRvXtP3YrT9OxJcYTNUjhGG
         priMukmW9VK3t4khKhMDCNh84r0Tr1xBiu4k4Nibj84FbB3X4vB3EJ4c0HVBiudg9T62
         LJLMsdg7cRSRpvpj3I5e0b0wZxOnJzLVxDOdczwfP6UBjLi4PZM5g4CcvHqfZZQGQiO8
         FaavHol37q7c+tA/QBYxfMXzoZ/LjFRiUQKFL7RVAPYLExmozFYe+rase/e3fznHHMkG
         g/YA==
X-Forwarded-Encrypted: i=1; AL+hErGhjqeYtFSlOxnU2rDwc3uBWwz6bVQRpheWnXmxMYRS+V5Krqw2PKclesfT2+SbX6nWWa8qyFfnaDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYWsrcYWpRWkjjtP358vyOijE0SrPzvNPxME4nAitmQ8ZU/HuZ
	riDlpwDe+QfrXAYS2ZrMyl8uBjDqr7dqdQbk6nlMpIax5HdcrCoqvqOO
X-Gm-Gg: AZFdTZdiQcubYtoq87bAiuuTq57JZ5R2+hIixN8jbLgkn4EtKYeTju8Y3XDdI0usSK+
	ZwpXN5stx3VxhuyaAAkJFD2ahXVKuUHvCqKv9Rg5UX2jv8xe/c/gpKeLa8pkvd4YGCaFNFaVG4L
	kFzRD7q6KKqCmQw///wNn3tPducuuHjxBEM5u/925u+F3xqZgEVLqPxJOwm0cI2qZ0PvqXk8PNo
	cSpqXh1n+9O3b5S4nhEK9KkbWtclQo7fJiZfdE/pIFPsaIqfKzihW90WPttjyis+rptS1ZNDuVC
	cIjw/h2c+S1uYQ3zwrTi5S253IaHjwEYpb3C2Zx2L4j9EncKzMKlEx+NkEF2wHDi06jM1ULmNjI
	bMuleOyDO19Jy6ZyIMbHddJuSepawGVXYTq83h8R4YNXOlDQZlffq9nWy7XQ42j87WxFkrYf4VZ
	Gfv5Ej2CJ4Dw62m3NKgQ55kl2HDzVMQpJEmgOMql3QRubczOYyJWb2GJ4TnaCVeDPEeEvwGawuk
	WYYPh4dikPCw4HFHLy4PDYHpMrJkDbI3lv83KlVnAg50kn5HR4L/3E5G1E6MBwXcQN9PXE6i/N9
	scppZ2tMuLdeoEm3DR4k9aXO2TdkArxh4w139i7JqupOLQP16sXYtls=
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr17126334f8f.57.1796639054672;
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22799093f8f.15.2026.12.07.02.24.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Message-ID: <b971353e-396f-4d62-940c-3ecb13f66675@gmail.com>
Date: Mon, 7 Dec 2026 11:24:12 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/6] mm/slab: Support disabling
 KMALLOC_PARTITION_CACHES at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
> cache and spreads allocations across them. That costs a fair bit of
> memory: Harry measured about 18 MiB more slab memory after boot on a 64
> CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
> at build time.
> 
> Add partition and nopartition options to slab_hardening=. Partitioning
> is still enabled by default on kernels built with
> CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
> normal caches rather than being created.
> 
> Unlike SLAB_BUCKETS, the config option still decides whether the code is
> built, because with it every kmalloc() call passes a token and picks a
> partition from it. Kernels built without it shouldn't have to pay for
> that, so partitioning can only be turned on at boot where it's built in.
> 
> Let's leave kmalloc_type() unchanged since each index simply resolves to
> the same cache when partitioning is off.
> 
> Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
