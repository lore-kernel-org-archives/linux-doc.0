Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089713;
	b=r6AnrSwTDK+wTOabBatb1wsHNYhRyq+ByTbFjS5GZ5Dr8L7jL6p28LoCNTDGxD7YjTO3
	 hzzb2ZuP6DPdrvnfnSe6h6ZXsBcae/5OxPvUEuA8GC8vV40HNNbQdAXBtl5jV6Msgqyp1
	 dKOnBdvkmgk/iivddKpPlbK3oFLdErMXbjJ4bvEkodIjzgRR4VSR+FdS+1WY821S3CHUL
	 4OfgeMpLN5BRndRV3DJFY1vSW9l6hhHJSzookMjwZbCiLo7NzZQNhRTsdN89L+CT3Bld2
	 n+lDBb/SlBVrVEhnBjCVqWMHXV1rA5XswYGCrheYsq0BhGMdpzw/kylR7O2NBDQEllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089713;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6Fx3qlGScq5laAXek/HBrf5LALdJ1yQVpuTG0GOBusg=;
	b=jFmdevhFuMOmwJkW56J6QMYs1J5SVWB9zA4aK1msMjR4WxqG7ncdMkspA/vrifp7C75j
	 3iKXF7avhUBXp8RQoMXjhw3++qm6q+3cGO708jWj51Ls4maxHyUwJbWUKvaZgtG98vBWZ
	 1G1A/HXdLGUbhWgHLdC530GPY8fBuHhDm0yNCulqYTeDJCAY38hSCzNL46UJPlmi6oggc
	 dEgsUSHTk87AcrN9CAtHIMmMWVTtahowltqdugFt1v3j7lKhPYxPnMpulp9ked19EH3K4
	 q0i9GO8yf94dRvyonf/rpQFWoewgADU8YkQlxEnrVgw+gpsSBsopx6tBIHW6moSp77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=oFuQ3Bd2;
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DFD606A31D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=oFuQ3Bd2
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fr/mWRqj8ObDR9Fgnq0whCgMNifQyq3lwCX3QohkYEM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797089709; v=1; x=1797694509;
 b=oFuQ3Bd2XOxl2RCTh0RW3UMB7LrQb4GodGKdqym5Fa3aI/PLV25+QWHvEFDZZs0k3yG6vocS
 caZ/Hip7ZLSIvxzeWf3twKOWj08F2PrGHh4izYpijJlj4WZBCFARt5o5ZwTrkizUlPvlaLKwCzB
 CgR6Yr1eMNiUwHfn2VoMaKgxkUZgzhY9A9PCoaqAzhkBEj6KSIxySz74XR/K9Nu71RE2Cb6sn9z
 IzXsApOPYRYYtuI7I99vrRmvlS+2SMHpcglykjJAgQDyYlW3QyOJIoe6eh7E9wFeo8zECcW7LQj
 mD6gPncYt8QvtkQe30miX5KneueaWVkLWEGkg0xkBk/jA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd5ca59f0ebc05f9;
	Sat, 12 Dec 2026 15:35:09 +0000
X-Mizu-Trace-ID: bd5ca59f0ebc05f9
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 23:35:04 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 0/4] docs/zh_CN: Add four process translations
Message-ID: <ax1pqKZuh_v1Bci7@wyuan.org>
References: <20261130103148.3774-1-YikunWei@126.com>
 <20261212073757.4-1-YikunWei@126.com>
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
In-Reply-To: <20261212073757.4-1-YikunWei@126.com>

On Sat, Dec 12, 2026 at 03:37:53PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Changes in v5:
> - Drop the ":翻译:" field, including the translator name and email, from
>   all four documents. Commit logs already credit contributors, and the
>   translation header template no longer asks for that field; see commit
>   644fa4ac41156cd9724363974bd96f8040dbdd67 ("docs/zh_CN: remove
>   Translator field in header template").
> - Keep the v4 fixes: remove unused custom ".. _cn_*:" labels and align
>   document-title overlines with their underlines.
> 
> Changes in v4:
> - Remove the unused custom ".. _cn_*:" anchor labels, as suggested by
>   Alex Shi.
> - Fix the document titles whose overline and underline had mismatched
>   lengths (69/34, 35/22, 33/22), and recheck all headings in the series.

Where's v4? I don't see them on list.

Thanks.
