Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806488;
	b=XN8m1A02OcBRNhuz4vuwuvwmrApegiqFF39M221JZuQp2xhLGhpYkuoLWl5JwEiHhibF
	 7y2jGOGBjPgNBApFDCWOM1CT4BHRp5xvRi4VYLtdLrWuJwNlx3FHuuK97/454AjKsNkbH
	 TqEJG+5SfbBmpCpZufvQScAFl+q5/RTuMUS0X7fxLjah7WWYYI7b1RvENHAhd9CMalEdb
	 Wkvh6YVFAxsS944/WIQaRnkBVi0gWZXmyWYTJsxLmfsCXXpxAnwHhPqYK5CvSebMJFCBh
	 nIQpWLkmE8YGo75AYFq/AYMjOn3vDldzpydHDhuMLGkeByxERy1LrvN/VT+trAB3r+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JYlF/B7GkL41lokLJP3h1d5+EyT5v+c2nnKfJUi7BSU=;
	b=I0kLtsnZkRK/eNmNWnTWnKu7jFvRE3D5FDEodYuhAYjJ8lu2NhGU9vmIjrsnEr/gqR7D
	 6h3hKYGITGCOHp2lAPgCuhohfocjLxfSiRgU59XC8fWr4KJz8P2PfkpKlsT0LzD0zxmvV
	 /7Y7pFtTcINE5XWVqXoBvFN4Pus/3xXZ0vKIyKj6OdMZtF1X8JBcVbPhNbEAEpoJa2NeY
	 BZcE3kHT4x+OFnQ4mW51wxue3EyWa0qvb2uQgyFjqk2QfmaX0J4Ywq/YHdQNRoy8ABKH2
	 d9Q2ILbrLnvcxoV4A1mIKqGgCH91kf9Lwak43otCUHpZFojhGX1bRBKsdXKRo7iXKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=iYXwDzjO;
	arc=none smtp.remote-ip=95.215.58.222
Received: from mta1.migadu.com (out-222.mta1.migadu.com [95.215.58.222])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D267606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 08:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=iYXwDzjO
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sF7OF133C1jXCsCwU/hojmX4K1ZDJiU5RvlgD+AA6wU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796806485; v=1; x=1797411285;
 b=iYXwDzjO9E5fKqkbPQJcW5OgRUX63QiYt7CwaOSmwinc7o4LMlylosFtfHMEk2a1mJ9JvMNP
 PKT6IF6nRBPTY1eKNdT116g8jAoxyJ4dF65kEEiylysZuUwWoluog+GJPdZ1F2xS4+5MU9pa6KL
 JiedPksCEIAuvnSXoeuQ6mHCMP0DtW59MPDtuvg3SfsUEI+83g7pA8iZBB6BM01AE0xXyHZzZdi
 cVuNtxcz3TjLZoi2rNlmxNJSg+Au/U0x1WApKkYvKJY+SZndfC6kwPZ5We9TIYilNTxISg+6XkK
 G8A5FbAgTkFx6bhKLbJ4nitRvHChMdoQ82VYrPzv9klmA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75cf324ad4b52284;
	Wed, 09 Dec 2026 08:54:45 +0000
X-Mizu-Trace-ID: 75cf324ad4b52284
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 16:54:41 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Alphan =?iso-8859-1?Q?=D6zcan?= <alphanozcan@gmail.com>
Cc: linux-doc@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org
Subject: Re: Proposal: Turkish translation of kernel documentation
Message-ID: <axkXUcmUixeP_CZy@wyuan.org>
References: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
 <axjCZ2BdEo1AnEBz@wyuan.org>
 <CAO3e+BhB1OhWvt1=WMrRnSjVCm7PCT6w80AeNZViFp3V_Y0FQA@mail.gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO3e+BhB1OhWvt1=WMrRnSjVCm7PCT6w80AeNZViFp3V_Y0FQA@mail.gmail.com>

On Wed, Dec 09, 2026 at 09:01:21AM +0300, Alphan Özcan wrote:
> Hello,
> 
> Thank you for pointing this out and for the reference. I am adding the
> documentation maintainers and reviewers to the discussion.

Sadly you missed me, but with the correct In-Reply-To ;-).

> I am interested in starting a small Turkish (tr_TR) translation series
> for the kernel documentation, beginning with the translation index and
> a few introductory documents. Before preparing patches, I would like
> to check whether there is an existing effort to coordinate with and
> whether such an initial series would be welcome.

1. There's no such existing effort as I recall.

2. On whether such an initial series would be welcome, you may want to
   take a look at Jon Corbet's recent words:

| But before I accept another translation into the kernel, I need some
| sort of clear description of who the readership will be, and how this
| translation will be maintained going forward.
| 
| Please start by reading the recently added guide for translators.

and

| I have to admit that I am somewhat skeptical of new translations at this
| point.  It is (relatively) easy to launch into a translation project;
| keeping it current in the long term is, however, a real grind.
| 
| You mention the use of LLMs to help, which can be OK.  But we live in a
| world where anybody can already obtain a translation of the documents
| into whatever language they prefer.  An in-kernel translation needs to
| offer something more than that; it needs human effort to ensure that
| translations are consistent and accurate.  If a translation team is not
| willing to put in that effort, it is almost certainly better to just
| tell people to use their favorite translation service.
| 
| Also needed is reviewers.  I am poorly equipped to review Arabic
| translations, so I would obviously need help in judging proposed
| changes.
| 
| For further information, see our new documentation for translators:
| 
|   https://docs.kernel.org/next/doc-guide/translations.html

> I plan to preserve technical identifiers and reStructuredText markup
> and review the translations against the English originals. I would
> appreciate any guidance on the preferred starting documents and
> maintenance expectations.

My suggestion is to take a look at how the kernel community actually
works first, for example, please do not top-posting.

See https://people.kernel.org/tglx/notes-about-netiquette
for more info.

Thanks.

P.S. Why have there been submissions about three new languages all at
     once these past few days? Have there been any related activities
     recently, I'm curious.
