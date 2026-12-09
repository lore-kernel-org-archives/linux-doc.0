Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784752;
	b=RxHH0i4nU8tRT/zYIPsH+2CEhBqBm1cjLPj5t8whCzwMVeQs4iZFyCtxGLJyEmZQZNOp
	 jYsD1vQ9XyjvUYeDQPai/G76Zr2M3jN9ihGFRMTRbKf8KimWEN5P71m6mjwp/p6Z+S0A1
	 E/S2bjCrnkPMLIMFJfkYxFzUdRRYRQ6aCnZ9OD4kq5OB+MH8FAsGIut26RVBf2OuaBNFZ
	 I7ZGNCaExus+/Ss/p4NmQ9pbpw3fjyTxjCDefhM7XqAVYxp3w+mmvT9JQZbmlLqbX4cBW
	 snoLN0cJrhxO0VhG95T7eN0yaxdUjHuMKxWp2Ym9CeTNF5mXFWQYHpuH5VWsuDB+V6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784752;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kUINwYduH7zLzeOrsnymXth5W4ctIFwpiO6skanrL+E=;
	b=FmtvHrzAaqcyNt5W5QbX4nmOo3UJNBSuSQVpX9NAyq0hC8ls1+gfVnmVSlaf+LV8TPTN
	 2vpWzqzf0ETX2/coZh82vq2yiQikJMDSed6KOAYgpOMT8xSVhXN60RpR+s/ope2kYCLjX
	 Y9dN1ACPpWikc+xQZe+GDRhfo8TqxWeTx6UA83QsH8gxQdnKdIufSbEoMYHDo96N2kbjD
	 /0lSw2kvQKNvz6SUMOHY9PbWNJrHNjpEiwlkjlZzOFxaJ3bkAS8Dj4yGVuBiMDejg2BkO
	 G22equKRYPYrxp9vbRzcJ6y4pDsafnV6iFHNjng9HPSSX23Mlq9kJb7m+H/585mhjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="QhTwZw/+";
	arc=none smtp.remote-ip=91.218.175.200
Received: from mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B754B606A320
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 02:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B754B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=QhTwZw/+
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1v8+WzKiPWVHJlAoBnL+hqyhULYyDZVpvv7zXOAVWX8=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796784749; v=1; x=1797389549;
 b=QhTwZw/+t82P5hw8OUCGiYHOnCRCkvZOa2rYw0kTc7F5jaPTaba4Es2IIAt5n8wGrQ54G4+G
 Z9JxINH55jNPLtuRGa7YOVQFepwBbpPtGGwRcPX2fzzugEGLfBop5reUACNVNu4aexDv2gwKwOP
 pAG9INzvQLP5KPAH3rUgrJDnYjb1mVF+J74Klt5fuu4dO1tnZqnA4eFYX4ixvpydZMwpzYCxBdw
 MWXzLGiNmVtu+aUrfCZM24FWwxAGx9mCAQvDdZkJr72xwxyALCK8GZggBq0G3dZl0RlydSOf7vd
 df8oi8aDwhP5xP9wE4os06bNUt+rfgXcpwcSaldXbn6iw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9f9332e0d2329022;
	Wed, 09 Dec 2026 02:52:29 +0000
X-Mizu-Trace-ID: 9f9332e0d2329022
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:52:23 +0800
From: Weijie Yuan <wy@wyuan.org>
To: alphanozcan@gmail.com
Cc: linux-doc@vger.kernel.org
Subject: Re: Proposal: Turkish translation of kernel documentation
Message-ID: <axjCZ2BdEo1AnEBz@wyuan.org>
References: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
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
In-Reply-To: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>

On Tue, Dec 08, 2026 at 12:22:26PM -0800, alphanozcan@gmail.com wrote:
> Hello,
> 
> I would like to explore starting a Turkish (tr_TR) translation of the
> Linux kernel documentation.
> 
> The current translation index does not list Turkish. My proposed
> starting point is a small series covering the translation index and a
> few introductory documents, rather than translating an entire
> subsystem at once.
> 
> I would keep the English source authoritative, preserve
> reStructuredText markup and technical identifiers, and review the
> Turkish text against the original. I intend to use AI-assisted
> drafting where helpful, with human review before submitting any patch.
> 
> Before starting, is there an existing Turkish translation effort I
> should coordinate with? Would a small initial series be welcome, and
> are there any preferred documents or maintenance expectations I should
> consider?

Hi,

Seems that you didn't cc maintainers and reviewers of linux-doc, so..

Maybe you could refer to the similar thread below for more info.

https://lore.kernel.org/linux-doc/P8MJBJV--F-9@tutamail.com/T/#t

Thanks.
