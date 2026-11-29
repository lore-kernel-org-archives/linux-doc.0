Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940312;
	b=vEM1cVsUAGAAZ544sUOdGC0s/9iDJ6DUpPx4Hqojdi60Dutulqun7O3xrq9OLxVUBr1E
	 unFpcKZ7CT1BXBww381v+jNj6haL/ylfUAzIleECOnxPislBibnB5NB9TvjQUZcqFMwHE
	 PusE59J2+ZMobXSYDerHjEZpZsTaT6eZh/KXsYXVNX1wZI9YbaF40g5UhM3wUuhQt0ZGa
	 KKIdnjKyyYPFwSrf4qBaSq64FrM/k3gjnYGoR9zPoqeAq8AeEk1olDqyyiqSlgXoTE6V/
	 F3eTk2zSe/Kjk2mK4hJu3WE97Lw9DOYPhTmhKBZq3ALivHx8PlHdxrs1kb1b0NJS6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940312;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/nFtrIR9X3crNLq1mWwJFg2fl3f3/wID56L+j64yLFQ=;
	b=MLjTC8mpM6/p3tbtex9/1yBfgKlq0GLwCT/HhWGvzS+nh8id8/t9ZtGogtUx3c5X963Y
	 xpwtW+3WZjf18WORhxJOkh0NTUugSPPTw6a7ZTuU2FVBe+2/vt3cRaOvVzJRvY4qHr67a
	 IwuDBsNulCdi8krmoHYn5yNhl4jjVVhLphPreAcSBseWo0apFtBg+RtrPlZDE7TX6AK1O
	 gpZVUUbFvN6k5L3E+lrw/Y3MmiHCUTp8xhjlfHZOv3JsTDU1L5Xgl632PXQ4ymc8DHdAJ
	 KiIIWEl+tVyN3G1BrJN9lzYA67DWVRNW1CmRS8P7eED/F6JME5Jg4v30uQdl90LXBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="p/PdbzNF";
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5AF606A325
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 08:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=p/PdbzNF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bIkXgIAvn7FIKbroYVjYSxSrW1jMkjSeoc3oLPBM5yo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795940309; v=1; x=1796545109;
 b=p/PdbzNFrEEa7+80QZbgciEwHSQ0rhljt0uHktFgRtbdNTMFRDwHwsHdbFZ7v4Lj3caH4mTb
 Jiylxm4rTlLH9ag0l1gKrvRBCKq9ZR9tDukvC+0pXiCMjCQbUvgeOCUoH3JALSnJmWwrF77z/TA
 aYWegm4La4tUmH/K7X2XrFOAzl53y8vp5zQH/6BVcf2kUczfWV4+G+0JFJ9K1YtsFOvpPW4YygP
 AeAIzZgPyngtttSfElWAyymi2q9myH+PbYRMcBW5xaBMlRJGK16+3ARn57TV+fPHlmTvxtQnRYd
 Ykb3kNThSX58AJ1N1Ps7SJFbCEIpYAHIcJs+TabHtbj3w==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 31b759bbeb5ad77b;
	Sun, 29 Nov 2026 08:18:28 +0000
X-Mizu-Trace-ID: 31b759bbeb5ad77b
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 16:18:23 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Daniel Pereira <danielmaraboo@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	Federico Vaga <federico.vaga@vaga.pv.it>,
	Akira Yokosawa <akiyks@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] docs: doc-guide: add a guide for translators
Message-ID: <awvfz5mt248Tu8x-@wyuan.org>
References: <20261119041009.63651-1-danielmaraboo@gmail.com>
 <20261119041009.63651-2-danielmaraboo@gmail.com>
 <awrmgxPwwPICvTVG@wyuan.org>
 <87pkvok34q.fsf@trenco.lwn.net>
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
In-Reply-To: <87pkvok34q.fsf@trenco.lwn.net>

On Sat, Nov 28, 2026 at 03:22:29PM -0700, Jonathan Corbet wrote:
> Weijie Yuan <wy@wyuan.org> writes:
> 
> > So sorry for bringing up this matter just now, here's what's recently
> > re-discussed in zh_CN:
> >
> > Some contributors are adding unused (not referred) labels when sending
> > translations. Basically, in most(?) cases, they see this label in the
> > original English text, so they add it accordingly (and with "sp_").
> >
> > So far, sorry that I haven't systematically investigated the situation
> > where these labels are cited. But I have come across some examples where
> > the labels in the original English text were not used at all. So the
> > labels in the newly added translation will definitely not be used. Or
> > there is another situation where the labels used in the original English
> > text come from articles that do not yet exist in this translation, or
> > vice versa.
> >
> > For consistency, on the Simplified Chinese side, we have roughly decided
> > to follow the first principle, that is, do not add labels that have not
> > been used; if it needs to be used in the future, then add it in the
> > subsequent patches. However, it should be pointed out that this might
> > require more work from contributors and reviewers, because sphinx does
> > not warn labels that are not in use; therefore I mainly grep them every
> > time.
> 
> Seems reasonable.  Even better, though: if there are unused labels in
> the English docs, send patches to remove them.

Yes indeed, I forgot to mention that I'll proceed to see how to insert
the content here into our current docs soon. I was a bit off last night,
so also, what I wrote above ended up being a little awkward and
incoherent, ouch.

Anyway, I don't feel strongly about whether my comments above need to be
addressed in this series, so the series could still go in for 7.5? We,
or I can later send follow-up patches for discussion later, since this
affects the English docs as well, not only translations.

P.S. I saw that you were in the hospital. Hope you're feeling better
now! :-)

Thanks!
