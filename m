Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215440;
	b=BnhaeFSOXvGCmihRR07y2iRh+qjkHWkeUy/fkLia12bZ3t1Bj6OCdITDkCPnIuepzsRH
	 F+ZdxIV5kQPFyq7CpHh4ZiViXe0qWU3P2jfdEr2Ay1dRjQhDxKcq7OZNXpABPn8LI+bS3
	 JwQFG+Ss2mZ2m59xfk21vaRxsNJN9B3MvQ1zjCuEcKVlepwbhENDdYH+O5oYLxje1Uc3h
	 7m3cJalhcwgNieyFEaYqoJUZtN7dZqCXWF3ZwuZXJ13YK1WaQPp3WTEKuL2KLP/fVTCbD
	 9mP5xyMxBZqw5l/3Y505O6Si05vO64QdWIKfeIY0txEMOf0mj292F4hiZ6e8prwWM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215440;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=w6gf5y2Nd2epk8emsi5w7VPbZphCfvtLWNdZcLrqk90=;
	b=REuq0eYf6WEmzGAtBF6d3qweuWY4Oo+bVK2IhVzIZna4tGW8yZjgGoew7lgZ6OH/r4aH
	 AzDNFogzMpeFh8nf7UzwXO7EdYa+lRjWNq+jiuyqkmNdHMCyJDl47aBMTyhZiiSNDVJ1a
	 b9WaC3qMVNnXlwV1VssttfaTvnaM/GuAU6JjDZJKNa0AztUPp4R8vTdx6w+9oVFqitdbM
	 KGfxPf1XXrSLBgrSDRnD+aaY1fniBG1COKyIWWyNaXRCxnjLZ8YNaiOqe3Z5tNBopdtiP
	 402Vw8OBLhmPmeCRDZw98yqSASSLPzGNqNG2wgGV624k9KHbxuBuV9yuNSGiHPy20hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=q5SfiEGC;
	arc=none smtp.remote-ip=95.215.58.167
Received: from out-167.mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846A4606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=q5SfiEGC
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AIiSdG/CcrADt9XZWHoM/h9tw7NB545t4CPSFEE2sLs=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798215437; v=1; x=1798820237;
 b=q5SfiEGCh9JUU7De64TVLA2/E4mskvq4vXakYYq48ALcv0lc3uDTRS/HBS4Pr4SHMEd5mVVg
 nSCAuNrH4tXyDamkAyiVOUNbtU2EcKbp23qYwB+mRLcikRacTsaeI0WR2+QnXZXbG7T2pj7Kt1k
 3DffhV86qU++T1DO60IWxdEsePVzW9OpD5ajvmaTe6eclJga07gGeJKyvip34FDaYDWh5PTbfSS
 IBqMcOrAe8g0NlZTTcKRjyZF2Qc7rogtbtHaeVQu0+42i/KoppouYbWtK6AJkmtB78ctglgeHAh
 fb24mFjVcba2Obea7QI1TqVfDPLYegNYfrogVIHrZNyAg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce8ee64440264309;
	Fri, 25 Dec 2026 16:17:17 +0000
X-Mizu-Trace-ID: ce8ee64440264309
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 00:17:08 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 1/4] docs/zh_CN: Add contribution maturity model
 translation
Message-ID: <ay6XBCI7ZDIK3da2@wyuan.org>
References: <20261219053319.6-2-YikunWei@126.com>
 <ayiy3b3K30XZov9B@wyuan.org>
 <20261225113443.19-1-YikunWei@126.com>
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
In-Reply-To: <20261225113443.19-1-YikunWei@126.com>

On Fri, Dec 25, 2026 at 07:34:43PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Hi Weijie,
> 
> Good catch: "conclusions" should be "结论", not "共识". Fixed in v7.
> 
> I did not carry the v6 Reviewed-by onto the changed 1/4 patch; please
> re-confirm when you have a look at v7.

Ah, that's totally okay for me. No big difference there, but thanks for
being cautious. I'll comment there.

