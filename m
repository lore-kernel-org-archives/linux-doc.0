Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730788;
	b=KRm9ZXHpvT4ny2BE2m9OpJmskYgli7Vi4AkAFElUmDr2tx9WoyiXNlxsNhbfayo8xHtT
	 V+vQ9N0jsaXqKd85AdqhVrEEqs3IJdUpsY4S+m0nFGK611JZgGkUG4RshWgX3t7sVAHKB
	 2sJW9MjNvEYvR5iSnauxP9f2nt3udhigiH8q3HLAHdqbuUz0h1eNgY0TvY8UJY94pinQm
	 QqU6Hjy6t53Fc900Kpa1fHMYwMh5Q3/ON9Dg2D4EvKvE5sohGSGgrpEsG2Zo/XJ0GkkTC
	 9f+Cx9pIFxSJ6Ish4tyiQ6piNeDo27wVaJagai+zhH1BIog+fFliFJWKMI/p9w1cZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LgTa2v+neR3s3/91OxMmL1HTeMCJ5GmNaY1bsWlPSkg=;
	b=zE6DdenToFS94/4fWmc9e8hH9aoWWZyCZTLuLDJ4JJflwW72QK8Gjep1BBep0Ckxr0bZ
	 AbmUPaMHdXyI8GCk09a+ToEiLlXKIF7M9OANprcB1cn1zpi3o1UvF6KsbsfaLAuaLBGBJ
	 6IhTENnSPeprhwb1rBJlSF3qKnBel1aycZkR0dHWJ1UahnAX4eBIQImyrvHaQR5CSp0Pe
	 1u/DMXs8zFjh1nMwHKz2mat9tg2qxtjHc9b8Ot+AgEvwN+jn2xhn60yKXSLiH/XiXErUO
	 VbL+/aY4x5cn087o0KKda4DGRcikN1aBY7sLdIWE3wZzlOsXNHNdhYMh1wHD7KiKOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko5STLj3;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535C2606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 11:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko5STLj3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so2719599a91.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 03:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730788; x=1797335588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LgTa2v+neR3s3/91OxMmL1HTeMCJ5GmNaY1bsWlPSkg=;
        b=Ko5STLj35oy8tACmyS0lFwWTHHoy0VegvWr/nrKTxWTSQzM6t18mSjLeqhZOZowH5E
         8OkZQ6pxqhMOFqS7dxadUyy13iS8EENPlsi48i65rr5IJXdURxwKb60wfjTvgl3O1WUV
         4ta7R7oxxBxklyhVZuUSi4Ie2YhIeRObU6aRMNfTLo9xOWAsZ6J7UASHulsMiCNcvokO
         rycGDUzrv9/9B5rOTBi0enNQ25NdRImnFcvqsEfSlMoi5S+4zxrot9FK7A2HqV9a2oMH
         D7o9CDWzl4x8Zkm32Ct5mF+LGrSGcHpRgfzrERilQhGlS4pWuXw9s33RTNSBQwUVE0da
         0Jvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730788; x=1797335588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgTa2v+neR3s3/91OxMmL1HTeMCJ5GmNaY1bsWlPSkg=;
        b=hnKPB3dkhY4EdVpJImfouwtSQ9nXFb4hSdiBbo8K6ygqiR1ooMIj4DKnUQEUi0ZiSd
         eMb/UoLVqLqPxNAjAVGsjgDjpXigsd4IanUTCXbqA5WZoVY2r2DyNEb9DlKWheP7/+4L
         32Rswu7vtCQD4tEphxtsajpdYJAO6Xy4B1R8x8v3GL3Mmwf3hgysKjDdGV/TGInhMG3f
         +Iws4JYy/Vws3vgf45PNrybDox6gIyf0EKcAhcWqeGklMdiN4/RN44k3ejV0BSV/Wrwn
         jMMDvepJrV8GdrNR/Esn53QhCn03FVA7QZ7jUtcNW0v2WoUK2KzF3nsFRLxSP2sYxNxi
         zeUA==
X-Gm-Message-State: AB4q+uFQ7EZcuDmS6p9F1WysFh+y+V5GwLsa0VhoAOyohMRNGzP8MfgQ
	4gUB3zcXVgVbTDBFg/Ie+xMvKRuwX/D+k2wKr7qmERIPAD7HECR6UZL8
X-Gm-Gg: AZFdTZduK173Y0A9zZHLC6iIjCqYWhFPbxtcA4gm5yY1y2OOtYZqiJLfFuzAHsBLMcR
	OWQi06wEHMSEG2a11+CceauNua8dmORdzw6v/mQx/FJ095o0TzxORO8/j9EbwcJ/SuYnrIVYG6k
	9dnBf2h7aTv8mZzNZXz8cgl6NYX5wh+R/20UZBbvKGHG85wuR2usD0KFYGfXypM9vW3djHmBe3F
	vaZlxpJQG1W+xMd9cvAkLbriAheYpMrsW7CJ4g7V+zVJuBJKqP5IZKe8eKmFEMhp9nIfRAjUUU9
	MAfv/Eg8yVYnLo4pLU8AsrjM6oeoEByezHT/9U/M/6KBw1iwy2jsOgMh0zt6FYVKmlU+ZDpEuo9
	LEB3wAe3juEHcg9ydnk8ToLVMaGg8GdHF3qy4CB+Z8UlvAOAmNEVLNY+iab+DLZrLzWm0FXkOhJ
	AqmDEb/Fw/bsYqs1LRU1Z+PWY0c6F3OJTlkEiyqaa35uSk0PfuGaGIxwQLQYOUfow8PCjCu5O/2
	HNn1MniXvMWMIycbnq2JXvj5zovdpMHKZBX2Atp3ZqIMdUHj+9AylZXZS4Q3QZBRg/ApIsrowT0
	lK9QkzFUML18PbCTJbx7BJhgA7PEYidrTwAt7m2Fch+/qQzSzh/zkriKpCkmIuvhGvZK51Yx
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr12408494a91.0.1796730787668;
        Tue, 08 Dec 2026 03:53:07 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm4102861a91.3.2026.12.08.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:53:07 -0800 (PST)
Message-ID: <ac69a928-d551-4ed2-8e03-daedcd82b1f5@gmail.com>
Date: Tue, 8 Dec 2026 20:52:57 +0900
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
Subject: Re: [PATCH v2] docs/ja_JP: translate submitting-patches.rst (base
 tree)
To: Akiyoshi Kurita <weibu@redadmin.org>, Jonathan Corbet <corbet@lwn.net>
Cc: linux-doc@vger.kernel.org
References: <20261204122459.372971-1-weibu@redadmin.org>
 <20261207091933.321041-1-weibu@redadmin.org>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <20261207091933.321041-1-weibu@redadmin.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On Mon,  7 Dec 2026 18:19:33 +0900, Akiyoshi Kurita wrote:
> Translate the sections on explicit In-Reply-To headers
> and providing base tree information into Japanese.
> 
> Preserve the original command examples and reStructuredText markup.
> 
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
> ---
> Changes in v2:
> - Reword the base commit/branch explanation as suggested
>   by Akira Yokosawa.
> - Clarify the description of automated CI processes.
> - Update git checkout examples to git switch, following
>   upstream commit aec75188eb36.
>

Reviewed-by: Akira Yokosawa <akiyks@gmail.com>

Thanks!
Akira

>  .../ja_JP/process/submitting-patches.rst      | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)
> 
[...]
