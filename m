Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146184;
	b=V/EpIDDpoHKRPA1BQolsIGmXOr3TKYBxY53sDa4/CzXCZ+04GRbkx/J1pm6ibVzfZ1+k
	 D/NcdkqHH5TwO117M+U9ePiOhJMAqTWQ7CB7rgAdQc6W3T5ccj8ON5hlHsLphBMh85SEF
	 AQvWPh4aLFaWZ8UTUkdNJqYEtTQaiKbyZnSGNkHS9PxdHak42VgawRVSwHG5QjtuWDK8h
	 SXuk9b788vfyAr6A/9Xiq+xolsZYm1AIIzvGExhzlYaYpL6ECiNuF7DBMFBBSZzpfydZC
	 chTse+lfjbmBdHwKHJyTHIwlfNlwS70ITMeYSl9guTErtcGtAPhOfQAm6aCsc0UWPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
	b=sVqLNW4s44RgsjyKcCMQ77D9B1xiNEl3M60bxezIvDybZ3tgKD8+iYwjsdOutNCs1SC+
	 t3wJkRNEGVlmjVrv4B7eiTcMQNI7L3pBtMZDd7iHZrzYe3kuOPPeLMa3jPW/LpyoXi83r
	 BGOUuKFI4WflfL46dD2CB0WkL4Bzx7lG6D9qH8yFKJJhoQFaxDJpUZQ40sUAcFSHE3mg3
	 Qet8OFuCnBAq6RDLE0XnN9m7Le9JPGJIqFoHdBHvTJLRIabK5l2gVYipA36ZM09ADC97y
	 WX73gKhFI7ImM73kGqktpau4jR84hGYMZWQfFW4gzdRlusRUisTP5GL9sjUm5olyQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OE9H1Lg7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B462F606A32D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 07:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B462F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OE9H1Lg7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso11849625e9.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797146181; x=1797750981; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=OE9H1Lg7y+KrwfHEdI3IJYmTHmP1j0mG+OcNtPgBM7BIXLulDYO1qRDOTvqYn0UrZz
         vUNDt2Zxmh61hKvm33p5C7p4CIE74cnRL0lGcTx6IhN/pNiVq9ieRvYfHmRgG3ox9k0c
         UczP4m5p0ubtzr42IVOfslS3x6/Ks4F1lgN4U6AoMrS2l8i76TFiZWYhIUM8oeFBe/zS
         303bsdWadMi48Fn+dmBc3KJameG2ZwZz8BegtIQPA0VgGXsyWLq10MwhKg84xBkG1QWf
         +OzdNQvNS3OXpjdNOuVkbaZQIBbXl7lZ3uX9k/jX5Nhw12WEs8EGhP/rtkGROduAMI4j
         xe3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146181; x=1797750981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6SZpBmKfvxjsfGjETTeApTo970Naw7POuoBA+g4lrY=;
        b=RsH+gOrB9s8w/NRkO+KWaAIikyKXmzliYz8W3T+EX0fJJAVeZEcGc6Dd8N/pYBwE/2
         P4wLn/FR3R+vzlgb2dOep86aHIxYjn6U9UrgccDti2Fd3nJ84cL2tMuGOGQZWK+wOR98
         inWiugOHZntZeAA3+Toar7hrC2Zuq6pKMLslWS51ntZjAg69rZcaBkKvqRWXpnpUwJAi
         /OqK9L2Ie4kzliv3ZKbC3jLFosXlzCM42dV3fHRzKyi3yQVm+TLhBoHOoEMjGDbDJy5o
         a84xGQ9bjiUf2kIMpbjhxSNyWnJOu8z2YdeadKxGtYkCXXlMHgw1Ok0+Zd3tqh19uHmO
         YEQw==
X-Forwarded-Encrypted: i=1; AL+hErESga+YRJRFg+y8zZFSrwlBvgNEkkPhUl5KCFDeGzJIc8XA5vTKboM3VSqsoX7Uq4f7svXP5qc0JJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CC8ZV1/HXGZ4CCZv9gLHmT35W+usU60s1INrfSnFCN05Voblc
	kjAVJjltAERuzd2AEBXUVwJZvh3A7BpjNTMqGTkZH3snFzGIlBgpD689dObilMPPCe0=
X-Gm-Gg: AZFdTZdJh2FZXn2W9jZz1o5SKbasxkNyfpIkcdO5crzbDY7FSwgSWh/YtMcjAle7hfq
	qsPcRmFz5Myi+/ywfWVtwLNZAj/a3BkqEwcIzOo5jFboqDFhfgxpYRh5ynm/EVFuq0kP8SDCL+I
	vOFv6h9Syqu9lhhq5sllowC8ICxVxdGeVVj2ydddi6QteR/xzRvidfH3U3AfQ21ox40DQkTBVYA
	RkTiIWHAgYF4PmYwfaNh0qt98/+T9eenGpuK0pFpiiIyyRk34y+CqqUWIKRWIg20LHvCeAyw8a7
	2U2a+1yDjijFjICeuhS63VnwCpOBxoBE8TsZF5qcKN0inIEAQI1K2xmAo1R/VGh7l9xe66iUdkE
	NIfG7sUmraaZF20qGLYdefutaBCrCpfOD/s/YTVGyRwz43vfYg/njDpeMVcblZvC4oCfL8uAoG3
	lCpYlnv0bfJTjMNf/0/o7e3sFGvbTIJDc3AC1uFHwGo7HVjZ2Ay+X7m8siyrJ6R2PZGhadyqnoh
	56XUf1Wk3v5tYNBtPhHOot+ZGSh1ut5GOBa3IAp2aBXXRFKBzxpmcEaU3koF2XvvdprxrEzsZ76
	hIt8UFn6yul1yLfnvY3m6MKs1vAfG0cN2y+9KOVs
X-Received: by 2002:a05:600c:3d08:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc31c48bdcmr78541705e9.17.1797146180508;
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm82243295e9.9.2026.12.12.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 13 Dec 2026 08:16:15 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "drdeeglaze@gmail.com" <drdeeglaze@gmail.com>, 
	"James.Bottomley@hansenpartnership.com" <James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric" <cedric.xing@intel.com>, 
	"alistair.francis@wdc.com" <alistair.francis@wdc.com>, "linux-api@vger.kernel.org" <linux-api@vger.kernel.org>, 
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>, 
	"ankita@nvidia.com" <ankita@nvidia.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"Jiang, Dave" <dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>, 
	"jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>, "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, 
	"lukas@wunner.de" <lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org" <ksinyuk@kernel.org>, 
	"sameo@meta.com" <sameo@meta.com>, 
	"sathyanarayanan.kuppuswamy@linux.intel.com" <sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com" <qinkun@google.com>, 
	"pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ax5DREt0LSqhMPp6@FV6GYCPJ69>
References: <20261023220030.GM3977851@ziepe.ca>
 <7843a833723e3aad40f8fc4de3a83f5a5059280f.camel@intel.com>
 <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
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
In-Reply-To: <avNfZ0lLl-OrkCHs@intel.com>

Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> > > > So we have this SGX based quote format that is fixed because it already
>> > > > exists
>> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> > > > format.
>> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> > > > in
>> > > > each blob we could check that could deterministically distinguish between
>> > > > the
>> > > > two? To do this we would need to analyze the quote formats.
>
>Yes the first few bytes of the quote are a tell. The SGX quotes start
>with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).

Getting back to this one. The TDX provider tells a DICE quote by these
three bytes, and I can't match them with the only public sample I
found [1]. That one is a single CBOR item and starts with:

    d8 3d    CBOR tag 61, CWT
    d2       CBOR tag 18, COSE_Sign1
    84       array of 4: two headers, claims, signature

d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
(RFC 8949, section 3.4.6). The sample does not have it, at the start
or anywhere else. The parser that comes with the sample [2] detects a
DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
it would not even take a quote with tag 55799 in front. The quoting
extension document [3] only says "EAT encoded as a CWT" in Table 3.8.

So what does a DICE quote returned by GetQuote start with?

1) tag 55799 and then the CWT, as you wrote
2) tag 61, as in the sample
3) tag 18 directly, without the optional CWT tag

Is the sample perhaps older than what you describe? And is the answer
going to stay the same, or does it depend on who produces the quote?

[1] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat
[2] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/abi/dice.go#L175
[3] https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf

[..]
