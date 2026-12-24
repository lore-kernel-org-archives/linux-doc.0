Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113259;
	b=DDnDvtLdml2y3OuxKfygB0bByc8ztfFOq+BKFCIPSlnzoG8X+vvaUpmwSSnEDEkcgokH
	 wKjAz6l5P7rUAh/zzdHAs+ypSm4uI9eKPcqWHcEQEOiMKkucPp/AzOtODNfbUa+mL5nVO
	 ZLrh3ogaC78QTlVcis+bHcuj7ch5EPlFmb3uRgqFn0VCXU9IANMMnI10o8I5ObVMSB6sn
	 mHYfapY5y2xFWbAO8lp++79Vh/dvOvKHHSDwpe/tTtbqfLYQY8EztjaqFZx/b8Hk9u7R2
	 Qr+tg3H1YFfZwJ0SAQ06BTzEdwoIbBoP1Vwfrjy8N5ZJRAJDMa5/TlSRIDrGmGO1QPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
	b=J+LYGGwTCrs+F/7a2D0jI7IB5Ctz1jrA5iv01REqoSLGfcJ+Bbh6L0vsW5OkYRbCdOUH
	 4v80KpLjGZo4ve2rkOrJbbw8UIBPjjjSGbfsZhzSBf1++SVWFAooOnk4KiefXgc8FQ+Up
	 ZnYVUfkYRq0yRez2p2cbB6VjFWskeC7XSc2aNwGIpv1IK2AZcCJvI0/P5VmKwO4KWXggX
	 oMfO0z6Ml46UtXtTpFs9oaGnGo+tK2S2RZ6wNniwK/oAHbHevJLNphaz4T2xVc/9s3Jm1
	 1rv1e7LyA5g39J/A8dJHtQ3nlwNiWyB8cz2W+fShVWq7aQTlEkJKh1OWqJeDRl+PHYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoieqTK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC30D606A31A
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 11:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC30D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoieqTK2
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-953962ef897so272099385a.2
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 03:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798113258; cv=none;
        d=google.com; s=arc-20260327;
        b=I2FaxeMYLGGVXEkxRqddvaVfkzcmxDN9vmeBBblGPb4I5YlLfklVeWw5BUodFFrvru
         QrdRrfvYPCHEYmdfipKTvW8tZ7mW3etZMuBYEV0o5TMfJ5NSQBiYIWWPhPWKb6S7N5mo
         tlurDp367Y5DnOrvs/bV7yMRyj8K0bj7n6Bq6n8tCaqJz6URay6iS3tHJ+1sDYL+S3wy
         EMHiynm5dcmgVTl3ncBSsuu4W2BHTW2gv7PPwka8iPNLfTccP460V6kH9F5N0cMT0NyN
         MOfX0bibAHjs8htaZftR5BB4g54p78qBCleqS/vAKCZF/0w4MTwHdeQsaTdoGTxu0G7D
         JGIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        fh=BetYeyd9KwkOmUzdUjW8xQpZADO4h9yA1o3hVxYGRdE=;
        b=iyYZ9EKPAmkltLW+CtSLcFxE68+IHOBeDbPBX5vAntCiNImmUbp72COYKymAXIXw0O
         uwJ+FBGtmW3DUAdBtqMtzJoKQhHrjAABqGTg56NAiuCUIhPrzQ74AgbjZzDd3xDx3hgi
         Htv4dAvcAgNQiRDkCqznSaoUQwH9OzjB9/6n+PiTaG6VYhoIjHUq3E/Cyh6QvxKl+JM9
         yWe57+3MrGPGnn7Xj98zh4ISsgCaVxOVmCfn3jXcuPHI6/hsEx/cj4+11RlCnpJdPedw
         FAV2ZT0kocR1YzYI1Ytfm79SY4uWaDMs0lq28TGSTtXEb4rbY4y+/ZiAdjLCrP06OTis
         VYJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113258; x=1798718058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=JoieqTK24LHKIIUF21DOjAxEDvFp/pTZq5iQw6Bxkr9fpx47VKDDI9rorgquevs5dF
         qd3n+qBk+w2vPEieiinrPzybslcyeFq/+Gxiv+KjkAIwS0PaewCglEDGDIgo2SHX7wxw
         ls1BWDndYnPUwY2lAOG2HbdNEfSvpirpNtQHZVuQ3I+AJQYAWkyLfg1N3J9SIRa6qIax
         jMDBE235WwfejSFeemaJZW4rSO80kAdUD2SaBVcDEga82o1TvEs07i+bsSirqTOqQ2ue
         2aUpc7q9XJuWeRIqQg5YYCKhPMFeEl22qev7ObNAa9Wf4y7dE/pHHR8gpIFvF4hMePkd
         eNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113258; x=1798718058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sfxaVyZUYt2J30NfSTljSP7WmV8fngv5tua/rLcupg=;
        b=AfGpPu3PfvU+p57zobRAWBXRAHOsDp/fdRt3vBT2CltBKsf7gwP+xzg+DgCxcvGgNY
         RBv9P253shazobhsJyBNOdWtOSw6f+uwVOz3stua6aZU6Gnh8fSzGgCtF8bs+BzMa2X0
         y9fuqC0RjpN4vz4mbLZt7SqFuKoutkYyRNHYR4PooEqppAd/5XEglHzIYBA0c8c9AyJr
         Ru+RGbTyvvZjxLgtKR7pI2tgLQnYfTSlB+bQiZ7Pc0aUQ4uQl1QlqCJfiQCxPf9+eDAe
         SNZ3Pa1vHMzn98L5OQfnQ2Jeuc/iqomyLVMHaYhA0FPMUsQmCAm54rWXxmq4KTttJh9/
         61oQ==
X-Forwarded-Encrypted: i=1; AL+hErE2zKPEfOiSeZ9sDyhmp9A2/LlbOQ0F7HZbnAmW3dKnUathTeG17Tog+TCI8Q6uDqo25DOri86Jdu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8tPPZ/K3wARdWzcltFsbHs+OFLd2YdnlhPSYA7291RTCeXyS
	IeJ3oezXNW0j6wWB/XDb6aH+VViJndNHNd67Ayt4CaT7yL2HJEE7fCz1DKgR1CrN9HRGX8ypsO5
	Z0GpPTuiJlx6BpzEJ+thUXkIbXPYSNzk=
X-Gm-Gg: AZFdTZfMVrLJr2PXXhipBLGQR2qB7q5vfhZ7SgGXaAaO58qX30daIs6ubQH7WUdtAE7
	H376fEcou8lMgNnPUe+GQ9AWfWfm/MhFq16v8GKZg4VE0vJdmwJ0lom7lgy797aXCOrelM7RTAt
	JhKFq/sJxHx7KsXWHKn9eIfmFItp3RQAv0CnoOxh/VAtg6o+jqW+VXYqLbAj/m4Y1NCDBaCWfOu
	f+DU/lnpNn/rPcx0e/OH/uViyKGN+UpaFSfM9RbVb7pAxOjRqvZf1eGyyNbU853/s3hWXxmbXSU
	f3fms/x/nCd6dN2yrtmZCLn8yCcmwR5aL4pmimcFgCFbkJVG5U7vlXVjGO8H62y7x503QOCIAkj
	P/CM6cK6LX6J93z/GJCrH/prpjGoFVpDtGQxm7a8q9sR5VlqRbiJQe+7LZaR7RNotvg7l6FoUaF
	LIXXGHHRTwGeEeYnI=
X-Received: by 2002:a05:620a:44d1:b0:93c:2c0e:7ac with SMTP id
 af79cd13be357-9562b365f95mr1609150685a.53.1798113257732; Thu, 24 Dec 2026
 03:54:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
 <20261207151400.91251-3-jiangshanlai@gmail.com> <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
In-Reply-To: <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Lai Jiangshan <jiangshanlai@gmail.com>
Date: Thu, 24 Dec 2026 19:54:06 +0800
X-Gm-Features: Aa3M54oEsObwHcqghgyu6jiULKDhrOjsR3nAfyy4iAIh55zc9vPi1VxdfJlamZs
Message-ID: <CAJhGHyD32eU8cAN3cvV7eoTvPQdsfomErU62-DpFrCyJJhoqHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
To: Peter Xu <peterx@redhat.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshan.ljs@antgroup.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, Andrea Arcangeli <aarcange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, Peter

On Thu, Dec 24, 2026 at 5:45=E2=80=AFAM Peter Xu <peterx@redhat.com> wrote:
>
> On Mon, Dec 07, 2026 at 11:14:00PM +0800, Lai Jiangshan wrote:
> > From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> >
> > Reading a fault moves its wait entry between two queues. A concurrent
> > waker can see both queues empty during that move, so it needs a
> > sequence counter to retry the lockless check.
> >
> > Keep each fault on one wait queue until it is woken or withdrawn. Give
> > the stack waiter a second list entry for unread faults, protected by
> > the same lock. Insert faults at the head of the unread list and read
> > from its tail to preserve FIFO delivery. A read now removes only the
> > unread entry, so range wakeups can check a single queue and refile_seq
> > can go away.
> >
> > Unlink the unread entry before publishing removal of the wait entry
> > with list_del_init_careful(). The faulting task can then use
> > list_empty_careful() to tell when it can release its stack waiter.
> >
> > Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
>
> I didn't see anything wrong, and it looks like a good cleanup to me, feel
> free to take:
>
> Reviewed-by: Peter Xu <peterx@redhat.com>
>
> I also cced Andrea in case he has things to say.  Only one nitpick below,
>
> > ---

>
> Removal of mb() is implicit and not mentioned, but IMHO worth mention
> commit cacd9ae4bf80 ("poll_wait: add mb() to fix theoretical race between
> waitqueue_active() and .poll()") in commit log to be clear.
>

Thank you for your review, I will update the patch after rc1.

Thanks
Lai
