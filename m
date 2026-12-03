Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297467;
	b=OojVrLJ6jIgY6RF62iwvIE/VS70K/ohFmTV/WIkfD9daPlqCGY2d93xjJ6Vo5tOApkx9
	 ls+TsCSbYN7kTBktn2TL2GQf1kYjH0OQmgMpCNRf6txwUOfy9FxA+jMwDO4/ELwGAZnRn
	 hklYJxzZMQI0ydpNyOGjlhFcVJPgaYiTy6jNSiGLecj4YoQkLtWTbLHyhcUT+EOqw051L
	 yMw5DLiS4N0SKfrI4qGzo80oWUjhkOx8QYFnB45BzS4gfgKMQOCGx06tXrBUpqu6B3MN7
	 CiADFRtxkg8hyixoIwuTob/KXIuH8ZuOLbUVZXsOOy/dBAO4kvwviJ6YGCBP7/qexdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
	b=mYlHjNSEWmlew8d1Gp6wAxDNSKP3eNDlO0i0OxZAEG6W/VZmF4b8K3gg0GO//tbvGfWl
	 UDKK2a+J7Z8I8M3YxP0ugPl2wNPiIovPzMmJDyV/Rsg7Ng/vJcptQs2YiSHXZpDjFSCUk
	 R7LsZtOn71IsXG7LKJxy7rtnGO6JPKBhJgAAPmn7rMhYSX5BJHv9WNWu+rla/QIHGHNq9
	 he4JPzZgYpR0OD7MOipsQpAmmBFkpsH4rXe1FQqgC1yJIGDG8r/+4Upl5BJ0WVZI4HTl0
	 rZM2HuHbqYeoMDY3YpMKBEbmqo8nbFCUXHdWcxxDnTn6Wtq1SYaA0tuKWFsogRM62GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4618606A32F
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 11:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4618606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so3972430b6e.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 03:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297466; cv=none;
        d=google.com; s=arc-20260327;
        b=M2lkRwIzwugcsZWO0sLG0Z6SUE+cJVs7hiYEj8cD1v6eqA/7D+lBLalhS4Dn6kqrlP
         QJlMXNo3/bKHzSamp2Svurgzt4UYgSmQWVcB90dkTCAh4N/bYV3mZLDAvo9x5Mi7zVsY
         Szv8bq0Y+DBIsdciFra69e342fOa3Q0BsmaVUkrdQohVkBgYccgOkq4gJATQ9ch49l+H
         AdBQg1HLlOMctR6u9dlYJOBHDV2SZpkcl315+lbMy4uH/hZsLc1BzXjyo6LCh7X5cgyn
         RVdiDOgAZR1mJfmPZlH8G9hOYCL99wJCFizwmROfCEUXLBgwdTjntAu6zePgIHT7LlRg
         UPsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        fh=dqKUSKA9Cf7W+SxNIIn9d/pARtVOOyo3/Q4XrDXYPTk=;
        b=iCM5bph33gNEH8k17hP/qr0XViaeARyl2fEngFcNqxqFdizrh9B5THTTbGFVeLpu04
         BMXqOCSK0RMh2+sTzXvxB2whFqJlpMzMECATywxUujUBGw6AivJDWiVO7Y1e8+m7JCR7
         d7sMY8Hlnyc0EtQjiqBwmfUxnFManWLFa9IP+4Wb2zfMU/1XK3NZzvAbZTHl9aBpDhop
         lUGVKimQ+4l/+7Cx7Ze6TwBPTpcemi8y7TDV2WFjAUB5FwiRA63r8jYXX9fQsYmCfzMh
         sWx6AnubNpPh4Mu8PjFMFZg7+A+VjtCYEGjVA9ao1ZchcPLYU5fwamRtHgy2opXGrOYT
         TruA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297466; x=1796902266; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=FSLThROlmoStUs/5A8Bsx8UiRCqQb53PegCpWzo4CbtjAeW4fn2KWstNfPAqYnvQ0K
         ojCxawkwplZuCVUxiv8c9Mv6mfZXRlALMFCvBGFsePKLaEMgNOyOxKB+waZZK3xWIB+H
         MAyfq3jztaB+ge8HiJgWowNqeWDfOZ4eB2MJy0Pnytd/bi2p2OZkoHiYjxBLyjN8iPiy
         P+jkOIdz0GvkfGIuhwmU8G++t+uLVyME9Qsl2HwyjeGqfcVFmL0qtsI+gHA/v83oBygv
         Qftim+SBRLd1w1HnZXZLymBqB/yBbSPNQkjAR8jMwBJt/j6ylXFiYIG6V+cMYPo9YiH6
         TYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297466; x=1796902266;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=XekS3b8qVNBboOQysAIX5bX/AQh+8zQO4Gh+66mF6lz0TmRF8J+T/N3WHc0TCf3UXp
         AXkZhqzJ8UptU1BYtVsGkMKruhKHN/5r9geHu07YE0b4rp0oCHB5hNdM0vzFMwOMWPPh
         awKDlu1v3piwi2BJTvoy1IgTl/k6TH3MRjfWPV+SIEjgQVKnJseQXHMoq6NBS5dUhjMV
         Bc+SOmY5Qzo4+/xjUjdn3j/hLFFATdKkw96VBMicuEzlB4IRlsVuBVANgACWvS3SY8N5
         n0iCIzQKtHSNURBPgQ67LFM3EZcn/QNjvT1c6dduk1dizu54A0cQPNu5xQbphbzpSY58
         BTfg==
X-Forwarded-Encrypted: i=1; AL+hErHEZR7MJH4XvTvldy2uj9F1hoXPWZ1lklI0mYfFESmzxpgLap3+a9FeCAJC7GlJUhBJqQ/s+MqwLOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f04QzisckPpv6DHZlKp6ZumemqIZebDRZv8xhCrtell0CXsHK
	V1Hg4awXpkZp8Md+8sWIJabeZqKE+65JCDsAuepHPq/ocv7AxOl7YQLd6iv4egR6QabufkJelLW
	OUS6Tf2j3O+nKwf8Mch433FODi6Yr1T0=
X-Gm-Gg: AZFdTZcLc1e+XFOPRTSJmI1wq5ztpsUjKN9Xe1qSDw6mcRf+OcNd+0Qm0ANg800ppLl
	ykrPuxWCd/1x+oTGKVCFDq+F2m3jzz65Qx0DhemYhWlKVG+2XP2xAONQzw2dlSHRmgMazugUVGw
	jwC+1Ob1kDiAFc5vN7/kERsJFp/6hNGYpiILWpLg5smaz1qDQqqhAnX2L6Wt0K1keUP4+5X5J7V
	vRoGNp6Ugru24CnubH8w2mEtnKDWvDxRnJINbUscvg7d8QhusbPCEB1rnOIAAb/yUH9yd4lgUpZ
	3jRRWbjZ+CBk5GNqz8iNFE1MHNHKq53OE5n96TC9gfn/urOMpIwkTRuaT4nhz+0bjtY4Vjh1eiE
	suPGzp64upxxxCiV1Pee6RjDGbtzZXtF4wcF1mqYgdhMGZXQFJ6yUqI40BegH74kup8JbFAH9Gx
	WYuMy1TanMMGHQN+orsq/fhk12zt4=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr24203802eaf.63.1796297465656; Thu, 03 Dec 2026
 03:31:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 03:31:04 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 03:31:04 -0800
X-Gm-Features: Aa3M54pmsA4LxVhVA-ZlL74xBnpbgN8PEO_c6OvE5QKcngsvX2FgoTBgxvTN1_M
Message-ID: <CANOyQmH6LX+JXdv5urXpNMF1pa-RRiMYqGedUvE_AWeo31Zvgg@mail.gmail.com>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
To: kasong@tencent.com
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
	muchun.song@linux.dev, qi.zheng@linux.dev, ying.huang@linux.alibaba.com, 
	chrisl@kernel.org, baoquan.he@linux.dev, nico.pache@linux.dev, 
	usama.arif@linux.dev, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	baohua@kernel.org, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, vbabka@kernel.org, surenb@google.com, nphamcs@gmail.com, 
	youngjun.park@lge.com, ziy@nvidia.com, gourry@gourry.net, willy@infradead.org, 
	baolin.wang@linux.alibaba.com, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, hughd@google.com, sj@kernel.org, rientjes@google.com, 
	yuzhao@google.com, vernon2gm@gmail.com, wangzicheng@honor.com, 
	tz2294@columbia.edu, ryncsn@gmail.com, liuxiang.277@bytedance.com, 
	ehab.ababneh@intel.com, zhaozhengzhuo@uniontech.com, lianux.mm@gmail.com, 
	joannelkoong@gmail.com, kunwu.chan@gmail.com, hui.zhu@linux.dev, 
	maxmuzaf@gmail.com, hi@tychen.cc, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	ridong.chen@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Kairui,

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song wrote:
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
> From: Kairui Song <kasong@tencent.com>
>
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
>
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.
>
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
> mm/damon/paddr.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b9d83e64a588..4104b8eb76f6 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> else
> *sz_filter_passed += folio_size(folio) / addr_unit;
>
> - folio_clear_referenced(folio);
> - folio_test_clear_young(folio);
> + /* The region is cold, better drop the hotness info. */
> + folio_clear_lru_refs(folio);
> if (!folio_isolate_lru(folio))
> goto put_folio;
> if (folio_test_unevictable(folio))
>
> --
> 2.56.1
