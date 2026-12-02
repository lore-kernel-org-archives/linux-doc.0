Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202026;
	b=g0J0/2tTTTv+8tZq8A3E52F2kwVJxaWpjApN1Fhu3XTUNb/+cjpsjRuH9xbkURHt21zD
	 PJfdA3cVvRsTtlUsUyvV18G9O6JrPzkTrlIKFakRCHI8t3Ws7/Yj25OwsSrCjkrFxhqdI
	 9cB283pXFOT9usXDf+42qadZVSIwQgyutizlYSuKLVqBYSHYfLZDMR8APXNlmcXGKJYI5
	 Q//PXmJjGhxynhn9PFz8lKs87nxc+sZCPJA72cxGHC1gYQX4RVe8II2jUkK7fFSoowJhC
	 4O8Hyiy9Wfdu6ggftN6+azO3TLyVxaxD+X+Hr+d34C7yULSEG9R8BpCtb4ZFBO/aHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202026;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3zIbGwaOaK23CG5QIpwCQWIrAdJ9X9uU3uBU1YemaOs=;
	b=TG0xY6i6LGvftzxpIOp2XTAYR2VX5Q9pP8C/QaWuCubspR6EgUeIIahTjCNnitU1+m/B
	 74zRyu2UNBU5StaK/EI0e8N63odMqeTSIbXTx9N5fZ2Z/CgBRgHMWdl1wDSOwVGCSwxDF
	 7nW7vCqRSHKWTDLNHc9kpuGn1aR46KUnBnxprkigdXCKudPkt7O29wdimlOIVmVAQtMog
	 Wmyr75GJ3g4eHMvq9cIr1KGerLKYK/x3wRrtDcX2Ji+iiWgSLHRQkb9YgkyIi+rh7a0SK
	 Wfuw2o5MThyfTmfJlTL2VbC2XlpJao9RbDvODG1Xw3mSbsu2c8PLOhQOCg9KoNlwRkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="j/JIVS+Z";
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146BE606A323
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146BE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=j/JIVS+Z
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=luBnfgNC4tEU6B1n3SmMw6piBybNM0BH9CmsvPN6GbE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796202023; v=1; x=1796806823;
 b=j/JIVS+Zxk2XU8XGilY699YXt0tcjoLEjkihRBL2p1uUZAFzWiP1tZEvvCP5Mv/0G7+ZaP9s
 QmzG58KPEPszTwMqoRrlyJ2r/CU119H9b/RkdaLNtFr4EclO7gGuuB06NJaotRoNEey930s1mBd
 xsaTH6OCR597wGtE31/fJfap0nPKAh+hBuYRrwJee6j3BlCqegKabPG6QSoRcLfSQEuIWJjc6Wh
 p28CbTgywDAqQGKeK9dqy182zK9EtuDUkewDHcxqZ419H3XlD5IW5EqiGk13MOV+kx5rtV59S9b
 eXhBbUpirtMX9dzFZzGmNYRS0aR/4qvDBvCwbXPbLnDLw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d4ad2ec5f05f9f5;
	Wed, 02 Dec 2026 09:00:22 +0000
X-Mizu-Trace-ID: 2d4ad2ec5f05f9f5
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:00:19 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 14/25] docs/zh_TW: process: sync
 kernel-enforcement-statement.rst with the English original
Message-ID: <aw_eIyTe4RqiRSbE@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-15-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-15-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:05PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  A comparison
> against the current English text shows the content is complete: the
> signer list matches all 109 names, including the later additions such as
> Arnaldo Carvalho de Melo, Kees Cook and Luis R. Rodriguez.  But the file
> still begins its label line with the byte order mark that
> commit 9e255e2b9afe ("Documentation: drop optional BOMs") removed from
> the original, and the prose was converted from zh_CN:
> 
> - drop the byte order mark, as in the original
> - retranslate sentences whose meaning had drifted: the additional
>   permissions apply "with respect to any non-defensive assertion of
>   rights under the license" (rendered as "as any non-defensive
>   assertion"), and the uncertainty to eliminate is "about our
>   expectations regarding compliance or enforcement" (rendered as our
>   own uncertainty about regulatory compliance)
> - rewrite the two quoted GPL-3.0 provisions so that the conditions
>   read in order, without the duplicated "reinstated permanently" in
>   (b), and use 版權持有人 for "copyright holder" throughout
> - localize terminology (內核→核心, 社區→社群, 用戶→使用者, 項目→專案,
>   分發→散布, 爲→為), and translate "Except where noted below" as
>   such instead of "except as mentioned below"
> - wrap the :Original: line to stay within 80 columns and drop the
>   blank line at the end of the file
> 
> update to commit 9e255e2b9afe ("Documentation: drop optional BOMs")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

The same.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../process/kernel-enforcement-statement.rst  | 59 ++++++++++---------
>  1 file changed, 31 insertions(+), 28 deletions(-)
