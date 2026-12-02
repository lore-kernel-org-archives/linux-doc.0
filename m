Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200448;
	b=xj/CQrMiZjI1YiuygC2CVcvvpAoMtDLySV+5iK52fSs1kPZETq8aKO+mVnXvrI/NtQBs
	 vm0ylz0TNAj6Or0LXDoSx6wz3QeA0CuqDW5+LdaeVXpEoRaiqfUFCcqYtC1L+1k5mlA3F
	 MZNl6koxevRwXKXNsRrkKGWNGF+JbK2Uog819y78jefb53WCrcsXPXHyy14R1Gt2/zeL+
	 wNSn3K7YqtJnP0Iex7EURIuDmHO/5/uGHSgjg4JnmpqN/jgsS1m9gNQ1nqe+RqWNmPPKG
	 bS6Gf5pRrA3JuG1jXnlCryNcSFfCblizkPtAf6co0af/NMvTJp5jcMDv2k8YNcF4jcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200448;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vlhkaC/IpSVxzffUykw5oLhQFdA+0YXMgyAg27/iMDk=;
	b=Y02ZNFz8ll3P8inSypWT/ev1ibVmuCw1dmnXYH9E05a13zKX0Vkl4s9U59AXQOfPLBjQ
	 bnu80Ys80WovIh6z9cmWvR7f5fLuYUTL+U3uCFrMKAnyRk947nqA94LiDDBiC5VzIMd16
	 /vZS1DVyi4A1OjijSiHxUgVzL5er0ZgYlKdLku+MYtz7WtxIF66I4auRtNkjItEfO9gTI
	 z0mXfXOMKs48m7EgUEnkTZwv2juDdz9Jt69BmnD2c1QzXPtDeoNfGdFqD4w5frB1BPOJO
	 2UC8cA2DLAzmN9g/iJ5e/hh1hO4GgkgiwA9nRJTNY0GIZNlz1mzbgNMM+k7v0ixAyfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LOYazMng;
	arc=none smtp.remote-ip=95.215.58.81
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F90606A325
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 08:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F90606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LOYazMng
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sNuv7uOKiKHUAm73SflExIXbmmtwhzrKZz7lvHHv/EY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200445; v=1; x=1796805245;
 b=LOYazMngGmF9TdoGfbiyVJkMRiwIsuTtN1d9ld6UTr0UG9zYfzQ+GGwpwxPIC7TEztHMJDZh
 Z2QnMGfRrC5wu38NKcdSltoDmWMDS6gbZgGdsWK+xcKhJGEwENsN4cEAuYQ9uk6bc7WlQVQI1RH
 ib5gsRAV/rwqnv3kR53xjYrcaLVtHgfmPeNImcWZjy786DjVwchzAHHzr3SNNpbnJALghJG1dxz
 UEGDoRuJ+hUMTZJQecRY3un1URcdzXKM0b1w3jY8No68ouQl/DIIealaAZMTSf2nzx1v0R7CB5a
 IUsh4q/PAi+WQtx5Idj/aPJkMPyIKTyXCAjVJ2pnAjlkA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8683548d11aee63;
	Wed, 02 Dec 2026 08:34:05 +0000
X-Mizu-Trace-ID: e8683548d11aee63
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:34:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/25] docs/zh_TW: process: sync 8.Conclusion.rst with
 the English original
Message-ID: <aw_X-Jq9s5TAzoXH@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-8-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-8-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:58PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.  Its first
> paragraph still followed the wording from before
> commit 9db370de2780 ("docs: process: remove outdated
> submitting-drivers.rst"): it called howto.rst "an important starting
> point" and described submitting-patches.rst as "something which all
> kernel developers should read", while the English text now simply says
> to start with howto.rst and also read submitting-patches.rst.  A
> section-by-section comparison against the current English text brings it
> in line with the full current original:
> 
> - retranslate the opening paragraph to match the current wording, and
>   write TeX as in the original
> - retranslate the sentence on why the kernel has progressed as quickly
>   and as well as it has, which had been rendered as "as fast as before"
> - wrap the :Original: line, the cross-references and the LDD3 entry to
>   keep them within 80 columns, as in 7.AdvancedTopics.rst and
>   5.Posting.rst
> 
> update to commit 9db370de2780 ("docs: process: remove outdated
> submitting-drivers.rst")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/8.Conclusion.rst            | 25 ++++++++++---------
>  1 file changed, 13 insertions(+), 12 deletions(-)
