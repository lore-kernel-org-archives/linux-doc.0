Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017340;
	b=3T+TPqL5Au5rMSb6OWyc2l5aeUthqa7tjCyaNE8PcLMvVtx4IILDGWO0lF8bhiwbbyoy
	 wMtgcChmezVL1s5vjkizIH6qYsm5E2Ms9DBl3ODbIvoJXFVhkIEJHFAUai4haw46OyH+N
	 Z04REzUsJayR8A91GXwGyeGgjGxGh3aZGfB3eC/KH5lQtyom4mFovQSa7gP0pb+Gq4AXG
	 NnQ3Q0yggFBPx/dP8uSNpkrNljXDdBncfY+bIKZKjeuVKFdBUaHY2Vs4PdCGuWniuJ5Vm
	 SNTusMA8cB+iHGjnLaDJWqDBfmSPjWBSSlqIYJMZFSMMWiOixhhkoZB0RygtaV0mbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
	b=0Rao8FtfQyFz7/6f/PFq+nwWZIOMOnX0NqBTeS6f9QA8QCsZcykTyJ6OidcW9Inu4X/V
	 1UdMZ1w0HyYNmK4HYb0yFM5C8db5xslVTmIRB5jOaaQmjvcXwdi/UpIv8h+Gtx87Sdhn4
	 AmXPVj2JYvsbsMgpIvkjVj2gDAhc5RlP0zLCJFIT7Wjgg1yI8JXx5GPfAnh6UABTEIYEc
	 GQBmRwvqfSlsvL95JA8QiEU5j54nrDoAsYaHxWPJkWBk/0N0QxmFZ7P+DdlGbwM3k9U2j
	 a/8cLO6zonn5kVS1jPGM224F3ZAj/AWWwldfSK3rZlUtet5z15z6XpAu+dpHgrkxu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="V/vjHb8M";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8E4606A334
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=V/vjHb8M
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949b0d32315so109698785a.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797017338; x=1797622138; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=V/vjHb8Mfj8klL5xJ09R8ACbkC2VieqgQWqUMzQuGqyjknJgTnnTyiPjBVm/U7OU90
         GeU7m3VPd7SBUiWVGv5bn5lLXCvJqweHkOVK+hMdfwoV3FiZT3fCzyrXPu6pnByUfbbm
         RdGMv2tD5NElPf5qOycP8FhEAKfGRDC+WOopo62oR65fFOG2hib6BJ6cFILytvrWHJGh
         ZO4ojRb2A18Y2T0yMBBKS4vNezc2Cu0ELoWoNZXWtl3GGFOyVRvMT+DZzsz0szHOSwDX
         VKo48hr0pVd7+Rr8OC1Cwn1boHJmlfoPTP5dn+2rXPq/HOEQgkkSQhng/kTVr/7TH3EV
         omwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017338; x=1797622138;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=oX6sdLgEju4J0Kxn5LazZqeWiBVdI2j1DSt+zQY+EFwe+HEYbkyqpin0SUvRCCv95R
         flOq3u0ALph30AYGH5P6ylBQtkT3G728tT6P7OaSEC22BVWG83KMnDTjsk6FJMoKLSsm
         P76aQo8aagEAumAwzP/Sn5l6Q66KEsgZQKZvifHS75nduEtw43xwBnP0pX2yb9LeEExM
         Mq9inzsj8v+P5BCHeTJNokcZzWS6HCk8zjNMtuzXFm/JbgYHBnvJZPdShDimJPvC2/T8
         tjfXOR/JWSKs5qiSAaHDFc2XDHkbLBMvhFeZW2Dkpcz+VidgU56Fe+cRcPxBs/10rDjq
         xpMw==
X-Forwarded-Encrypted: i=1; AL+hErE5s1xoQt3Q/G5Hk0cw8ZzfzKvEbksBneyC9gM0sWTzdRPb5g2UcvLMrk9lwn6l0VvOoASBm+N3zqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L/0IPcapn4qbTQdBN0u4bzpgdcYsWTtZkP/DBzhHH0/AedG4D
	X49T0jhTY6Q53UnU6qzB7qp/hOjX63YFFHwo7AZRPjDVRAF0ZokdPcPoEacFWkXn4c8=
X-Gm-Gg: AZFdTZdLuitYdiU7JJd5ZSW3mVevHbccXSf9yn02ZPH3YRJtn8QqpOhHPky+Qq7RJmT
	3g3NGK1jwQmzKnQpSeCGKuWl9u+ZXa/q3Ch+czD9j5v0lk89gldYS6RnNIyZhjTEEq2mvu7A3uW
	m1Jbh5BCweu7Xe/De6kRuiSgSyT9ZPsVgKTvMg+YOdDbCeFDXkRqyLYfb1Azl2ygbTS8Hqd7InP
	5NIocVEELcSMNywmQiFxQTBh654sDcBaGgs93JCRcdPsI3+Wa4A4FQw8sKroEcLRm7bL9hBQUNq
	NHf4ApHIl8T7IPFJq8LLdmmwjPt9X0LUnWXUVtsuASRmZLNE3pg12X15LQPzRiGUhPTudFZC8uG
	eNcLGR2ok6nEcxbKWUc63HgXoybZ81G++9RoHbXGyjSKrVf3xCuGkI7p9Q3r7BNajOLy+6+AwEr
	jpicPzI3JxausUPEvY6zlzVy7147Qk7lZZ8Peq5R0DRvK3TgC8QZMVlgoZcyaB9v+HhTUBWzykQ
	+0pr9JFFgC0L3p37FoDlM7yNt0ctAoHu6aXFdx3J6b7TZf2lAGO3hNDwOapoPmiwUQF6EOLqoL9
	68wcT0TAVA83ftq7wfbLpq3zPimZK0ESrSZltI4YPH9R0ZITpcgcmkidMEE4N4gQ1Vget+RKBsC
	O8TSc2sY4lBb/rqEO1tGA0CQ5NQ3p/f8=
X-Received: by 2002:a05:620a:462c:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ae6db32camr577894285a.54.1797017338533;
        Fri, 11 Dec 2026 11:28:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae48bdafcsm309587885a.0.2026.12.11.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6Ia-0000000DT5S-3kcI;
	Fri, 11 Dec 2026 15:28:56 -0400
Date: Fri, 11 Dec 2026 15:28:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261211192856.GG2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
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
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.

There a couple places coming that need to use the TCG defined hash
numbers for hashing, it would be nice if there was some way to not
have it tied to tpm2??

Jason
