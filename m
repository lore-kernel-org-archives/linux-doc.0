Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049845;
	b=Kc6asQrPwrnL3cQsxYdsX5FkSOxqQ58zudnRq7meJBFoxT6cdHOUE3RrkQr0iHlEe4L+
	 mFotxr2na/se2HRky48hPl/bQ+2HWtFmKdpq4lhABT4mET88UhxfqJAbzx1MwdyFa6rPU
	 wzGCbkjY5JGFN34PuaNhO0DLIK+whkzV0d1dlojJXVpNr6tyrlW5T/kyqYw6hZQt2ujW4
	 QcqSEvssv33imv2Hj9Wzt8AOJ+8OgQaL4IFaEjdQQB/78hFgTxWylIV53qkY8MNGKC5b+
	 +5daom+1k2HMGmYZVKLXi+7bL+pofglawONpmxXoKo30jiZodnNOBebYbmOQJpXeNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049845;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=62xBaG44Bzsz6UcKk3k9s6OrVtRdKzvCwtWB5ixYgHA=;
	b=vZMVpTIMzCyw9fSy6sFUGkkAtZgGXNvu6FuwmrkeVq6vNkBgMQyWnk7KVwwcQysVEjDz
	 lAZomu/CqNaibFu8Xs07RF0LMqSPR3WOuvN3KB/pjR9DUhJHNq91CJBUPD8MaZhpBSYXy
	 LJyHerP6ddMQdBFGayS8njc6S8s3A1qygVLYJJzWZ6UjszUj+q4e4wqAg5N4NRQmhmeW9
	 VzNvJytAhgPr3/PJbO5EWHBluzbZauLcJbfk4AnpkRdtQdZpB4Plzv+Nyz32oGLQWG0MO
	 KdgIhYlQim3/1JRBxuCPAyT+GwbKUJzxC9xg8bxXN+f3pj4GpmVGzXcoQo9t2aYTO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Wj8uY8r7;
	arc=none smtp.remote-ip=95.215.58.227
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F6C606A32A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F6C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Wj8uY8r7
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SbgTtWbytG8t9/U/qd13FCCNDKECpjaZ0Ls8oRLVekA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049843; v=1; x=1796654643;
 b=Wj8uY8r7D/9QYTQEIZSUqICRKtONV+xHgx/Q7duiZKtoBOKJFC24Re0MJ9EWHrCn5sNRYVA0
 w/WFRoxs4ImJrTD8mQKNkU6FfPNuE1Do7aboOh+qKlpChs6Meg+x7OcJnfcRpwGGQ1tAwiQWqmF
 cuev5/AmV+LOv1P5DWgQZSONflIiambIVPUtyCKD5TppIQKURmoyMULCLKuQBCpemuB3YAZhJk1
 k8rydXmMf2RvkkUEstFV5WT1TM8Lny29horLYYuG303nmsx4PP4AyQWaDCdx2zoxxyIPd8x4Yac
 9u3xcE8ahuouTdS8k1b7Ns3oDxaao2A5Ru9aEds4IgBgQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a486a01b3af250d1;
	Mon, 30 Nov 2026 14:44:03 +0000
X-Mizu-Trace-ID: a486a01b3af250d1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 22:44:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] docs/zh_CN: cleanup headers
Message-ID: <aw2LsPqSjlCzy_yk@wyuan.org>
References: <20261130092246.922704000@wyuan.org>
 <a0dde413-48a1-4c4b-a2a7-c87c55672d8b@hust.edu.cn>
 <aw2IyyEt1Lg42feA@wyuan.org>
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
In-Reply-To: <aw2IyyEt1Lg42feA@wyuan.org>

On Mon, Nov 30, 2026 at 10:31:45PM +0800, Weijie Yuan wrote:
> On Mon, Nov 30, 2026 at 10:25:37PM +0800, Dongliang Mu wrote:
> > 
> > On 11/30/26 6:01 PM, Weijie Yuan wrote:
> > > As discussed in [*], the Translator field (and related ones) is
> > > repetitive, redundant and difficult to maintain.
> > > 
> > > Let's remove them to make our source clean.
> > > 
> > > [*] https://lore.kernel.org/linux-doc/87o6cvrs27.fsf@trenco.lwn.net/
> > > 
> > >   [1/2] docs/zh_CN: remove translator-related headers
> > >   [2/2] docs/zh_CN: remove Translator field in header template
> > 
> > @Alex, this patchset is ready to merge.
> > 
> > Dongliang Mu
> 
> Thanks!
> 
> As mentioned below, please consider giving priority to applying this
> patchset just on top of fb8372eaeae0b first. Otherwise, I'm afraid
                          ^
Ouch, it should be b8372eaeae0b (docs/zh_CN: add clang-format guide
translation, 2026-11-08)

Sorry for the noise.

> conflicts are expected to occur again ;-).
> 
> > > Changes in v4:
> > > - Rebase onto commit b8372eaeae0b ("docs/zh_CN: add clang-format guide
> > >    translation").
> > >    [ It is possible that not applying these changes on this specific
> > >    commit is likely to result in failure or conflicts. ]
> > > - Still remove "Copyright Chucheng Luo 2020" thanks to the ack from him.
> > > - Remove newly added ones in recent commits.
> 
> [...]
