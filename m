Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377313;
	b=Otg1r03qHikH1h4o+f/Y0vMk2xhofgCYtcwuzy9Pl/G8OWP0l+ewf84CBtui22C8kLL8
	 jYHE85+89nRLGKQCvt2p2OlqZLe1MerjbqlTIztKjk3+8lpJRPmJbk8TbVFTjkrGvYt0L
	 4VWtO+w9coaXH832ybG3XJ6421yr6XVZ6poZ2rlv9JYGVHocq34hh8OoRlq9TNgWynADu
	 ++0h6ACMiPqQNfLU3zpBSDik65e5tAefd2IBe8GHzqt788ZNi8ly91MQweqoRJJ9k/7+G
	 ZUK/cpq9c5Xs2SsWx8YcqRVGMiEDUqHheKddPaO4G50qqrMeByy27lSlBamU5iZKzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377313;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CUjZ9DE8m88n+X6nTBrvxR0MKDoEEAh/GtyPtWhCZBM=;
	b=aFue7Qupt7lrGNzHS/BmApucMokMoKseCEGA+BiT0c1UsCxQ27uK8z+Hi8SbdAp0mxj6
	 SnjIt392k3XdC6pDNIWsdIyM9qn4x669DqATJTA08BnLQpdTITnS/NKwxMh1sVz5z9eZ/
	 F/J/oOS9/pIpECu6xj/cJcACBpsAsM8TjZfeygCr/wiCC5JvLB1jBoTnQh7jF6wlAaSNx
	 6vW/IMOFb3h/yc9GnsmlqFRN0an22fBuY179fiGcPwYvrDGJ2FIA4pvxRhnszqceKlAVx
	 sStT3KMNne983t2gVu8ugx28Q9wMFe4WQ1butIWAI2zEm+PL0eMb9mlJRjKr9lo4EyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBC8606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBC8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lail54Fg
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GUalK1uM8FxSKT+1NZ13P/kin5Otz7VR0aWz7s1GRF4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377309; v=1; x=1796982109;
 b=lail54FgBIwf1XnUSxQebsyi82XxI0NxwH0ThM4X8+QIpDI7Sl/X+IgEXAQMdwdfS2YqcawG
 YeOjmD92uqH00bHywx6j+6cM6Nu5RftKGgFTXaWQckpl1TEovJA7zsX7ftosNVEJh6MhI+oDfor
 vPqwf5TmMxcXhLWVE9ZBPkAC+kk5lyrJFZl+ddpgxiz2xEP/py1PkNjo6AVAyu+6OWXuQJOOSZ/
 wvMBAfvnaNgvyatXgsG3ubB1OerUIziAG3hFupGKYYH8yxQe3q0yDty7mSZ+fBPjn6MtN3yT14j
 Lsq81diufTfhiywzBhlwpW4MwWgh080STtA+shEowTLSA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4089de405a16d5e6;
	Fri, 04 Dec 2026 09:41:49 +0000
X-Mizu-Trace-ID: 4089de405a16d5e6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 17:41:44 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Weijie Yuan <kernel@wyuan.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: submitting-patches: use git switch to create
 branches
Message-ID: <axKK2I-E96FJr73A@wyuan.org>
References: <ardqGdjnd7kC1B-E@wyuan.org>
 <87qzfza1v9.fsf@trenco.lwn.net>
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
In-Reply-To: <87qzfza1v9.fsf@trenco.lwn.net>

On Wed, Dec 02, 2026 at 01:01:14PM -0700, Jonathan Corbet wrote:
> Weijie Yuan <kernel@wyuan.org> writes:
> 
> > From: Weijie Yuan <wy@wyuan.org>
> >
> > Git has been promoting "git switch" since git.git commit 328c6cb853d7
> > (doc: promote "git switch"), and the command is no longer experimental
> > as of Git 2.51.0.
> >
> > Suggested-by: Nguyen Duc Thinh <ducthinh100812@gmail.com>
> > Signed-off-by: Weijie Yuan <wy@wyuan.org>
> > ---
> >  Documentation/process/submitting-patches.rst | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)

[...]

> I found this languishing in my docs folder ... applied now, apologies
> for the delay.

Thanks, Jon!

I fully understand that how a small patch like this could get lost in
all the list traffic. I'd nearly forgotten about it myself until you
brought it up ;-).

Thanks.
