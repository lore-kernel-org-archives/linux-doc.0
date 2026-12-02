Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199826;
	b=DnfNXiMp2qrtfBnt5hHKCODG5VRnKJeG3zQr/ZR8s29Xb7/OhQ5vJ8YQd9JCmnD4JBe2
	 sX9RpCRj5N/Lj2TQg8vYk0+4IJ9wkzNa6/rjHHCCAQpwzMBJmBfMuVxcu0XkimMsigZir
	 PEI8ORsvsDPKaUFJlWkes6wXL5GB8n2wjnsgXciSsRriZQC+nkmJTrMVo8f0tgddVxtle
	 7oVOG5aWb6nZkWiR9WCrNSld1DvmrUTjIT+Cf3bzXDmAjecUeAH0cxsO0RZhWsXH0BgkY
	 stCveeJXWeiaXAMCFm6JTR60i2AP5vDSXIkBKzKFfLwo3luJhJHueA1Xgj3LhcQYyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199826;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=53JMdJ5FvLza4XJfhI3uablHuRL+V5lIcHBDp7mjugk=;
	b=ivRP9VN9UMOSqeCz/DQHKZ2vxaROlDFckBnqmKkOGICvnz8teZ8ksKyfa7GtiIQblMt5
	 8AGgWRF3XBN6xSphuprrHGxnvO7a/guDtY5DZgMbb26ZIZna9tsHS5dEzQUWCqHFmF4wl
	 UKwusdczENoJYtcTyDrBVs4J2AQm1OUAAuDDVB0yXM+IzoxJNvEMC9Qs7xaGklovC/hM6
	 CRJdNlXDKW19bG7LCfIN4NW1h5bnxpKA8UINKn6npjQNaSJLbShTh8kAGrwA09KajOQCG
	 PyG7GGE8g/s5OEYxUtU4lCEKw/CAXSp+AR/TIbbxx280sasCL0MOSOB385iTDkHB4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=SaCzueYS;
	arc=none smtp.remote-ip=95.215.58.104
Received: from mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AF8606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 08:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=SaCzueYS
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HoL1kEtPe5+0tJANNtekh1PW14G8cBMDtLI6r2DAO1A=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199822; v=1; x=1796804622;
 b=SaCzueYSwjZQr8Ehq7z4Hp6LgIEsXgJSm9MroC/nRcm/6qVz5dPgl6vnCbf+urrqeRmTI7dj
 yJ24ZYJA8t2iNa9ucSVJgmbAOnYj45z/dWXTuhGWYyzLM7SPJHO/bU3urYn5/RQ4MDxHyBVcRij
 SU6sCL8ktrjf2XjFh1loDctAaoIR5/BNiDs0ufjMbxUzkg7R4CZGx5vY8xG2QibRAvjbnJ7GSsO
 RDC3u1lAPefbPgBDuxXwcm5gxnhzqh8LdhyE7nFhSINXA8Aby4AsJW2qDCkrTFM3VFLdyIM+i3I
 3TonLy5VWUY+LHdoNZyb4aQ3t0DnK3IoN1RnULkHeLnzw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 714056a8a2a716e6;
	Wed, 02 Dec 2026 08:23:42 +0000
X-Mizu-Trace-ID: 714056a8a2a716e6
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:23:38 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/25] docs/zh_TW: process: sync 6.Followthrough.rst
 with the English original
Message-ID: <aw_VioYYzEujrYMf@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-6-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-6-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:56PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker and was still the
> converted zh_CN text.  A section-by-section comparison against the
> current English text shows it never picked up the coding-style and
> code-sharing advice, and mistranslated a number of sentences.  Bring it
> in line with the full current original:
> 
> - add the missing item on being prepared for coding style requests and
>   for factoring code out into shared parts of the kernel
> - retranslate sentences whose meaning had drifted (posting a perfect
>   series "with the addition of" your engineering skills, a patch "of
>   any significance", Linux still being around a decade from now,
>   promoting employers' agendas at the expense of your own, Andrew
>   Morton's suggestion of a code comment instead of a code change,
>   patches going nowhere, subsystem trees feeding linux-next, everything
>   applying cleanly, "where there are testers, there will be bug
>   reports", nobody else fixing the regression for you, the limited
>   resistance to patches opposed by the maintainer, and the community
>   remembering your reaction)
> - replace mainland terms with Taiwanese usage (內核, 代碼, 內存, 默認,
>   信息, 響應, 硬件, 登錄, 郵件客戶端, ...) and the 爲/着/裏/喫
>   conversion artifacts
> - write MAINTAINERS file by name instead of translating it
> - wrap the :Original: line to keep it within 80 columns, as in
>   stable-api-nonsense.rst
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

LGTM.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/6.Followthrough.rst         | 247 +++++++++---------
>  1 file changed, 128 insertions(+), 119 deletions(-)
