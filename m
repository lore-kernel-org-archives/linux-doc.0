Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331670;
	b=JhKuFEgYtfpNxVE/1A0/5tySMn+HtKLdKtT1pa+GAh2GwoAaRWB5byScOzSOjo6wFjaB
	 Qr/nUQhr19qPUFGlf9OBbN232Xx/mNhyzQ9WMzpUE556AGRZBSRUJ1++RJwUADsQLP8bI
	 QCjRFWMCa7L0deYWHQLiKVOJuQBhgat5jxqf7OyEiHbrytF5N+dEo1fACMVMR7ggiCSrw
	 BzuqQ3dHcWnnWC32tfBfIayizqwr7x8o87yFEyA76Q38HS+kY5CsLJFcV2hRV59ntWdfX
	 iBBVzdtXh3zKgz+9lDbYSx0Z4RTfBcu6QyyX/5droIT+vgqFElvcC8sUVEgfGRa+JPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
	b=gLCIYhMKMWwj9V5T5Q1lFrCxsLvHAXiTxq56IaldLc85iMeOTtkJiGHvNk6EMJICLQ2U
	 bS1xesX0cgVseMXOCbDjZ3m05tQlRcRsq4dyaH/BNcTFUT0vFl9zCNTtV0Fmlv9S7/KWX
	 YtGk2DoPNTQzuOMItm5ihMfaG/s4ID2+Q+Lv4gCSaF5iJfQdxm/eZDoM3LD28Rm599gac
	 tbX5/7jw2O/BDtktS7v9aD6HL8U0uUDGgGWUqdPv1GtN6xeVKlVNrOLQSkovu4QkRsCrT
	 ssMEowIKt6TCSli/j2XkY0G6lVl8QT5qQDqrKmShoNYI180zSrDPKkU4qPPeQpdIdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC9606A31F
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b00573377eso4904341fa.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797331667; x=1797936467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=Oy7RQuhBlc9bAzGcw4PJ8LRTzkmbC5yeIP+m5JXjubxw+ySpVxiyf/nscKevnOxBLv
         E2eMWov6BGE2aO9FTgpgkSUEYbOLXtxhKkNRdPp0JFE6luFw2jJmK4pdL4R42AhAAQ38
         ReWy8nCR40yIGyYNo5zInhVDhPfjPob0cyVUDO8rJoQDBQCJd2P3s5/BrJxyYt8n1y7w
         Un8+TCixFtnap/aB/S4zK4pXUNwcgDN0RuKLVrOqM1rqgGY2eVyoIYs/OpLCQagEm/LN
         fZ2HN/xqi8L2Vq00D196dq8bf0dLOzLfEcO/BEdR6oJgBcM1vASQix0u2F3Qi7HHTZ3u
         DsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331667; x=1797936467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=uRqDAh7ZYeL8xSEtCi8gr1vRUj3CmNNNH+DQ9jxe6yawqlB/m6Y83AaUBUmOU7pNUK
         KYQglBsDdRnLOFQU11bA+DqdprNY+sa7rc36Ft4JwyqzO0Jrc5+AgO7PTjX2oNdUVxDD
         z4lePZbFuQcGlsPMQpGSFM9fnMcNUl9U8a/0fjh8UlFKhrifDZtu0LLa7IqHQDuxT759
         huAbSvVexeiVXwS3t6fx+XHVyQAQTklapCfCD+pJxtsw3a6TxNTdaPIIIM19kzD24nJr
         v+mTTz13OoN8EDH5NrgR0DZ8mDJRAxW9yXeij9rYpyvDs/XOuw2lKUnGTjNNh4bhcktk
         y0ng==
X-Forwarded-Encrypted: i=1; AL+hErHRIkAS+gSHrprNoZqirtNv9I37VXXDI72OSsbrnpfMhZtROOu+wEIMpszgELesNTWJ3oXfN+YWMHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7o1M3RlCrPF/lAv8Yn6A5XQowZ8ZTgs1OVaJ0BP9lSjQIwLnj
	sS3aoeXYX903tAwp19G8zNB0ZGA+28+fD+teDCHp0wNDCYfOjqOKgxs/6Er3IMQalqw=
X-Gm-Gg: AZFdTZePVAJxjm4cETREtYFGLY9GEI73Fu3ws93cE6/zcugHKokZnP+qdVbPk4Q9kdp
	bxjsvpU+0lpR2qc33NTrqbsdkkphtrrE/oKfzVR/mX2wqPCGFBiCxcr+Z6akjKM8JSiQzk3o5in
	phS2nvm8Tisq8Wu4sus7wsJL+3C4T9jbR6a+5K85kvPvpxANKoEFiVl3w1LqfAuJ7GUTSWHD7VM
	QCicqM1eDDaUNzTMV3sSMJI2Nyf1dbivKcht8z3FiUnWLpxfqxfspQKT/Mi97od0pMDwZ01eHPL
	K0m9vzrNZCcuVYjodlMHob2g+/7dz+cToeaSpZbiaPL4ty1IBl5ZxhbEUXmqeU3MoCtk+rr9pJC
	pgyFnpftnYm4M3oj+Q19N6/irxubUJAodPdPHnwnnm8wsVuIzA+QhrD4hj/lE65FTmHF7//f+zj
	TdO8DSXv17pLZNBtDhLlye1/CIvpunIHS80oNczqLpgGGl4HKEK55sW6FfwHUvLCH+LMZOl0fwK
	e4wbjwsSPwKNzO+2h5WZGGCku6cXbbiVYnzQ+W1Kniz0II1IRP+YZ2+JaUZujaJCz9Xtqi+6d5E
	EhNRKB+195gYAhocEOtbDh5be/BY3U79iyotGo8=
X-Received: by 2002:a05:651c:a147:b0:3b0:1749:a49b with SMTP id 38308e7fff4ca-3b87523e587mr6483211fa.8.1797331667196;
        Tue, 15 Dec 2026 02:47:47 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da356b9dsm3069641fa.14.2026.12.15.02.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:47:46 -0800 (PST)
Date: Tue, 15 Dec 2026 11:47:42 +0100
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
Message-ID: <ayEawgCqrhJFX_Sr@FV6GYCPJ69>
References: <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
 <ax5DREt0LSqhMPp6@FV6GYCPJ69>
 <ayCDIjHKfWztvA9x@intel.com>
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
In-Reply-To: <ayCDIjHKfWztvA9x@intel.com>

Tue, Dec 15, 2026 at 01:00:34AM +0100, peter.fang@intel.com wrote:
>On Sun, Dec 13, 2026 at 08:16:15AM +0100, Jiri Pirko wrote:
>> Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>> >On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> >> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> >> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> >> > > > So we have this SGX based quote format that is fixed because it already
>> >> > > > exists
>> >> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> >> > > > format.
>> >> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> >> > > > in
>> >> > > > each blob we could check that could deterministically distinguish between
>> >> > > > the
>> >> > > > two? To do this we would need to analyze the quote formats.
>> >
>> >Yes the first few bytes of the quote are a tell. The SGX quotes start
>> >with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>> >CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).
>> 
>> Getting back to this one. The TDX provider tells a DICE quote by these
>> three bytes, and I can't match them with the only public sample I
>> found [1]. That one is a single CBOR item and starts with:
>> 
>>     d8 3d    CBOR tag 61, CWT
>>     d2       CBOR tag 18, COSE_Sign1
>>     84       array of 4: two headers, claims, signature
>> 
>> d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
>> (RFC 8949, section 3.4.6). The sample does not have it, at the start
>> or anywhere else. The parser that comes with the sample [2] detects a
>> DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
>> it would not even take a quote with tag 55799 in front. The quoting
>> extension document [3] only says "EAT encoded as a CWT" in Table 3.8.
>> 
>> So what does a DICE quote returned by GetQuote start with?
>> 
>> 1) tag 55799 and then the CWT, as you wrote
>> 2) tag 61, as in the sample
>> 3) tag 18 directly, without the optional CWT tag
>> 
>> Is the sample perhaps older than what you describe? And is the answer
>> going to stay the same, or does it depend on who produces the quote?
>
>Thanks for letting me know. I wasn't aware of that repo actually.
>Please treat it as a POC thing and not a documentation of the quote
>format. The "d9 d9 f7" (CBOR tag 55799) byte sequence is the current
>plan for Intel's DICE-based quotes. The plan is to publish the official
>format soon. The attestation folks just did a redesign to better align
>with industry standards.

Cool. Thanks!
