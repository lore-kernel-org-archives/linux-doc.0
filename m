Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634308;
	b=3b06xprfX9vKssYjjiE6DPNPOqfVXaZTX3rUYK/lDtm1MVb3PiYPKoOmDJC8aKdkPaVY
	 OwRQ7QCkciyLmR/QJfY42qAVSVO67EGDWaCEvXrJUhkT/sz0VPyPLj+fFK1hNV9FxkwJa
	 x2cSibkiWdF5fERTKkhH1nW6DNVHAyYfJBLxVQKEJWqTqPMn1nxH75Y6tO/+wFPrOoTnG
	 Xk9iwzGRL2NrLw1NqxmysdC3c5urfZwByzLt4ABu6oEXoq5MPsgK365PFM2wAybXhNVI4
	 TKIgsEE7b7vPCHJ6N8gelGOI72U7Aas2T6ZXDBheJGZ2bFKjThB7SWv9MrPtLfKsdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634308;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vc2FVF1fVClwcnjxW1ox1HjKh/3iLWHKwDg9KebsrCI=;
	b=5Zl6UsoisEdPXvD1nUvC/ob8O2xEeF/Kja443z011nYt5K47u7f4XziETGltNVbqqdVh
	 ImW5Dh8lw9gEAqKtve/USNpLD+DKO/KdnYv7cZ5nCkxkR/dz3s8QkuCd+uaLqspKekgM6
	 sgGMkq9+KFSF15BDwRyEwZO8PHuY/yyQDra92Nb9hQwU2pqcxieFLbQOQeF18weRP1JQQ
	 7agXUvdpQomuez1aBqTZk58a+EEWT4PVrEEJoCfWmnU9wj2S0kYfOkywZJeB/c7YRF04V
	 MdLKmvq6/BeguWq8okaFXWFwGnXTH0SfhEBzp/pTua9G5AzYGEVeBJIU2TF37qOAV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=AXQ60gZ2;
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D009D606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 09:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D009D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=AXQ60gZ2
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1s9u0y5fYf2j+RUxasyeAFR3CHoAUXnyMon2b74OXiQ=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634305; v=1; x=1797239105;
 b=AXQ60gZ28DS1kO8PUlPcJx07Q7I+CL4n0bI0oc1zeqpDOWe4TaIA9EloLggF5geFukF871a9
 ffMy1ytXkVYWy6nT5fsUmyrTbz805LZZ1kAHUDwQpjaNhLXU9URlaOoHXqEra/0OAZYbr+ANe4/
 2Bdh76fwFB9mDu5sqfvkxbHCxWzgvqrMCBgGDKlCv4pEfbetbAE2LbTXrcZHLakUA7itdEcd/8/
 pmL4MedzIN47N6yDwL6pv0VcwtGqSZd/dniXvxCwl/o6cA+6/CuOhhYlXFBr3NFkkqE9MDZvNRB
 yq2998JOWe0xk7lXKsoBuJv1rNeqGKKfNvbRt0t2RYAYQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1e1fca205e99fb7;
	Mon, 07 Dec 2026 09:05:04 +0000
X-Mizu-Trace-ID: b1e1fca205e99fb7
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:04:54 +0800
From: Weijie Yuan <wy@wyuan.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
Message-ID: <axZ2thm8cUF6cuVA@wyuan.org>
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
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
In-Reply-To: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>

On Mon, Dec 07, 2026 at 04:51:06PM +0800, zhaozhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
> 
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Thanks.

Would you mind changing your signoff to

Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com> or Zhengzhuo Zhao
in your v2?

Even though we Chinese could tell it's a real name, we'd better
avoid causing any misunderstandings.

(and also update your From: email header together)

Thanks,

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
> index c0c5d8ecd880..2f3627bc3dca 100644
> --- a/Documentation/translations/zh_CN/mm/memory-model.rst
> +++ b/Documentation/translations/zh_CN/mm/memory-model.rst
> @@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
>     NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
>  
>  `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
> -大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
> +大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
>  
>  * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
>    `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。
