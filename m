Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429168;
	b=QIyjNEFWAOp+OGoErxsLkpqw0TmaYdmJrlbIeS3+n9hm4z+Q7Hix88TmQMp1LHWl/eP4
	 5lkF035BRCVj8D8GarNb5Sl65aBbLu466ywXWO+LnIdBrRgDDQpVDfTlVQMjYv/4vHe+i
	 u2QonGVidaGw22gYReevnwxnxRYovZQjdNTvISmhIQkYwW2yreaijjlAgof7qAv6N9Pu2
	 ZXAl1zsydaGm0Ox7M7b9nZZ0fcSxmSRI19yc/OXvCQMgvQHOOacqcHzOEIcW4gsl3yZVf
	 ldDXqZ7ZKUEtxhjzq2se0w+o+2G2vjxRzSyTkQkVltqD//mPLCqCJhcvWCGaYQ/YsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429168;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yQkbxa+v4qfv6FIl8Fdk0+ULjUNUqmKqQNdOQ4cFJlI=;
	b=wQ06KJ3q//0cuqL2ijgAjz6VcaiD8Y0/M/XxmMtFksA/wdoqCN1roRvKCYSvesn/JnUE
	 WRg7tlb5QOJS4ESFIDC1N0XBwBRnTTsKL1MWTYyhYQj5tiDWVnMQwu3+LBBeskvHgqHw3
	 7fCof1Aj51dVA3pDKIl3sPeb1Xp9dxLde4x18yN576Yj+EmIL30+4FKU9z6Dj1QinewaO
	 Cf8RayQ9A+8/FaM0q7aJSbF1yy8bXZQ9X2dKeudIdD8l88aMWNZsK/U3cr1SKZqxHdjoA
	 EKQNitiXotfnxucki6hdlGHs/LuZA66APnszBU2fIwZz3lZY363088iS/Qcwr/RpvzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=dH2NkJ4E;
	arc=none smtp.remote-ip=95.215.58.153
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D55A606A320
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 13:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D55A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=dH2NkJ4E
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CviwBbGG/y6GqpNfskHRzoFtDZftIZeSqhPnjQkzSa0=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797429165; v=1; x=1798033965;
 b=dH2NkJ4E/lyVQaYKz86nIVabTdfCxTJAPnQLEFQPEbjXrT9ImAJL7SYZ5I96xiL6sJm5yHC1
 acoH0P9YGMzN+hdE20SkWbhGMCA8aiUCpTGc7B3odyp5yh7hcm+aj3i+/Lmz3jqVO+cCdfSyVJu
 fb8KLOlZbJDgJoL5KAgS1wWlKMShT3E4+JhFbWdCZpMlQKPgbjBewS8tQSjJsRZNIwHmXamD8CW
 cWKi9bOdh4ra3bX6zKdQtogLUjMpY8lLXZLPGSm2hU6xEhRN+Z/upzmDyAHrJk/KwatgsNgH1+P
 gDgkVIBcGYm+GVVbKF1G6KBuyB5Rvlwhq3iu3vW+bFk+Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9763cab111389ee4;
	Wed, 16 Dec 2026 13:52:45 +0000
X-Mizu-Trace-ID: 9763cab111389ee4
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 21:52:38 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Chen-Yu Yeh <chenyou910331@gmail.com>, alexs@kernel.org,
	dzm91@hust.edu.cn, si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
Message-ID: <ayKXpjr5LAFSV0cy@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org>
 <ax93PbuIcWfS9Y0C@wyuan.org>
 <87pkv3x3ew.fsf@trenco.lwn.net>
 <ayDeuerOiK5MDg8x@wyuan.org>
 <87cxr2v7wu.fsf@trenco.lwn.net>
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
In-Reply-To: <87cxr2v7wu.fsf@trenco.lwn.net>

On Tue, Dec 15, 2026 at 09:13:37AM -0700, Jonathan Corbet wrote:
> Weijie Yuan <wy@wyuan.org> writes:
> 
> > On Mon, Dec 14, 2026 at 08:55:35AM -0700, Jonathan Corbet wrote:
> >> Weijie Yuan <wy@wyuan.org> writes:
> >> 
> >> > If nothing else happens, I will send the merged version of these two
> >> > series to Jon by Wednesday at the latest, to avoid getting too close to
> >> > the merge window.
> >> 
> >> It's already too close to the merge window, really; I've already
> >> settled docs-next for this cycle.  
> >
> > Sorry, I was being very unreasonable. I've noticed days ago that
> > docs-next is already frozen, so I definitely should not try to do
> > something before final release. I must have been out of my mind,
> > sorry.
> 
> Please - no need to be so hard on yourself!  You've been doing great
> work pulling this community together, and it is much appreciated.  We
> can work out the details :)

Truly appreciate the kind words Jon! :-) Perhaps my wording was a bit
exaggerated, but I was admittedly a little off that day and sent the
email in haste, even though I had checked the calendar. Will pay more
attention to this in the future, thanks!
