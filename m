Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336459;
	b=V2d7fWIc6vbHww4BNUuvCgEcCXt70ERDsSlMHDxyV3Gqd+04SppDcqVGeUIlUxrZoZM8
	 dqTE/K/Ijv1+Fb252L8JfJKlqcOhQSQa6dviaZGydl4VV4txGYmaILePME6pEwirSjHSO
	 rUe6Hmgn4JtaD0pgBnZWxrn0LU+llBSyrszK81qhWaOX68Nb1Ph924x00kg1VnZfIlELy
	 6HEuEoLdEk44zvEKLNolC6yW6uhqT00AWKpc+CmOAiLz1qPE2eIlrPMBdij9EkBA2jmrk
	 PK9Bia55emeO0I1VM6DdcuTnzLiV7BfmAxwdsvINlKMQVh2qCS8Pz0TwRWofGw2dIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336459;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wuTxsJfdap9xj9KS6aEl0EAU7pWNa3jMxdoke3FcAgs=;
	b=vNt9XqF9Ws7CRrEPNtfYNNDziA3N9+q6sMV8AvaVE6FDG+nHmF4cJ/Rrjp90pVXtH924
	 9c536gFTzYLxs2a3WdMVyrTMO/TiFh8xviWjzHJ7a65aRABngza5+0lKLMnxL8krW7o8a
	 8Ph67vu7sqOveKlD9nkNcotcGnpPRoPGVL1gYPPb4aEjCl9YVXj3LtltImecN7gpj5Wwl
	 lVWtISZYIg9APkSGyp/AA2GhhbG6QwfDWiaDTXu90uqneZw88IuMyNSfg/1eg3x7UiK3v
	 3md9zLk7r928vba061tpb4Dc2QXB8r3xRhsh2383qfPlCE+W8A47w90zn90GhU0RTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JkHYQdoQ;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AECB606A321
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 12:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AECB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JkHYQdoQ
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aJPoeNot484JL6jDFXkQDdv56hvyxHSC+TY60aj5iXY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797336456; v=1; x=1797941256;
 b=JkHYQdoQ6aG4pI5z6G5B5S9jztWZwiu4KPEsQBREP5aL1L1rZnAO9cf/fRx06i4Vh+8Prlw3
 ZaErE/3UolavMMPqNXKwf5MjOqN9heSiuzio7A4x2VXLpGjxBA6kFuF8glsMqAF4WVTXQCzvHjy
 b2Ribj98ceVUSWSiwH6+DOxxP7Xs3tVPMsV9Sbgpnty1ju4a8z9yx8nGnigO4J2Cm4/p8YE4jBM
 jJizSuDi8xe8NWJYKkKiEG1u0IeHgO+zLj3M82Q1dT0qCTsvjBkOFcDODY5XjPk75HWWpEzBjQl
 wuvhGDGr3fvxyxKEQuJCSDrD+xKpOWrnDfqBNyky5MlpQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ab875db6552002b;
	Tue, 15 Dec 2026 12:07:36 +0000
X-Mizu-Trace-ID: 3ab875db6552002b
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 20:07:29 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 3/4] docs/zh_CN: Add backporting translation
Message-ID: <ayEtgVbl8yA5i5gL@wyuan.org>
References: <20261130103148.3774-1-YikunWei@126.com>
 <20261212073757.4-1-YikunWei@126.com>
 <20261212073757.4-4-YikunWei@126.com>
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
In-Reply-To: <20261212073757.4-4-YikunWei@126.com>

On Sat, Dec 12, 2026 at 03:37:56PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate Documentation/process/backporting.rst into Chinese.
> 
> Update translations/zh_CN/process/index.rst to reference the new
> translation and drop the item from the TODOLIST.
> 
> Signed-off-by: Yikun Wei <YikunWei@126.com>
> ---
>  .../zh_CN/process/backporting.rst             | 458 ++++++++++++++++++
>  .../translations/zh_CN/process/index.rst      |   2 +-
>  2 files changed, 459 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/process/backporting.rst

I think the wordings in this patch looks good to me with my comments
fixed, even though there've been some time.

But please note that there's some updates in Alex's docs-next, so now
this series can not be applied cleanly. Perhaps a rebase is needed.

Thanks.
