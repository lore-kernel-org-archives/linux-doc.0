Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789670;
	b=YQfzvI02Ou8jlBheWxzpwdrR9qmIXWUg+OLkNMusmdcy2evyPKcmb+VKGaCzHGLiTpRy
	 yEmWHhbfw6kMsZQSQ+avCbDuHr9TQgtDpy4PRf43J2zmRyLlVLtpU/9ReB4wHn10dDqWr
	 6Hx0MziKVDhp7e0ZmdNbvaGrydE/8LKCX1t+0h2bvxPj5FZWxkc+zqZlElyEzHrkWOxT3
	 PO3AfUf3Jc66ZXah723Pxx7NNFgyLlTTvoSNtK5sSH1vtnvwYQUzmmAU8fdtmf/RhcGzY
	 H2TUQqZBJ37BhqFg5s/l4+h4cD7S6RxY++c9z8Q3uRRNUj6wY76gbYtHRtg9PvRqVwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789670;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XWvckSiy9IWFz57OzCEg58rGL4ddBFxNOc6ucegzMDo=;
	b=adoHnBoh7Q9x3O5VJ1Ex1Uoajt39rBrxaYyLiWXw2brH86BTtDoud8+95l8rDrBTKPAG
	 899GJHT9h0yQUEOtyStaiXWaOzSOLG54QSZfq2tTyqa2PuqS06s6PPhXHGIhJFnl4J8YF
	 6XdbF/p9raVoXtnUC/pAHkAKUy+DpucALdoTo8mq00H6UEsSEdevVby76Baba7vE9cdTG
	 QAfH2/IPKwUSXzNqxzjp8J7lCXBndnxX1HxnwZo5z2DXwv59SNEXBZC+lBfwWqlNvIPS2
	 vC0HXowG6TXFa/yMgJKxfPD1MtyT9p8LY5q8lsDFMtae1oicNkeh/UNuZ3UPXHa7Vaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=nmE75+kh;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B35606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 04:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=nmE75+kh
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u6CpcljYWtOg2gDlMlQMwAg+j58tDmjtxz3CAImAqXo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796789667; v=1; x=1797394467;
 b=nmE75+khz7PPKg016U42KDtlIJ9CkiSaoCabH0h9f9wptqOAkYWp9iRSfzwwalQzCTa6olwk
 UR326kGHI0nt1BQjjSuFJ3NnPTHVyp7i7diPf6l+qlp+rjkKJhVL8paNG2yR7042HY09OTgHO+E
 MMBWXoYVJz1V4JNocI8sUqUVQeTMZ+atIxltw9zPds+GTBtLNRErlVgVvGwQqF19j2tYg3HwIrp
 OHunChp0TIBlvAOiMN2oqzy64HwfBqPb4U4RRPEG28VVfPPeJz9/uvX42pEOXj9p5nP2ig9zObw
 1O2sBJi1YyAWQ0Yclbf5a1tkh9xaUJd9Rj7IF+OX4l1ag==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 735f90b55a75f695;
	Wed, 09 Dec 2026 04:14:27 +0000
X-Mizu-Trace-ID: 735f90b55a75f695
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 12:14:21 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst
Message-ID: <axjVnXocrIif3i5W@wyuan.org>
References: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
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
In-Reply-To: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>

On Wed, Dec 09, 2026 at 09:49:12AM +0800, Zhao Zhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
> 
> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
> Changes in v2:
> - Use the full name in From:/Signed-off-by: (Zhao Zhengzhuo).
> - Shorten the subject as suggested.
> 
>  Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
