Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298748;
	b=wW/53NGEbF/9y/38fxM7QMmI+JM3i/EQQLHlsfEQHbYcboVvyf5XvYo2P3+VXGbQLi71
	 UL5DfmF3xXluzKfsH5Ofce0l8Ra1Eh1rbLeoqXUgLdODAp9u6FOEOdNWcHumRtUXegBbM
	 GnOdNKcBREXvD8KrZinCwyasLXCuwqcRUc3pZyQ7lpvHYnvOKN5wr976SoFIbNaGPSmO7
	 ubVrdLeqnO9m+gu1uJehu8kKKgCSDHqnkVnb9G5dFBmgjo44C/94JIkVX8p9iV3112zdj
	 SpMaJVh1VcsUNDZ/ccFpGr9IAHlH9D9J7weNwAaHMhjI/R2szS77VYoKB5iDmm0HZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298748;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eyKnrh0kyPzh09md+KD27/2C2it6a4e7hct4PSKbStM=;
	b=Zul6+serAKMaJ2uljGv2Kr+HYMCoa3UGR7/z1xx4k/0cFwOF4J6rRAsRAh/AfdKQ67Oq
	 trWjAufQr7rNjZuAGkMtELVD9tYRSB9Z4cZ+JenHYcgfS/oHfztoeTbccW5Z2n0lOXpQC
	 nAXWXlgTti4M0cf5QVPGdMHo+1e4XFxpUBwYORQBZd/RCK6xGiydUrUB5JfCT+qNzh4V7
	 DaZcmRCsVuBjrNhCLupBG0F3v8rYiuFlPrLnxIIyMcY+glGWpbwGw7XDvqFeUHhSBvWYq
	 aWaJbM6/tQxPQqtLNJjVopTzIu5qp1woo41QHr2V8HgLdkW1scjNXJ8Zhib/2bb6XXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Ug1tr58E;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6B9606A33C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 11:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6B9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Ug1tr58E
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DVszrLujsKWbX3LWrEisICdCCSGc9CgmggSpUdos1m4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796298745; v=1; x=1796903545;
 b=Ug1tr58ExGm8RfLogVgkf2yYqmKWlstVuJ2oE3pVHnna/Z6y2EPkVzjQO5lNr3tH3yQHTmwX
 x/PaOt29WB1j5aNWcMVHTvGjRp9W7poHET7S0nhP1POsGRYPnUjUmEq0v9f+yutr+0ATjaXQ6QY
 JVit9jFca7/xJai5oeChW060MV7QtlA9kpRLfcKziLZhEHHhYBVu2+8tmLaG+lWX0GY/ANS8fE7
 i/2ZXKz1nozd89Q1yCydfcGlKiVt0L/6oXDMIR5FoOW/oGgu+vDQBje9z3U6i0doLFwIz5qJ6cw
 GJOGotlZ/lTgMenlLhXib2aG3vdL3/SESpmzI+6qR6BXA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 91443306d5cf5787;
	Thu, 03 Dec 2026 11:52:25 +0000
X-Mizu-Trace-ID: 91443306d5cf5787
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:52:20 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
Message-ID: <axFX9FWlnpyuoXUd@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110637.172045-1-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:06:23PM +0800, Chen-Yu Yeh wrote:
> I previously promised Jon that if no contributors stepped forward
> within two months, the maintainers would have to produce some results
> ourselves.
> 
> This series adds zh_TW translations for 13 process/ documents that had
> no Traditional Chinese version, and moves each one from the TODOList
> into the toctree of process/index.rst.
> 
> It is independent of the "resync translations with the English
> originals" series sent alongside it, and applies on its own.
> 
> Terminology follows the decisions in that series; whole-file
> terminology unification and the glossary.rst update will follow
> separately.
> 
> The series is based on the docs-next branch of
> https://github.com/kernel-zh/linux-zh_TW.
> 
> Changes in v2:
>  - Drop the seven labels that nothing refers to (Dongliang)
>  - handling-regressions.rst: display the zh_TW path in the :ref:s that
>    point at zh_TW labels, so the text matches where the link goes
>    (Weijie)
>  - maintainer-handbooks.rst: link to the zh_TW development-process.rst
>    instead of the English one
>  - Collect Weijie's Reviewed-by on 01, 03, 04 and 13
> 
> v1: https://lore.kernel.org/all/20261106113545.708896-1-chenyou910331@gmail.com/
> 
> Chen-Yu Yeh (13):
>   docs/zh_TW: process: add researcher-guidelines.rst translation
>   docs/zh_TW: process: add cve.rst translation
>   docs/zh_TW: process: add applying-patches.rst translation
>   docs/zh_TW: process: add maintainer-pgp-guide.rst translation
>   docs/zh_TW: process: add changes.rst translation
>   docs/zh_TW: process: add handling-regressions.rst translation
>   docs/zh_TW: process: add deprecated.rst translation
>   docs/zh_TW: process: add kernel-docs.rst translation
>   docs/zh_TW: process: add maintainer-handbooks.rst translation
>   docs/zh_TW: process: add contribution-maturity-model.rst translation
>   docs/zh_TW: process: add conclave.rst translation
>   docs/zh_TW: process: add threat-model.rst translation
>   docs/zh_TW: process: add maintainers.rst translation

To avoid excessive noise, I just leave my Review-by for the whole
series here,

Reviewed-by: Weijie Yuan <wy@wyuan.org>

And a few comments (nitpicks) later in each patch.

By the way, I'm planning to combine this series with the previous one
[*] for Jon to bring into 7.4-final, so I will also manually add my
trailer.

Thanks.

[*] https://lore.kernel.org/all/20261123110637.172045-1-chenyou910331@gmail.com/
