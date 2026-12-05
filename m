Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451741;
	b=KXj9GwyB9KIERHD+j+4eDWJB5Al+RaOwSzUzq4tx6JVkSJ9wnor/11kS8Cx24uTjRX7y
	 bygYWBLqfHvcNjHDMzBV5zJM/943KrJRRIKor/w7bAK6cOpyCYQ8X5Q7hHOPiwNLJrSAm
	 xwh7HwCJny1RDTOga0cTJlZhYrrH8proRYiNHW2/Yu0CMyHSybbCzSk4+zlxLF9GUMO00
	 j34gWP8JNaMXb2pQJX7+hUl1/26mSjdP4UiDY+0DP5UnvLTEB2m0T64kOBnyt002tIgp3
	 m5s5JavtSCqUwmfpq3i1nogtg1mBSFdJWO4vyCAxOIITgnBWhZXazxvTqFr6P4xt2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451741;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/Q7drV4C5facXAgFcRtJd2TgeXRj16dMGIArWAX2jks=;
	b=wDLivZmeiNGlF8PkGC15PsybL6VJZW3X3EpIXKcUMuyXANsNa4iVE1YXWznJ7cCH53oN
	 1VGAciVkBXYvPpeFrLJnFzKvE0fMzvvc0T1A0I9+Z2Vyw5XqJJdBtr1bvwqbxSpdhmRHY
	 T4Q9LMroCZoazWJ5e9m3pMbGfVVLXBpAypWtrPmci1YZUmyS2HCZ0gVl0rHTWhtVCrxeG
	 3amd4878cI2TmSVH4CO6QE0UoEOIcR17/QE2ihUvdKhF+P2Cah4ADjfiKBXvWOJecF+B0
	 UtrrDCgwE25sV1rf0J6iEe3QuTIZXsHgv+GgK57g++NnShCuddM+p8Cna1dcZ0uEskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=AjMJsE4l;
	arc=none smtp.remote-ip=95.215.58.102
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C1E606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 06:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=AjMJsE4l
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NlyDFvRdAIJ6F85eb1ec55kOzekBdhFk4MrVc7i7o4I=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796451738; v=1; x=1797056538;
 b=AjMJsE4lNsDNXrvxn/WKZ1DDdOI8X2auX2a/YwUVwCevDCZ8pk5v+834oZrQPoiL4MFdj20a
 AmIbqFByrneI2P2WJCTimFMoWGqfr6lBmVxbiEs5POLlJYdbXM3YA/EhX4hnBq5m6GXY/KKebP4
 52N6eD9paZQ4LZNBGB/+QsTjYpPsJ+HPoruiKrh5RUnyKYewW67uKoxFnAYmc62KK7JbzogSl5F
 Di2QCcyu4ehuYFjFn7oVq2HXFfffeQ1sJzzkPzMJMsAWQGIXa/+TAaFUbSVZ/i7kGqj6v045MeJ
 4ngMhK+6fgOOV7cFbj5s3LbNYIK3IigUH2heGQ2KyJ6EA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd8fb7ab0ded0101;
	Sat, 05 Dec 2026 06:22:18 +0000
X-Mizu-Trace-ID: dd8fb7ab0ded0101
X-Migadu-Flow: FLOW_OUT
Date: Sat, 5 Dec 2026 14:22:14 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 4/4] docs/zh_CN: Add botching-up-ioctls translation
Message-ID: <axOtlumcsHgub53T@wyuan.org>
References: <20261130103148.3774-5-YikunWei@126.com>
 <20261205045110.6597-1-YikunWei@126.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205045110.6597-1-YikunWei@126.com>

On Sat, Dec 05, 2026 at 12:51:07PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Hi Alex,
> 
> Thanks for taking a look. Both points are addressed in v4, which I have
> prepared locally and will send shortly.
> 
> On "we don't need this anymore": I took it to mean the custom ".. _cn_*:"
> anchor label, since it is not referenced anywhere and recent translations
> (e.g. applying-patches.rst) no longer carry one. I have removed all three
> of those labels. I kept the ":翻译:" header block, as that is still what
> how-to.rst asks for; please let me know if you meant that instead.

Yes, I think Alex also means "翻译", please see commit 644fa4ac4115
("docs/zh_CN: remove Translator field in header template").

https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67

Since it is just applied a day ago, it's not your fault at all.

And another yes, removing unreferenced labels is much appreciated,
espeacially top-level label, which you could just use full path to refer
to.

> On the RST title markers: you were right, this was my mistake. When I
> shortened the underlined titles in v3 I forgot to shorten the matching
> overline, leaving 69/34, 35/22 and 33/22 for the document titles. In v4
> both lines are set to the title's display width. I also rechecked every
> heading in all four documents, as you asked; no overline/underline pair
> is mismatched or too short now.

Nice.

Oh btw, is <wpeterYY@outlook.com> also your address? I suspect you
haven't notice the thread below because you changed your address.

https://lore.kernel.org/linux-doc/axJ0C6pVuLnuuBJK@wyuan.org/

Thanks.
