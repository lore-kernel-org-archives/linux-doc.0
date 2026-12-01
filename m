Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142700;
	b=npqPJzgV1eFS6q4LjgU1INx6tCmjhQzgVOjZDFAlJbGvabHuU8Xew7VPFHAoi2BrL1kE
	 voEOOkqx9Nr93qezm/qBOUUcqY1G3AeEgnD+tfpljL6Rbm82Durp2EIoxjhpGT9mUSGvC
	 aCnNsEe7Kxui5iKxd83si5flnyswJgiZpyockOq590WWEpqfEiURIQsDSvjPZZ9vKlT+G
	 pOK3NLs6R7dodSIPbn90ZtJurjKIiYt3Cjf2GTmwrFgMhI+pub6LCyeK7kWEBTE2NcShk
	 UeEO9FrYElxoanCS3Ksf/BwZk9XEazEPcDvtsQKlsUvdb56k2u5Ff7ZFOWHgm7IWRiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1VShgbxKAFbvu9evI/g7FS6QauyWf+ksR5ITURiiU0g=;
	b=r5W53HR4J2pA2C1qXcfVsoQiuNEuMcmw88eNi+jvagqKA4Udz4iWu3BKIrj3nhx0rv2L
	 tmNxhn2AkABss1Kz+UK2U94ay8jsc+OW1al8cMNi8uL8qw14gPO3YntlDFQ2AAmjsXRH0
	 aibnj3qG44V7UhlgCLYsLFqtqXz5cmeBi7k1Huy5J4zTQXko7A/vAfvMg+a2gcxPGCj76
	 wA0ycCSr+XMUhuafsJNN4pF3f3enlA/iWGVgj0kRGIbCLFxd3mRCDc4If+/C2yxOjirW3
	 yGDXgFSne8vh4KlORteFiVm9V06MTDUBJPOANmubvjsBMxMPh07f2J783w6JIEmIHTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=A00CsOlN;
	arc=none smtp.remote-ip=95.215.58.80
Received: from mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD620606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD620606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=A00CsOlN
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HgIBHZ5lXwGLsPvjr+Kr4RMl1n5WZ7HEhJwnVubZA58=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796142696; v=1; x=1796747496;
 b=A00CsOlNXIEL6VjOtExHtKm5+Ckm4nORZfwt6W3ljn2gBjtXxBK/1LBhhVsdZOY/S32378av
 TirMVXyYLtz6Wyq4LFaMkrBTNbru+KjIuNgychTifHzkxriTW1hZZ2xSXvHwz5jYf5ASY/ZQn1c
 HWLagaxvbf9y9+DsyAQL93nnt47QK6bgHKMkZxv0Uh62sReBSvV8hMgOk6xZaKMujqqWAAiHxRW
 CvN/XTdUj3f5+M0lkaYSDl3KizOpz0AwP2CzKuJ7cyEQrgxguOhCUfbM1fWD4pHC+8VXvQbPB5d
 CdGXLPsx7zRjjU1VQaRyPUQ/JHqw/Gv7Nls7GnaxbtfVw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f15d55e992a25c07;
	Tue, 01 Dec 2026 16:31:36 +0000
X-Mizu-Trace-ID: f15d55e992a25c07
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 00:31:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 02/25] docs/zh_TW: process: sync 2.Process.rst with
 the English original
Message-ID: <aw72ZE79AB2yjVVQ@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-3-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-3-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:53PM +0800, Chen-Yu Yeh wrote:
> The last update claimed to follow commit 46298375477b ("linux-next:
> update maintainer info."), but a section-by-section comparison against
> the current English text shows it never picked up several earlier and
> later changes.  Bring it in line with the full current original:
> 
> - add the missing sentence that no upcoming release has known plans
>   for long-term support
> - rewrite the top-posting hint to recommend interleaved replies and
>   link to the corresponding section of submitting-patches.rst
> - capitalize Git and Quilt consistently, and replace "他或她" with a
>   gender-neutral wording
> - fix the 5.2.1 date in the 5.2 table, the Mercurial and Quilt URLs,
>   the LWN URL and the drivers/staging/ path
> - keep Andrew Morton's quote verbatim in its literal block and add the
>   translation after it
> - retranslate sentences whose meaning had drifted (delaying the final
>   release, "when the process works", the TODO file, distributors, how
>   well the process works without tools, bringing in-house developers up
>   to speed, linux-next as an expected snapshot)
> - fix leftover mainland terms and conversion artifacts (內核, 視頻,
>   搜索, 回復, 被髮布, 一箇)
> - align the 5.4 and 5.2 tables with spaces instead of tabs, as their
>   rows contain CJK text
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

P.S. Please note that this series has a small conflict in [14/25] when
applying on top of tag Chinese-docs-7.5, but I've fixed this locally.
Then I'll handle these properly to make them be easily applied.

Thanks.

> ---
>  .../translations/zh_TW/process/2.Process.rst  | 182 +++++++++---------
>  1 file changed, 96 insertions(+), 86 deletions(-)
