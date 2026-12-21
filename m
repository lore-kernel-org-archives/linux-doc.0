Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830517;
	b=Nb1HR2QJS+bB9vwhiDc4+0xIdG2z63gnmavX4EThP0VFwvkU/qJi9VfYDLUlFSd2eo3X
	 5CVmS/ASxBCar6jVKNBzXw9w6akWKplvF889qqurDsdlcmaQQViNsDt/WIMoy55xnQuF7
	 U48xiwyV1IR+Qq8lacIlOzC74XiY5z8iMpaPBOGY1WVFvlG/z4y4UYy8VQPU3xENXiEiS
	 mnP1kaDXkxImsG7/aNos8HoppG5bzG0VBG+hKyoPGrHanpmCeX7HZxGbrdWNGeRR48io/
	 NWMqHh90CvOpSqsARrfAK4hNWhmlmXUD4Jsb1RUlh5v1lpdOOU6D64ynTJbjDpmLB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830517;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jq849eEhWe23WoclauMNsFMRomPtJ6tcbgUgqMqTve4=;
	b=pM1E8uWSXMmRTpQSNcyavda8NR8OtuRYqUAnIrXgUR6fNpNM89E1jaoae8npR3gwsyaJ
	 umbedbqSi2DHGoKUreZai02XxmvuMglC5JAKfXWm66zj1zoETZki+B9/Pdt/DfETn/ueg
	 uvINXqVt4KDBI6K1fXX0Jvvu6BYJObBgefP21oVMpIIulzhugQaCFG6Lv8l95FVG4QOgp
	 E+EsShaqySmO26inRiMEOUuCVwRg9rk2K0lt2LkrHGJT/LZ/ijasc4qL3lY+tt6GM84yI
	 XhtAHBrXk+PUomuKVQ20whvdIgyGfsN4E/UaJSYNwoW7R2FSMRLw+xIMS4YFr2AuMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=S1+ZQNps;
	arc=none smtp.remote-ip=91.218.175.47
Received: from mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35805606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35805606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=S1+ZQNps
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JkvpfWgnUJTEBC+vn536ponmr3sZz0/uEEZbi6ryjy4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797830514; v=1; x=1798435314;
 b=S1+ZQNps9LtTiSjmHcNP73pudkgegAKXMNm1WTKRvEb7YoCdpJrdS+/qkoEVkrcEYAN13rDf
 5fgHtqDTtrmWBzPNmXL1gT4j/p4/qi6N1zq+K4ZnlvwzjP2H+lXrefbYjU8orv840r/ejr+CJCR
 VpBQvc60SRlMHQCongSk2Nr8tmIOxDniqXQVl6QhMilBbK/tM/IbW5ztyiYKtVEWcU3cgYShdds
 TFUcjLR1vVI/6klfEizN7OICghROCutDUozCk+CNyeQK+qxNPQTfgT4BAHqn5k5mUvPXjYOWcGr
 9XQ5gsg45QoEXQiOp3a7/fVWbYfD780JbBlTbsFNY6V2Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 008df00b7a644f0c;
	Mon, 21 Dec 2026 05:21:54 +0000
X-Mizu-Trace-ID: 008df00b7a644f0c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:21:46 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 3/4] docs/zh_CN: Add backporting translation
Message-ID: <ayi3agel_tZSMH8_@wyuan.org>
References: <20261130103148.3774-1-YikunWei@126.com>
 <20261212073757.4-1-YikunWei@126.com>
 <20261212073757.4-4-YikunWei@126.com>
 <20261219053314.6-1-YikunWei@126.com>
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
In-Reply-To: <20261219053314.6-1-YikunWei@126.com>

On Sat, Dec 19, 2026 at 01:33:14PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Hi Weijie,
> 
> Thanks for the review. I am glad the wording is acceptable to you now that
> your earlier comments are fixed.

Cheers.

> You are right about the rebase: Alex's docs-next has reworked
> Documentation/translations/zh_CN/process/index.rst, so the series no longer
> applies cleanly. I have rebased the four patches onto 28ea7058275e
> (docs-next) and resolved the index conflict by adding each translated
> document to the rewritten toctree, following the order of the English
> Documentation/process/index.rst:
> 
>   - backporting and botching-up-ioctls under "Tools and technical guides
>     for kernel developers"
>   - contribution-maturity-model under "Policy guides and developer
>     statements"
>   - deprecated under "Other material"
> 
> Each of them is removed from the corresponding Todolist. The translation
> text itself is unchanged from v5.
> 
> I will send v6 with the rebased patches.

;-) Your "will send" actually means "send at the same time", or even
earlier. I can only assume that you have your patches and this reply
all ready at the same time before passing them to "git send-email".

Anyway, no problem.
