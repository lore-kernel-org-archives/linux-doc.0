Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939149;
	b=VhNhE5XzGYTh6lo/u3iIzuFnFXruVJYv6grOjBauV7urvJsYNIy2gNrelDhlz6uzXWyj
	 iDF2UNckZPATqkQ+/6AfLPDemrjULu8YDrWsGBjv6oT+eFOAH8zguX5BQLj9sU9ZPl6Ru
	 REEKyih01y7NNH5Sw/HkrLSWiJtqa1u2l1WB7TPOTnXoJd5iAUSM+3XMIbgfITodZKYkZ
	 5cVdQHi2PQzc4yresB2/7Lba/hRdjPmxG5yRSSL2ZTt+zXv61qG/9Wa5r+4UdWEeaoXm9
	 MK9Pph40thu94c11Bq2/8HME9aA+y8g6LUVmpAt2EjWD1tFOPmhM13Gsb2i3s7ZlQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939149;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0dwlrNN9sz8DYnnUXmeHIvCJnmp7OYQa6vRsuFaydlg=;
	b=fOCb2ntQBa1wi5NC5bQCutf2Q/jw60jUGQ2U/RWGRsvq+QAnfoxBcPfYtkMfnfxJ14ms
	 44Mj9G10egN083U2TWPWUaIX9hQrzE7PEbuWOomr0Fvt6CNuLHcI/uLsUFAAsBdN1MDx5
	 l5/mstxJI12BuGkc+m+U66pHbd/iEfmTCIKfrNg4vAc6BxWEU6AcwhgDJCs2bm2LlRZIH
	 5t3RTdWFTXuctWYktt1sk2ZkryHiBTRiRTpCpWvzBUFyfm0u2gweomC8Qqd1ouNtQ07+5
	 El9kavaDfvXgbIz4MALbTuY+35RrjKPoLk39zOn65cGyasJdmuIoaLv2jE82dVLU/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=BmU3vzSI;
	arc=none smtp.remote-ip=95.215.58.74
Received: from mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39188606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 07:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39188606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=BmU3vzSI
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tI/BJ4OKAxXdgZmZsiAmWeOmFXSXwIt0LlLgC7sZ+V4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795939146; v=1; x=1796543946;
 b=BmU3vzSI6of6/Jz+BaCso4cVTHR3hFMcU8/ut8DePQ9QKFAVgXS0Lqh0fryqqEH14gUyvPvO
 vfXG/RKDvMIlnRqFwvZdEiXfZZXAkEZPe6DpOk+hPSFu3Asfip/khkqDSqpnI9yOaTSayId72GY
 LD5yJ3e/LBNgjnsQXCH4PPWYRzY5NwdVkA3iZSWzIPMC8fK6E2THySOCXMtL8OJ+4RmFVfdlrUu
 GiW04JJ+2T7NjK8xnTklPTtriOtDOAFYbZYuFkb6zBAJyp+V7PN/U0wusfShGtv/bk+lj7wXXoQ
 DmC7vNiy7Pe1aPXIiDGWq+FQPF6xcGlcTHNcPxKuEeG5A==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f0f5f3d61686d9e;
	Sun, 29 Nov 2026 07:59:06 +0000
X-Mizu-Trace-ID: 7f0f5f3d61686d9e
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 15:59:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 0/4] docs/zh_CN: Add four process translations
Message-ID: <awvbRmWYZshBa5av@wyuan.org>
References: <20261117115527.27937-1-YikunWei@126.com>
 <avxh6NCMrsJI3f_x@wyuan.org>
 <20261129063417.19170-1-YikunWei@126.com>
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
In-Reply-To: <20261129063417.19170-1-YikunWei@126.com>

On Sun, Nov 29, 2026 at 02:34:15PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Hi Weijie,
> 
> Thanks for the review and for the follow-up. You are right that an updated
> series alone is not much of a reply, so let me give my take on each of your
> comments before we go further.

Yup, a simple response to reviews is much appreciated. Thanks.

> Sphinx warnings (backporting.rst:227/246/415, deprecated.rst:103/172/182/336)
> - I agree with all of them. These are objective warnings, not a matter of
>   taste. The mistake was mine: I sized the underlines by character count,
>   while docutils measures display width and counts each CJK character as
>   two columns. In v3 all seven underlines are matched to the title's
>   display width, and I re-scanned the four files to confirm no heading is
>   short.
> 
> Overlong document-title underline
> - I agree it looks untidy. RST permits a longer underline and, as you
>   noticed, Sphinx does not warn about it, so it is cosmetic only. I align
>   the document titles in v3 anyway; carrying over the English title's
>   length buys nothing.

Sure. As long as Sphinx does not give warnings out and the length of the
title marks should be just right and look aesthetically pleasing.

> "backporting"
> - I agree with "向后移植". I checked the references you linked and it is
>   indeed the more established rendering, and it reads better than my
>   "回填". v3 uses "向后移植" throughout (the first occurrence still carries
>   the "（backporting）" gloss).

Okay. (While I do hear we Chinese developers use the English term
backport a lot, but I think 向后移植 should be the right translation, or
the most common one.)

> "changelog"
> - Agreed: "变更日志" is both more accurate and more natural here than
>   "改变日志". Replaced in all occurrences.

Okay.

> "incidental patches"
> - This one needed some thought, thanks for pushing on it. I also considered
>   "无关补丁" and "附带补丁": "无关" overstates it (the patch does touch the
>   same code), and "附带" loses the point that it can be skipped. "非必要补丁"
>   matches the definition given in that section best -- same code, no
>   semantic change, hence not a prerequisite for the backport -- and it
>   pairs neatly with "前置补丁" for "prerequisite patches". I have adopted it
>   in both the heading and the paragraph. If someone on the thread prefers a
>   rendering closer to the original, I am happy to change it.

Yeah, it's not that easy to ccurately convey the intended meaning of the
original English text. But "非必要补丁" is the closest translation I
could come up with.

> "这些邮件" line break
> - Agreed, it reads better on its own line. Trivial fix, included in v3.

Nice.

> So yes, I agree with all of your points, with the two translation choices
> made on their merits rather than simply to close the review. I have v3
> prepared locally but will hold it for now, as you suggested. I would
> appreciate a look from Alex, Yanteng, Dongliang and anyone else on the list,
> particularly on "向后移植" and "非必要补丁", which are the subjective ones.
> Once there is agreement or no objection, I will send v3.

Okay, you can wait until Monday or Tuesday to see if anyone else has any
ideas. Otherwise, just send v3.

Thanks for your follow-up!
