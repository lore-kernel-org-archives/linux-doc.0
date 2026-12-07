Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634649;
	b=wiLd8rAuFBDkxkDHbDes7CLTqBZLCSmpn5i3IPyMaUJ2qYgKtxnDZBDX2r4QMTuoJXGT
	 JMxw2wkJSi24VARz4bF9CyUrEO7rPV4vUS+QpljtmpskpF9vh/lj0gRfyVxVvZBb0bhbx
	 amv9CFYdRDdwN+XIAZdUQzXICYBfYbVQsujyXkFrO7O9gm59TOalbct+HXc6zw2yM72bZ
	 qpHGM9DgO5ow/Nset4IoPErcU13uG0438KHPbadGUZmBEAOVOt9Pw6GfAJu/0I8BPa1AW
	 Fw1cfIcNrOS9kjraK6ctN5QBLuIZlL3zkNRIhaeajxDmwlnItMJKJ0hwpS25N/V/0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ED1SElDfM5FYfOjZ1Y4Vw7OssMl5G7rhL2Iv4L2qy8g=;
	b=kSXX39LymsHQ6iydg2BbQOToGwG3acBaurFY+URXgwcm7qA70VfclXTL12Pjez9yaNe/
	 CPDLavEhgey1EkFGZu00Q9Dd1TL9M9mA4RRjNyLTARwaVfHYUqnJolWb20CoG2RkMeM+Q
	 mDEsZB/jwWhGZVRNtB33PC07ovtyY5SVBDLgYtstLaCVjgVzdL7+dPaaEuxMqSh59IjG5
	 iEo1+w9dCcvNst9AKo+8hvPZAwGoYtikm+9s1NzaCbISVrtvVr/C723YrPQo8g9FR2Skb
	 3XErVNZk/GyH4SzpsB4cMqWKZRp0RyeVNta4vAYT/aURn6dXppnzRQYoSlxq7sK7Njw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sBXvxMqk;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6389606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 09:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sBXvxMqk
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RI3C8qKFk8wePGy365rndn3101iuWAp/aATH6Av6Wco=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634646; v=1; x=1797239446;
 b=sBXvxMqkBo61NQoPQnWM9XzOr3//lr687PEC47M7V7+Amk1SHSH/68ml6Is1+lhJs4CQP6UF
 9mIn+xkMWsieyEo+PONlmCW12uSeJ2+LXZEmYM1rz40+tbDFoLfX6q9z/DWqXpAceVypICoCL6K
 r3YomGk8TCHjEFgYDA3H4CMNZVqZ/Ivu8OWz9SLhIWjvANRT2IO2X+rZ+BaS3PyW9a0jRJqZvbO
 CQFPHhNfWX4n2FbXnBxf3E/LIup4BQ0UBx91x63kuA/iA5a3etmgH1+7aeSdntQYIPODcXGqrJ5
 LmYTPDxN1QeLgIkRaVV20PGJ4/1j8ePDLf7avVTYz50IQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 107f98953c918938;
	Mon, 07 Dec 2026 09:10:46 +0000
X-Mizu-Trace-ID: 107f98953c918938
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:10:42 +0800
From: Weijie Yuan <wy@wyuan.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
Message-ID: <axZ4EqW2qbNCbv7V@wyuan.org>
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
 <axZ2thm8cUF6cuVA@wyuan.org>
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
In-Reply-To: <axZ2thm8cUF6cuVA@wyuan.org>

On Mon, Dec 07, 2026 at 05:05:05PM +0800, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 04:51:06PM +0800, zhaozhengzhuo wrote:
> > The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> > missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> > while the same paragraph already uses the correct spelling below.
> > 
> > Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> 
> Thanks.
> 
> Would you mind changing your signoff to
> 
> Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com> or Zhengzhuo Zhao
> in your v2?
> 
> Even though we Chinese could tell it's a real name, we'd better
> avoid causing any misunderstandings.
> 
> (and also update your From: email header together)

Oh, looks like you have been using this for a while, so I guess it's
fine as a known identity.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.
