Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049107;
	b=KHtOYdZnjDzblJdplEtQ+6kV+cNfXbNDu1CgvXUvJC73aPya6AlQK/eTUy2EI1no0JjJ
	 HXS9zXCg7DiDVfklDPvcfrdncSh4V37VLRfoAYqmQx7oNZTbkmTUFuwzkkwEqe6KjCAQn
	 E+wb5Sr5n51aJTsPX3c2GEliqi6Uteb2IhmAGHZWo6TOjSmf3VZFcW8zIgopRtees90i5
	 GygeSSu5YjgBwoFBq/pSk27xwU2fg2ty5PE7tIystLsVjVmpjnKQheGwq/NQgn6rYq+VO
	 l+OY9mIGXOI3Ry/yfzEbaQh8PyOLuLCYX4pIurQzipU4xPV3VqG8/8RZBzNpuPOBZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049107;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/Ke5iouzHA4mpr7qRS16P9I55PBbr+MuoBi6jIAb0ow=;
	b=yDoS8YW6KVh1emgL0b2SiaDZe4ZcVfmiSenfCXaaI80Jt1KZr9sVC5kZltBLGFZ7/8q9
	 dN2RKzCctJUikctzYGcab3yULb+ZzFflCqv5n9coWoGmRnMXD3BaV4Rs690MM3h7xLrnH
	 +GrH9LWofaFPWLqv+EeOzsEOrJZkS3q2SnFfjWRjpezMJaJgqngonydmWNNKr2kc/GKhS
	 MHUAMFbjCAb2r8aYwk2DeBRrtqTfyqQSHwf5yvMPVz1+IdWQos6S+QzpSxLzXcrBNMGUy
	 JPbxLRLWlQM+YLOXQTKF4BWz1MZo3KTZoHKKr8fnnWROm1c1I9a+nSuiIoqGeFnfhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=WYy87Omm;
	arc=none smtp.remote-ip=95.215.58.12
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8712606A31C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8712606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=WYy87Omm
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4OhCPXtJoQ4UZs3dQxgp2rGx6FQ7BwdoarrqG+bFX8U=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049105; v=1; x=1796653905;
 b=WYy87OmmrfV1kI8WyCc1x+wVFTH7Fj31RWNNjB8iQGJJIaUhO/1ukoB28Fw0I7+LQxRJ8ZER
 nKOM8UtcqTRsUERLrHF6V+egMGwPn0N8Pe2cH52iChVMSokMT8mxnUwZBO7YCY5qjvgszH8/pj3
 VU+BFwL4b6njpFbiREeTW/yMu3RnheJzdM8Tb2LzRpB+ZY/p365tIJZiEMiyeB8/wV2cfZxtdfv
 VVkRIwDvYIy8cHhgPOVwITI0JHgB7oLBRktr1+Fkb95mgSuPGI+4rJCTA7vW6TDGnOyRwzt6OQx
 kUneR8HdITreF4lTk9bJ3ahVnilz1CFkFTok1ja8M3iOw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46394940f25fe597;
	Mon, 30 Nov 2026 14:31:44 +0000
X-Mizu-Trace-ID: 46394940f25fe597
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 22:31:39 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] docs/zh_CN: cleanup headers
Message-ID: <aw2IyyEt1Lg42feA@wyuan.org>
References: <20261130092246.922704000@wyuan.org>
 <a0dde413-48a1-4c4b-a2a7-c87c55672d8b@hust.edu.cn>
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
In-Reply-To: <a0dde413-48a1-4c4b-a2a7-c87c55672d8b@hust.edu.cn>

On Mon, Nov 30, 2026 at 10:25:37PM +0800, Dongliang Mu wrote:
> 
> On 11/30/26 6:01 PM, Weijie Yuan wrote:
> > As discussed in [*], the Translator field (and related ones) is
> > repetitive, redundant and difficult to maintain.
> > 
> > Let's remove them to make our source clean.
> > 
> > [*] https://lore.kernel.org/linux-doc/87o6cvrs27.fsf@trenco.lwn.net/
> > 
> >   [1/2] docs/zh_CN: remove translator-related headers
> >   [2/2] docs/zh_CN: remove Translator field in header template
> 
> @Alex, this patchset is ready to merge.
> 
> Dongliang Mu

Thanks!

As mentioned below, please consider giving priority to applying this
patchset just on top of fb8372eaeae0b first. Otherwise, I'm afraid
conflicts are expected to occur again ;-).

> > Changes in v4:
> > - Rebase onto commit b8372eaeae0b ("docs/zh_CN: add clang-format guide
> >    translation").
> >    [ It is possible that not applying these changes on this specific
> >    commit is likely to result in failure or conflicts. ]
> > - Still remove "Copyright Chucheng Luo 2020" thanks to the ack from him.
> > - Remove newly added ones in recent commits.

[...]
