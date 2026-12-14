Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224267;
	b=A0CCtSlwi6BpHyHA3nxdY6e8wW6DEacTMPMw42LOFjuXkuuw9QSIN01unynFK3yxxhci
	 TcisAgqAQI7jcVCF7Hy66BjfQXbEUARWNha3DN/X8tirxjcz5YUp7sl8q9rte/mIFfz60
	 Q6WTzjTFJhAtLXXeLqewHim08nZraZLVSx0gEQ0PVAIzbcc+osr95QSNOZcYiWCnxzhR5
	 yb3y8StZl/bDPMpJxH5C7GO1eG/FLa0R4tjs+yKHi3Z/x+vEGqEodoVubf0317EgCXV5s
	 TyImedduQY+YdAx8MQN2OPVNhbz5QX8j7LEBLZPPpSPOjS0cRln8MTVwRx+uvF0MISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224267;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=33zBTni1WwzuxPgDSyJso9bPK5Fk1O7/3weacTqbt30=;
	b=0ZtNJ8H3CzpjrNBUc5BhXgJ7rI45ENVqezroaVg6MXirUbv1ho1hZCwdwf7r8ICDAXbU
	 IBGCe3unT/X8LZzh7LloaorWn2OszUMKrVKMuo6D3Sf4WDH+rP0tBmNlBJPru+MuGGd9p
	 GqFTZn+NjB0JoFHyrfEBD71bV35y22MRB5wFjjLVfMpZiCvziYMK7QijxAKE619xqvyR0
	 I4/ob+rOvzJhkAn0oVZ621zzSUaFAcwqejDsKRQlNw/YStUv3L+5t4fHCykNQatapYawI
	 nuEHeGzns2LMSf+gtyMaLzaML3PtJBr/TanIG3GhVKdaPnzjy/VgZmbij4YaIqjJkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=hfO7I+UL;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B9F606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 04:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=hfO7I+UL
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fAAEyGPMY10Qs6Z4UDDs1Q1BOXW7GyV21XGuoammpBk=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797224263; v=1; x=1797829063;
 b=hfO7I+ULJq6YXtIez3SX0AgVUdP7uUWi0vcPYEmb0nEKodGIgsxKe2WS3KVUiBCUND9B+LaA
 gkufA/XSYQgTqHiX+43pxyV2+ilGghC0MHtfSCelI9Pu2zayFO/lJrsswfgXFN1z9yPLQeLvv/5
 ipzH6bUcUQUAykQp9eUv7fDt0cK+OHYXCLL/5rlZnZF7nAvp0n06+qA7EW+yz9WGy7oFdHYL6Fm
 ake3a8eq378WrNimLH4YXpUzIDPtA+Hr7Z+y3P0cXj58veKcszwhebGV7K6YhvAmlWyndc1zGm2
 1n1z3vJcVro1t9CJcG89T5Qt8fdZKQD+Yd4qTgwCFoP3g==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 743551d9e13678bf;
	Mon, 14 Dec 2026 04:57:43 +0000
X-Mizu-Trace-ID: 743551d9e13678bf
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 12:57:33 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
Message-ID: <ax93PbuIcWfS9Y0C@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org>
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
In-Reply-To: <axFX9FWlnpyuoXUd@wyuan.org>

On Thu, Dec 03, 2026 at 07:52:25PM +0800, Weijie Yuan wrote:
> On Mon, Nov 23, 2026 at 07:06:23PM +0800, Chen-Yu Yeh wrote:
> > I previously promised Jon that if no contributors stepped forward
> > within two months, the maintainers would have to produce some results
> > ourselves.
> > 
> > This series adds zh_TW translations for 13 process/ documents that had
> > no Traditional Chinese version, and moves each one from the TODOList
> > into the toctree of process/index.rst.
> > 
> > It is independent of the "resync translations with the English
> > originals" series sent alongside it, and applies on its own.
> > 
> > Terminology follows the decisions in that series; whole-file
> > terminology unification and the glossary.rst update will follow
> > separately.
> > 
> > The series is based on the docs-next branch of
> > https://github.com/kernel-zh/linux-zh_TW.
> > 
> > Changes in v2:
> >  - Drop the seven labels that nothing refers to (Dongliang)
> >  - handling-regressions.rst: display the zh_TW path in the :ref:s that
> >    point at zh_TW labels, so the text matches where the link goes
> >    (Weijie)
> >  - maintainer-handbooks.rst: link to the zh_TW development-process.rst
> >    instead of the English one
> >  - Collect Weijie's Reviewed-by on 01, 03, 04 and 13
> > 
> > v1: https://lore.kernel.org/all/20261106113545.708896-1-chenyou910331@gmail.com/
> > 
> > Chen-Yu Yeh (13):
> >   docs/zh_TW: process: add researcher-guidelines.rst translation
> >   docs/zh_TW: process: add cve.rst translation
> >   docs/zh_TW: process: add applying-patches.rst translation
> >   docs/zh_TW: process: add maintainer-pgp-guide.rst translation
> >   docs/zh_TW: process: add changes.rst translation
> >   docs/zh_TW: process: add handling-regressions.rst translation
> >   docs/zh_TW: process: add deprecated.rst translation
> >   docs/zh_TW: process: add kernel-docs.rst translation
> >   docs/zh_TW: process: add maintainer-handbooks.rst translation
> >   docs/zh_TW: process: add contribution-maturity-model.rst translation
> >   docs/zh_TW: process: add conclave.rst translation
> >   docs/zh_TW: process: add threat-model.rst translation
> >   docs/zh_TW: process: add maintainers.rst translation
> 
> To avoid excessive noise, I just leave my Review-by for the whole
> series here,
> 
> Reviewed-by: Weijie Yuan <wy@wyuan.org>
> 
> And a few comments (nitpicks) later in each patch.
> 
> By the way, I'm planning to combine this series with the previous one
> [*] for Jon to bring into 7.4-final, so I will also manually add my
> trailer.

If nothing else happens, I will send the merged version of these two
series to Jon by Wednesday at the latest, to avoid getting too close to
the merge window.

> Thanks.
> 
> [*] https://lore.kernel.org/all/20261123110637.172045-1-chenyou910331@gmail.com/
