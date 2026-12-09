Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825942;
	b=iZ0VT7IWwzc7Q1F8I/IUfG43M5rhUd8y5lSOqoCf5XaRyK8HfBqnrwp3MqwppMRc8ou5
	 jnrjW8gB4i/TXR1TN30nuEDZXhMhkz/feSxWKLkWBxGBgO2+BwkUsWdv8tFrHRu/0ZfxR
	 uxmZP9OxHAHMel6aWA1pQC/0iQo4LHGd5OxBjK0UsA2D1fy3HeV0kw4Ctu600bXGfjDg4
	 dejy/AxSK5A6ZSgd0KqaHNteAkIAob8veUI1uQPu+90ppmwqFQYyaG/pwu+Xo4cFQq6Jv
	 5JijsZKJ04VlAkS9forheB++DMw4KMSF1dmrCfGIv25TWo6wFjBTXVKLkazbHAAKVVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825942;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=QiR9WVwXO/Pr3SpJx/+343LvqMMNKrmnOAJjDFa5QP4=;
	b=M59kBIdUdZ7zj3U8pasld4JuBby6yCn9oUtgTh9Lp2m8SbHtbvJIlUhBzSwU+EKrNENO
	 USuQ27DndZQlqdBBA3VY7js6l4xz4eWj1SvS/2JIR4ESyifkMdIPo+DzTrBcG8PabGPFR
	 itNq1IFtUjG8gSau5dkvLqz1plD5i8T85koZN2UEZqk6n0xNAkbMC9NmE6wAw9v/0SNXh
	 J+tBH+NqKyFS7mJZY4KsEkQuPJoJMqShvahBHLIv0RaAqtj37CHnoMwslUk3O41bAOW+n
	 4qAF7Li73x86tKdAn6I6IWRKTKnB9cDXjj7LweszPCiqiwoqi3aoRK+q+VDEo+hZ67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=qZGmqKJV;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E320606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=qZGmqKJV
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 9F83D40661
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796825934; bh=QiR9WVwXO/Pr3SpJx/+343LvqMMNKrmnOAJjDFa5QP4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=qZGmqKJVw7Yk8As2R1XEVKB96m0IqceJcfK/QBrMLOdjdw1tzKqK3FuqYUXxX3YBf
	 qZPS8PkIvBYDxfQ79iKdvKUdLK5ADyBqMMEwUrUCCxxW73H62yjXlP75+alvWL65bN
	 Lb1zgjtuLAt9uIYsDsPpjwRHgdpLHt/igUy+DrBiEXJ1N7+RIyGhIE+E7zBokt97hT
	 pO9GUeYugdvxwXmLi3K38ZRcbq1toqQP8jOMjYuYjC/65Gb+avpY6BErWDzt8+n6nO
	 plLU+gpQI4D0MNZ9JNOzGM+Boax9Yl60fEulrDO7SCZtf3wE5ReaGCbDVrAFtbKTAA
	 SkimDqkWKMkeg==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 9F83D40661;
	Wed,  9 Dec 2026 14:18:54 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Weijie Yuan <wy@wyuan.org>, Alphan =?utf-8?Q?=C3=96zcan?=
 <alphanozcan@gmail.com>
Cc: linux-doc@vger.kernel.org, skhan@linuxfoundation.org, rdunlap@infradead.org
Subject: Re: Proposal: Turkish translation of kernel documentation
In-Reply-To: <axkXUcmUixeP_CZy@wyuan.org>
References: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
 <axjCZ2BdEo1AnEBz@wyuan.org>
 <CAO3e+BhB1OhWvt1=WMrRnSjVCm7PCT6w80AeNZViFp3V_Y0FQA@mail.gmail.com>
 <axkXUcmUixeP_CZy@wyuan.org>
Date: Wed, 09 Dec 2026 07:18:53 -0700
Message-ID: <87o6auzgdu.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Weijie Yuan <wy@wyuan.org> writes:

> P.S. Why have there been submissions about three new languages all at
>      once these past few days? Have there been any related activities
>      recently, I'm curious.

I think people have discovered they can use their favorite LLM to crank
out translations by the megabyte.  Clearly we're going to have to think
about what the policy should be here, but any new translations must
offer something clearly better than what anybody can get from a machine.

Thanks,

jon
