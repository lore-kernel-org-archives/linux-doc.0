Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200881;
	b=Ncy4o43AVDO+yPwyh30uKqqTICWbP4hw3ZPzdajIFgx7HKyG+1GkLfDHyvuAgpmvLdNg
	 uw0S8xrsDAecytIzXsDO9lZ/Wt54DlKGyfCC34nQLDjHANMEjbtJt4bPySN2V437Z5gFI
	 ymeZ9kbf8BOfs6O78Uxf8Mm1yYLrqBxR1QWrdj9rbXRR5XeF6HC2DPqpiJzwiwcTlBWcy
	 28bBP+bnu3TJDxgmhwtGHcqWBCIlTf0B7bUW0pT0wZPPfLsA0lYEDCZQQr4OexD6T6NcP
	 dRXONbYuAZuUvDG/tfsqB1/oks4na0rdVAKGHsP2G4q3Unp00MA1bUVeWP2sBvvEJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200881;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LE1MoOqD1bPBOB1PsiSMzkE5uV0FwBOCp5uwH58wo0M=;
	b=uJWg58ugjBAZdYwIPTODRX2/uztzkvRMlQ2VPVPjKvQMES2nRVKeAgGRYf606ge0Vc6V
	 3IsKgoHiEE+2zvRvldy3fO7SncXsbZ7NmUU7NURMy6ROe2NnpYj1koD1IV7aCSEy2xVNW
	 6IGuvpWAkOrF5MTccEArmBNzGhSffgCobpl3z2YFd6JLwkkPnH6jtyqkadZO9jWls69Uv
	 83oA4HLd3B3cjzuRH5HKeJzgFek6y/MhgqN6HwYZzWpLXbBVTRaclusGnXx8wYkJIc87N
	 B7QCXpvrP8o3maXT74abIwQi4kPabpQPdf1FPJ+fRZf1siId9t63IFd9wRA5arH8M3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mtGETMzX;
	arc=none smtp.remote-ip=95.215.58.16
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF622606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 08:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF622606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mtGETMzX
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4fb/Zi4t+S1MdG9+KhhHXFdicWsV7vR7qJyoKTsCIiM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200878; v=1; x=1796805678;
 b=mtGETMzXhHQxeKEShy9MbTGj3cRc+fGrlHHNCcqw91gJhn815bUlhxqVkCrBRvxx5o6GXpal
 X9frYgac+1wMAKtUmGx+UvA5nl9S76bgKrVtVihXJCiSbttKVzyGu2LSyXXlZTO5WDk8q/wacfO
 q6+u5GbJ9fmE4CDdxtlyNUa4TFuDURS/48L0Py24uKqms3CsM85MrmJrNWHBCoWSSAfkIsk+gz7
 KrdZFvNyfh3RgVIwBSOfzxVhn5ptmI5A21SdzgIsmnX8H/EI8f1pcznHKwCq/4oTt934FMW9vwS
 GDaiSfiFn3fs/qgxraRyP4CW0+x0nvwwLF1bVk5SMb+aw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6238328a1a38812;
	Wed, 02 Dec 2026 08:41:18 +0000
X-Mizu-Trace-ID: f6238328a1a38812
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:41:14 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/25] docs/zh_TW: process: sync
 development-process.rst with the English original
Message-ID: <aw_ZqoCPhC1by2-l@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-12-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-12-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:02PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.
> commit 2b7703e15a55 ("docs: use toctree :caption: and move
> introduction") moved the introductory paragraph above the table of
> contents, but the zh_TW file now has that paragraph twice: once above
> the toctree, as in the English text, and a second, older copy left below
> it in simplified-style characters (軟件, 裏, 瞭解).  A comparison
> against the current English text brings it in line with the full current
> original:
> 
> - drop the stale copy of the introduction below the toctree
> - retranslate the introduction and the title with zh_TW terminology
>   (內核→核心, 文檔→文件, 社區→社群, 編程→程式設計), and rephrase "in a
>   way which is accessible to" instead of the literal "可以訪問"
> - wrap the :Original: line and the introduction to keep them within
>   80 columns, as in 8.Conclusion.rst
> 
> update to commit 2b7703e15a55 ("docs: use toctree :caption: and move
> introduction")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/development-process.rst            | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
