Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204613;
	b=fLuE4lvI5rsWmU/oXGnPN9L5QsgrDKsVXw0zq5PXnZXrEfdTcSzsWmzuWkT7AeCUaQ0D
	 hpjAFtafEM7cXwU4xd9tmwCfEdDeCzg/hKSh7stQcIbMV9njCKj3TlwFkYx88i0ARpbi5
	 +iBzfEzJl+iqCp5Q69mjJeVc4Os+pPaFMH/kcuVaSCLXyp0K1Ig33I4ERO5cLtUq6Iwcr
	 AYBiX06+IrnLqycy+M8+oqD8StYVspwwTmKogHTkYMhlTB653tNP/ZOTwKaYIMvou/yiI
	 7MIvIcgudB1BlO0jQMovkttm9uPs6u0HpCLq0PFCazrZawfMBmmPBTCpwNWzszyfbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204613;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Oe2MUCZKmqkkkQy3PQqZML31FEEReOqzBzxOzAPlhSI=;
	b=fCXttE80sbR5c/a1/qq4s0Yw15yxAJv8dzlHk0gAJoR9cBYK774xJ5hVd8rkjDd2zU2X
	 Ay/fAuxRBiaAaddUax2Fyw8fQdCraR5X5sLoHUE8KsOByO9Es5UxboWrKlFWQ2wCyOQiT
	 HiyUgc7/w/0obmf+6gHI5T1z1jtD00ir9Ze31s501mTudcq2j1WWKtiu7Z9sDs5mscnTh
	 oiUHImt4IoWGkHrfNEW/8y4i73A1CU/YJ19xz48/shs2BxlJzuUciWVyNjmvWA6GP+Wzy
	 M7wdlbZZ7P48lM2ScGtLWvpR/+RjcASKpJ6d4vIuTLg4Aus4ebU/xy0kuesZfwpgGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rqNX+JGV;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5601606A335
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5601606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rqNX+JGV
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MZ4q0rIzVmLK86ebePgkFhZMeemrFbSiokIiDqTJdMc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796204608; v=1; x=1796809408;
 b=rqNX+JGVHnMTp0Klo7Hsxjla6LDxGVJwAhumg2duqRBfe1dZYHZ6K+/Uz+X83Q9P2PkPQXv2
 SYel0vEADLErsWjX9xl49r07VcBmck2PlMIn3mfyFFsbp5ppqZUsna77sL2P5INkQ/wb2vYEu51
 8LVL+nCp8HWzfgy1nHJqi9vhcR1gOwzaYACFli980Ho+FAvw0YgByEu+FN3gsWEbw/YCUirvxmA
 Wr71faIx818MB7Wk4kKOi+Nt/Ah2WPG/ce/4zpNHLxgtDuddmM0k/CFKq52/mdEjEAjIsiIJmNZ
 c+/XZmsE821lQmD24tO+xCn/KT7ZwjyqtzH4XSVgmPutQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id effcde328ecd4354;
	Wed, 02 Dec 2026 09:43:28 +0000
X-Mizu-Trace-ID: effcde328ecd4354
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:43:24 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 20/25] docs/zh_TW: process: sync
 embargoed-hardware-issues.rst with the English original
Message-ID: <aw_oPGlqy_rebbx3@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-21-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-21-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:11PM +0800, Chen-Yu Yeh wrote:
> The translation is marked "update to commit cead34ac1ce1 ("MAINTAINERS:
> update ndesaulniers")", but a comparison against the current English
> text shows it never picked up parts of two earlier changes:
> 
> - from commit 39fef15b5f2d ("Documentation:
>   embargoed-hardware-issues.rst: Clarify prenotifaction"): the team only
>   develops fixes, the security officers help coordinate a fix, and the
>   incident list is used for coordination of fixes
> - from commit a2e4bdca2c36 ("Documentation:
>   embargoed-hardware-issues.rst: minor cleanups and fixes"): the
>   coordinated release paragraph, including the "no pre-notification
>   process" sentence, the "acknowledges or resolves an objection"
>   wording, "potential experts" in the subscription paragraph and
>   "subscription to incident-specific lists"
> - capitalize Git as in commit 4a0be1a25d98 ("Documentation: process:
>   Capitalize Git, Quilt, and Mercurial consistently")
> 
> Also retranslate sentences whose meaning had drifted: "listed entity"
> (rendered as a publicly listed company), "involved developers"
> (rendered as vendors), "well-connected" (rendered as easy to contact),
> the response team validating the subscription request, and the emails
> rather than the list being signed.  Fix the 證書籤名 typo and localize
> a few terms (通信→通訊, 行業→產業, 連接→連線, 客戶端→用戶端, 聯繫方式→聯絡方式).
> 
> Refer to the zh_TW security-bugs.rst by its path instead of the stale
> "Documentation/admin-guide/" :ref: copied from the English text.
> 
> update to commit 4a0be1a25d98 ("Documentation: process: Capitalize Git,
> Quilt, and Mercurial consistently")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Very good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../process/embargoed-hardware-issues.rst     | 53 ++++++++++---------
>  1 file changed, 27 insertions(+), 26 deletions(-)

[...]

>  每個訂戶都需要透過電子郵件向響應小組發送訂閱請求。電子郵件必須使用訂閱者
> -的PGP密鑰或S/MIME證書籤名。如果使用PGP密鑰，則必須從公鑰伺服器獲得該密鑰，
> +的PGP密鑰或S/MIME證書簽名。如果使用PGP密鑰，則必須從公鑰伺服器獲得該密鑰，

Honestly, I had to read it carefully word by word ~three times before I
could _finally_ spot what's changed. Yay! ;-)

>  並且理想情況下該密鑰連接到Linux核心的PGP信任網。另請參見:
>  https://www.kernel.org/signature.html.
