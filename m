Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912720;
	b=lCsRIcMYqxCDuMxmZNbn+7nRjnBd5e4qpEGpec7IJUXujZ64wFLiJfTNDwcBjhhaWj8f
	 RwjSWJ+SY0EG14Csir2rMF/2KqJj1meaG1QOek9tTtxv1s0WdeD5+0S+i/GgLSWJNJyx7
	 IlXICp44GWmtw8/1OWflgG7sN8jCgHF5FnW38DHStiU5gBNkryQvX4z3MKYeHZtnNgrme
	 ymEs8UNgkBG17yodZR28NY0jqK7tAU8VOfs+fyPKw8u4rq0ZCD9N2HhMr0lmfSZ+An98w
	 0w1jDIdJZYCWSvH0EQc04Oabi4GXHoCvXcKTg7sKbIhTpBrmn9Mk8oc0yfPtOPi8G/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+WQzWKsAyqVBm9iMEJZ0xTgQQOjVateZDqZZmjjaKps=;
	b=bXpEn8DqBfRlksBdBeiJg8hYXqKVez94zRsVb9Qhzh5262vD7CDOFMNSXt/qVspN0uYe
	 De5CtT4DGvJRPkGpT1KsNyTkbKc9r2Ti0sKVX+2RQcrjAPXQth2y3qcKEU81e5rduemLG
	 Lu6RSFHsk8/As5JvBSrrF4ct44Yhj9uytxXzV6wkfFwGZJH/p9bDU8QgFqsVU5ADMHpkV
	 ZANmEC7lBWPwklf2xglG1c/XHI+1jNaBIlDKoWCxGeDBNMIJeyIJxMEvWKLQKAftZ6G45
	 XXjWwov4rJjVyq+bbIpY9TNjU1f9UVJtiDBw6m7w/DH+UHGUNHQzzQAsyOTXAcxIIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=fLPVd+sN;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DF9606A698
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 04:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DF9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=fLPVd+sN
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uRQAx8ZHiMoTavUqZ/TV+1nR9QBHY1KFnsGp0/6OP2U=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797912717; v=1; x=1798517517;
 b=fLPVd+sNKsJCXopsXSQh7bsa+dvEcyf/UsLYKOZvovOqp92N6dhYDfeebaz85GEHyS9eXk40
 VZSgdR+F1HuYA5RDyXSkDZ7Ge2FJ8JzLqlxEJyiJwtkU/xXuUW1+TRpdpYf/dStVLfF9uvRorDP
 WHPqittu6A5RY/ofljrD9/v6oWO4OJacSxroKiWBM9ZANmTBBI03FCbGK8ScsdE2KGudL4Nb5go
 6DiEFWV5NZVYJGph8FHkCE8TMR+63FRUuQRhPLbMMfl292v01LQl0KooJ6jsNRqqjEGAodHhBMY
 cR9k9KftocLHiNk7EKwT41Tic4KYEjClw1gp2aOMboUDA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16a258d8feef474f;
	Tue, 22 Dec 2026 04:11:56 +0000
X-Mizu-Trace-ID: 16a258d8feef474f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:11:52 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	chao.liu@processmission.com
Subject: Re: [PATCH v2 4/4] docs/zh_CN: translate trusted and encrypted keys
 documentation
Message-ID: <ayn4iGBBvDlot3n5@wyuan.org>
References: <ayk-nOo96DqwGRWn@wyuan.org>
 <tencent_979EDD73A493E1A6DCDF30A7704E9A553409@qq.com>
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
In-Reply-To: <tencent_979EDD73A493E1A6DCDF30A7704E9A553409@qq.com>

On Tue, Dec 22, 2026 at 10:00:13AM +0800, Yi Dongquan wrote:
> Hi Weijie,
> 
> Thanks for trying this manually. I reproduced the failure with the
> keys directory from 28ea7058275e. My original patch tried to remove
> an empty translator field that was already absent there. After
> patches 1-3, the index blob is e6fa2e582cb6, while v1 expected
> 6c6bd3517b34.

Ah, I see.

> Please use this patch in place of v1 4/4 after the first three
> patches. I verified that the four patches apply with git am -sc3
> using that directory as the starting point.

Yup, this one is good, applied cleanly.

Note that the general rule is to post your v2 as a complete series, not
an individual patch. I myself don't mind this, but some automated tools
could be confused by this situation, such as b4.

So the same, your "resend" series should be named "[PATCH 0/4 RESEND]
foo: bar ..." or similarly, to distinguish the first version where you
have a problem. Now you can see that there's two "v1" on list, which is
probably the reason why b4 and public-inbox got confused.

Anyway, thanks for the follow-up.
