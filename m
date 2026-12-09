Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810294;
	b=GCkTir8KoxYxjnZAZQ/lZa+qhPJ5rswCrtHE7Zsi6xGBwRbR7nlEjLTgsISg/pAU9Ks4
	 UQdIz3bcclfVkihZHq6hUKeU9QU4ZMsfnvvKcJnAjF9lew4jtiA7Pf9FpjNeQ+NiLGosn
	 t584A2qSj3B1t85u4y8lraxNpJs3yGJQWiI7/UcnVqWGVhRAbA8msVV6xizvm6NO8/JTM
	 pacF5xX4ND38i4GVus3+X5MGVuXy9OkAsjilSW/0zhZhUY4eScbkVATi4IyWH4KsZVBTC
	 Hgk9T57Ox8voqmqihSMFVBA5Rx+GuX7I75TMg5njz/Ia69HpkQy69GHYIMr0JeRAwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
	b=CJ1f88YSuh41mVPspnNQXdZKTdMuIF0ZBCB6W6BbvO9ZLfDpVT7uK3Ncopm/ib3hEfTP
	 aa4ub64yeC1LMWe/sqH0IDD78+Q6P4KkW8B5pCbZuaY5HvTTPqGXhO2veqIRNLc7oxrLP
	 8+2gkzMGPcR3LhzylCriYL0Dcl4yXtiIXi+jjfzsRrCyvmEQpjFpdnq9x6vDIetQm8fMx
	 MCL74xPPK6UNe/Qyl6i6dLvx6fZ5yo8tFGBGX76qx5cKCXa9oyhwpOnMBhuPHGLposrVt
	 nqOw/yx+3pL67bIKsGWx08U0NnI0rzh+L89WQrFnugvVfJmKN2bi9Q8IPhmQZ0JnCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYRL5CD6;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A88606A32F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYRL5CD6
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so328356f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810292; x=1797415092; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=FYRL5CD6z0YC+3I0zvUT7vvgDMOLnB1/1VGay1Y9bYftYhzplm8rUca0HpQrF9I4CY
         7rJxUvtjm7pXZ9JWd0y6nFm+jXzh+qKytKXGrjRvqbSlOznAn8SXXWAiGo8ddX/1wj30
         aS6eTFr9u99lVbhs12ygLy8JMEvnHdg+ZPQvChZ3zWhSlnYjzMazpr7DE8YHpM3qOaYM
         RLOWXpe4cpPl5Ku+o8Dqi13WraHXZpRUomRXaBeKE39ZVhRSYlB1pzVCuuB8wrtIk4l3
         oCzSOzcG8M9HRQr+XcpfKFKh4awJhZumLxGsKxlKBZIlPV2s1M/WeZiYuj1wN+Y0QoXV
         Cnwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810292; x=1797415092;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CjAezUtJhg7KkDtTtH0Ofg6Ys9uIP/7lrEmsmc2C6Wo=;
        b=RZQJIUwjm+zjhSEBkkbp+jj4J/wzgSWdxPW+RLt1zafnNlmnZXCt1sP1Ux2NzlenEv
         Ph9QL77toj6akFpDkqln5LPPP5bWPPZCSkb4JKc1Sn817GWOHQRo4pDfcr5+P57IBvE0
         oYm5B2IXPK9/ifjR9shG3q9fzaxjW14eGCyAMvX9TYazk8+phKL3sg6ZSD9PlsZHV2HY
         U0bTe2U85nlKnIPfHegGxXahDxdjCgS6MjCrLd8s+HeLS8mV26T5biW4wdGE7jYuXRUj
         zmDDdp+GDmHiwU4vydo0zXwutARgKPSgG7W6lsDzsRQFjq8GCYlG32azGESvIVJmBr4y
         eETQ==
X-Forwarded-Encrypted: i=1; AL+hErEZhRjsnjFJs9CJ3q0r5qRmXAT1d+Y3Mtil8TQ8AKN1qnj6Haf4RJg0iGD6+EGlq7yB1Ybfi2LmU0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxIWVfBnE+W8Q4DyRIwKbD6RSgAjhWX406bqZ86gfF2yfQexcn
	ZsNjt/H6yt2Q4K4OJfFE9fQw98uRpPNUAx59eAZs63RrNCt5wq1HQdSP
X-Gm-Gg: AZFdTZcHo8ShgaD7V4yBChDBZxMU3JYbTAZMZ58lPQpBi0aLip6r1Skt3qnWuOo92BA
	BpratzgyV0OyeLKTtdZ908TN6N7BBRAxOpvhSBRMGuv5lccJKT78CFmaDlNHx7/D8W6Lxqtm9/G
	fmQI3txnTMyJeCe0PuBCbVd8dwpjPGLeU2t+SYAR4wM5PMwhQZyltA4QpUck9QagQkd0Vxgv/t8
	GizbqS8oY1WLVt+9h7tQ8+N0YLae+J8Q6qLQjLLnLxIYDJe4foFUiERAZ2k02IM5vaWFPiAnEmi
	ZItoikGBwt70gMQYB1TAzInH48XH/9iYPm06KmuCPygg1Yob0uwqhQsLQfPKyjLeCCkHzx4jl1e
	dmew4Nx7MKlDQUT1ZhLcjAhKP1iIRK95QJTntUd7ZfRUCHRR5ogkvzy+xfVHhz61hRnwrZ3b78m
	dpgRzuIFnQj8Xo+clOvUKCjByp2hY4Aa1k6TiHi5RZoQ0+0nsf0FkX6hB3e1pjANbUXmHhizJzG
	WFqnGV24tDHlWidV8NLaSPzjoxKMqAzDSlnbCnf+gqGuKjlEQTVHPdlERXcA+9yJaXFdo1xdJwf
	U4+XhqfokQ0vkkv8rzanNHALqi5dhIhRJwfxTZlCzV/5CsDgHMmG
X-Received: by 2002:a05:6000:2997:10b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4e049abfbc8mr3141521f8f.51.1796810292102;
        Wed, 09 Dec 2026 01:58:12 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm5003014f8f.34.2026.12.09.01.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:58:11 -0800 (PST)
Date: Wed, 9 Dec 2026 10:58:06 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Jens Axboe <axboe@kernel.dk>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261209.e363682beece@gnoack.org>
References: <20261207202349.2805999-1-mic@digikod.net>
 <20261207202349.2805999-2-mic@digikod.net>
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
In-Reply-To: <20261207202349.2805999-2-mic@digikod.net>

(Adding Jens to the To: line -- could you please have a brief look at
my reasoning about io_uring below and confirm whether that is
correct?)

On Mon, Dec 07, 2026 at 09:23:47PM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.
> 
> This follows up on the standalone documentation patch by Noack [1] and
> the discussion of delegation [2].
> 
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v2:
> https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
> - Warn that sharing submission access can delegate authority through
>   registered personalities or SQPOLL setup credentials.
> - Explain when to enforce the policy for both credential sources.
> 
> Changes since the standalone io_uring patch:
> - Narrow the credential discussion to explicit personality selection for
>   a delegated file open and explain why registration order matters.
> - Place the subsection after "Rights associated with file descriptors"
>   rather than under "Current limitations".
> ---
>  Documentation/userspace-api/landlock.rst | 26 +++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..0fa4bfb4817e 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -8,7 +8,7 @@ Landlock: unprivileged access control
>  =====================================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  The goal of Landlock is to enable restriction of ambient rights (e.g. global
>  filesystem or network access) for a set of processes.  Because Landlock
> @@ -688,6 +688,30 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +Sharing submission access to an :manpage:`io_uring(7)` ring can let
> +another thread submit new requests that would be denied under its own
> +Landlock policy.  This does not change that thread's Landlock domain.

Phrasing nit: Replace "...can let another thread submit new requests
that would be denied under its own Landlock policy" with "...can let
another thread submit new requests on behalf of the thread that
created the io_uring"?  (I assume that this is what would happen here,
and it might be a bit more specific to say it like that.)

> +Share submission access only if you intend to delegate that authority.

I was under the impression that "sharing submission access" is not an
explicit step for io_uring, nor is it an enforcable security boundary,
because write access to the ring's memory region is all that's needed
to insert new submission queue entries?  Am I overlooking something?

Yes, the *idea* is that most rings are used by a single thread, using
IORING_SETUP_SINGLE_ISSUER (see io_uring_setup(2)), but that is only a
performance optimization, not a security guarantee.  In my
understanding, the kernel-side io_uring rejects io_uring_enter(2) for
such rings, when the call comes from the wrong thread.  But that
system call is only a nudge to the kernel to initiate processing and
such -- the placement of submission queue entries happens entirely in
memory beforehand, I believe?


> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.

Since IORING_REGISTER_PERSONALITY is a separate topic to the previous
paragraph, maybe set these apart with a suitable paragraph lead-in here?

Or just rewrite it in terms of bullet points, e.g.,

  Operations submitted through io_uring might execute under different
  credentials (and thus, under a different Landlock policy) than those
  of the submitting thread.  Known cases include:
  
  * Cross-thread SQE submissions to an io_uring.  These will be
    executed with the credentials of the io_uring creator (SQPOLL
    case), or the credentials of the io_uring_enter(2) caller.
  * Explicit credential management on io_uring using the io_uring
    *personalities* feature.

Maybe that would be enough?

> +
> +If saved credentials should reflect a Landlock policy, enforce it on
> +the thread creating the SQPOLL ring or registering the personality
> +before it does so.  Later restrictions do not update the saved
> +credentials.

Is it a guarantee that a SQPOLL uring won't execute SQE's on behalf of
a thread calling io_uring_enter()?

This paragraph feels like it is "advice for users", and as such, we
could maybe word it more strongly:

  If operations issued through an io_uring should reflect a Landlock
  policy, it is suggested to enforce the policy across all existing
  threads *before* setting up the io_uring.

(This is a bit stricter than what is actually required.  Technically,
the user could also do the enforcement single-threaded only, but that
is in itself already something that we shouldn't encourage.)


> +For example, a sandboxed thread can register a personality to let
> +another thread open a file on its behalf.  For that delegated open,
> +any applicable Landlock checks use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

–Günther
