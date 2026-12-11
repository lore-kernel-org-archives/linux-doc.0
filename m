Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967879;
	b=CrWsmQSrNSEztAaMfwTejRKi/+5Kxy3Fj/QdyinvGFhRvTbdv18vr3A/2S5y1sqi3jrQ
	 H9x6wkEE6qYgmxeEWxatIXCexBZHeYDk6hIGrCxc8Fpyt1ytnjEVpcg4lUO6hldrl31RY
	 L7ids0whlBjmEovlgA884/pCU39pUWxIbK+yEfL4TcYUnZzbEXlLFu3N+4uXPUu9o8Zbc
	 6OGKi2wLh+gZWb/r/xSvN1Xw1lMLmiJ/vDjYd2xercVkfgIKzlKW3tYoKO1mIWT+AzC/6
	 +6Kgbh1X1HahUiM9rmBcG+5NalEZgXoQfBbL2P7J/Vdvab7GVLXKVNP/Jy/NW2j/WEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967879;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TPe8cIlmecXs2SpHIj5ieVWX3HvFRenI9qgHG0UzMcc=;
	b=SxaPJ4W8jssQAa/WYFfcq/e+JqtA6QLEveHZPhKnulnc5zhlFdgcW6aPsQn/eAnqbq9h
	 lsbTXVuJggPI104YWkdp2Z9t18+EB3zbGhryGSUUE5ZdTIkcQ2u1VXlk3cLLYji07Jg02
	 4vmkjH080oqFWjMU0tu3HuUnYPgPAhP2gNo4XjVg5Eyy8c7qkdAbBkQkWSNWcDxXlEtmn
	 xPwm7VD2IY9ei+NZ/XG+OazcesinOJhaJo+b8nJawG3lwM3NJi90sUNW9Dx/zCqB7vTYU
	 lNPxS8q5QAGoO1S668GhNai7LOTHhWUa3mSESt+bXqElkKB6JTCOLOLVjerleX7GjVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lY01aofV;
	arc=none smtp.remote-ip=95.215.58.30
Received: from mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07364606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 05:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07364606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lY01aofV
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nYkOxTHxY8BSgmAy+Izgd6hFeESxkKgkcgUG0u/yhUc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796967877; v=1; x=1797572677;
 b=lY01aofV8/q/XK7lSgzcwaMHPszdqq6RB/bd7qiRtR+22nWCee17Fvw9Th6BAEhEQQcdOAsh
 OHtn3DeI+7vQU0IJ5bXcihiYCyEpFlEx9o8kf/A/4rt/T49yML/SfZ/Uty6LbC37I4SgWWLV21j
 D/ihkPQcSrJxNPpCeFS0jauaFs/smlI44GuE9jHVTetMP34FOq01rfkIOEC7KGBiqYYC4n5ORSX
 +RLj9Ol+pVzNFtfi5AJOzsF+zDJhOCoQTvNNNVebASR1A18bmuCp/H3Eul43W1z9vd3/QNH3Gd6
 zRP0k341H2LM95oJTOLNner+EIdqxeFoDE2DqL9soGAHQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4407520a1cb82a13;
	Fri, 11 Dec 2026 05:44:36 +0000
X-Mizu-Trace-ID: 4407520a1cb82a13
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 13:44:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Alphan =?iso-8859-1?Q?=D6zcan?= <alphanozcan@gmail.com>,
	linux-doc@vger.kernel.org, skhan@linuxfoundation.org,
	rdunlap@infradead.org
Subject: Re: Proposal: Turkish translation of kernel documentation
Message-ID: <axuNwCMyHGkNMILM@wyuan.org>
References: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
 <axjCZ2BdEo1AnEBz@wyuan.org>
 <CAO3e+BhB1OhWvt1=WMrRnSjVCm7PCT6w80AeNZViFp3V_Y0FQA@mail.gmail.com>
 <axkXUcmUixeP_CZy@wyuan.org>
 <87o6auzgdu.fsf@trenco.lwn.net>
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
In-Reply-To: <87o6auzgdu.fsf@trenco.lwn.net>

On Wed, Dec 09, 2026 at 07:18:53AM -0700, Jonathan Corbet wrote:
> Weijie Yuan <wy@wyuan.org> writes:
> 
> > P.S. Why have there been submissions about three new languages all at
> >      once these past few days? Have there been any related activities
> >      recently, I'm curious.
> 
> I think people have discovered they can use their favorite LLM to crank
> out translations by the megabyte.  Clearly we're going to have to think
> about what the policy should be here, but any new translations must
> offer something clearly better than what anybody can get from a machine.

Sigh, a tricky topic. There are quite a lot factors and aspects
involved, which has left me a little unsure of how to put it into words
these two days.

And I saw your post and others' comments on social.k.org, I'll join that
thread soon.

Thanks.
