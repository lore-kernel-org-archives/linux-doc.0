Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354182;
	b=ohJflbV1dfbOZv4HYCJ3kdUA1Hno95KWelpS1ljoyGaDSIZbS2AbTeJnMhiI8nrAnnXW
	 bYvWFCwii7ThaosrCbKapPXEb2F6ilKwE1FJQlmnxswowtXs//AbTGsVhWKSassNuIJ/k
	 1Jqcl82aiYKaJ5+HHxvYKxo5ssWqEZwaoiNpic/w0Ire08epRywjNOR7VB+0no2u0b2LF
	 cVTk4+ll8jeLcnRtl4Sp6Lax+TsiAUEjuaFJGN1UQ0OYFdXdQIUMMtFMyTDedopOQWuzr
	 XA6wfyrI8j/7ztQIXmpyrZuHW2VkdjvXENng1jXzL0SNhFXhv/2rXJPXlA2TE7Gz42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354182;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p3gUwI9JnImIuweaSPNEH5pBtsEMncGXV/iTrtUSQFc=;
	b=2+FxoOdIJW3A7p3aR6BSbiBb97HaAeUH/OMRBA5rCFtdTzGSCPLpxN+IMRjB0DJpGosJ
	 +rbVonCnl4pHGzgT5UQ2aqowbfdxkrB1vfCwuqVSG5b2CtXvpfIAj7fXk9q9xw6SZ137H
	 s2/2JlZKxJvTzoWxyBW/dl2swfBPABjSRQ00kfeVPlqp/N8sCGazMW+aFZLnYrC9ph9hC
	 Y7av95glKvZM5AU0kfted2Y5QiIWhUDKJXByDjeGE6ugIWfgiI2hQBaEpJ9SOuUIeMwUC
	 KonwZZPCZ6wrRmQBdzc6z8FmdN+f5oo2oUeVKEJZR7FbejZJCo5OAMw+EafSskh0yVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=IKyO2LF+;
	arc=none smtp.remote-ip=95.215.58.165
Received: from mta1.migadu.com (out-165.mta1.migadu.com [95.215.58.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62907606A333
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62907606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=IKyO2LF+
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qPZ3POmdn6wAvecogYzlwzn8STImRFuXMeSu/koZFWw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796354179; v=1; x=1796958979;
 b=IKyO2LF+y75Bn19ognnTwIepbTbpKG24Z2baBq23gtKuIZlnDy/W+0uIVV3d1MYW4r5NP9rR
 nk2VuRJfPVs36cMsqrKnEZrc0n2PwgnieuHk73NeIo0OzX9UruFT81URsRetpncToXLvAkHtb1u
 yHk5ZKBaQy0W4gfWoOhZrUcsvqbYzTe3ss/o9BdhkTRsv3SB7xfyg7J1WLuOFFx6LFfztcEvuMn
 GYEepSyRP0LRcnbR/GUGjJNhvUgmp94dhYBkUGhHSCE2YDXFOkVKuMU7R48VGLgpnuDaFzzrV2m
 EDUStq3OtOcQIs4FCSb4Za6nXv8t5CoM+sAgaXxcA6EzQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 945411b61d91fd97;
	Fri, 04 Dec 2026 03:16:19 +0000
X-Mizu-Trace-ID: 945411b61d91fd97
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 11:16:16 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Pavee Zheng <yanzzp999@gmail.com>
Cc: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pavee Zheng <pavee.zheng@gmail.com>, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: sync process/cve.rst with upstream
Message-ID: <axIwgGp9HbC8lhVD@wyuan.org>
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
 <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
 <20261204030815.48907-1-yanzzp999@gmail.com>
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
In-Reply-To: <20261204030815.48907-1-yanzzp999@gmail.com>

On Fri, Dec 04, 2026 at 11:08:15AM +0800, Pavee Zheng wrote:
> On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
> > Nit: there is not a base commit in
> > https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
> >
> > Where do you obtain this commit id?
> 
> (Replying from my backup address as Gmail temporarily blocked my
> replies from pavee.zheng@gmail.com with 5.7.1.)
> 
> Thanks for the review and the Reviewed-by!
> 
> Commit 799dd9365531 comes from linux-next (tag: next-20261202).
> Sorry about that -- I will base future docs/zh_CN patches directly on
> alexs/linux.git (docs-next).

Oh, got it. I think it's fine, as linux-next-20261202 has integrated
Alex's docs-next, if I understand it correctly.

> If you'd like me to rebase and resend a v3 based on alexs/linux.git
> (docs-next) with your Reviewed-by included, please let me know.

As long as it doesn't affect "git am", it's fine I suppose.

Thanks!
