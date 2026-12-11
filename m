Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021588;
	b=Se7OiFm/DtTCOHcBd6OR2ENBMQl9I8klG6bl9C9CCve8WcpLUnYacRkrL66kSC0DGaAb
	 9Ngw9WXQ5oCJKLWli3aIyi8/2T7yn8JgQzdqmCZ3K9l9QrjcQy4baBlYH1EVTSPCKWLAt
	 k5vdPFklOqN2fRfi5uGcVzt7NEI4GCM8ObWxp6xovv3CE+T+IitssvvOebzdKUqzBNEWu
	 dvFJ0kAQuMHVnJiGg8r2ij2R6dIUfxp7zM3pz8Ez5/QmRb/H8vLbBvKEqCoLtDy0uLwil
	 OMHPmRi3VfGhnko46U9ve+JrlXQbwgJtdydVOufVDuRAVuOKrRgqhRQz/BHvhwBbQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
	b=coWWcLXkTMXUeaTcOfs6GUUXAmNBc+2DRQigD34tvC/8/zpOj6XgwBZuQHmKM57gLA0/
	 d12MOsskqxh8IqSuRuUcq7qzTbrO4pQwbH0xHGD/i1NbwGYJSRzQScpxcBWArqDV708ew
	 7IiQoirAKHMxuocmeybKAj7+4owr/DieZ98J1N/7LGapuwChVuq6TEacCpcyxW+FaH3fu
	 pGiqvlgxkZ3w9lbArTCMM8XXaQNR61NaJlzkn+YFfVkkSOZ6vktSVR/up6Gk9lfmuKFwm
	 B5QLeWmQ37sSpMzUhfqw4EdYKczrBcbj1C1gEaSR1RTaVephZXgL2tRQTV3Bl99CUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58A7606A32D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 20:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495c633eb5so86894085a.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 12:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021587; x=1797626387; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=TQT5jxgo1kaXOysGunUT3OWKEZZcaIKmaBjT+Y2y668Fx1sfZwkksR2cfMmx3mOeAc
         DnMFQjg1VueDO5T96fwO05hEXXPwDnHcr54q3Ov6YhMnV4UP9GDo5kmFKqqt0PvLsMgH
         52t1qPIEUKYXCkiyffa6CK6je5JeJ5isGH7tMRj7BZGsgtsxkO45yve8PWG9bQqV4jht
         iOXGQlFbVcZkBY2dWtHxu+TE8X5ouVHPE68KkQXKG8X6R1lPjBdFxryOvZJ0ILmDMkTd
         7KVKhSQ54TNQzSV7IBy6KYCfdAo7gEVkz9UA6MNbYj/E4dSh34IW6UYq2gmPPfTV/Bso
         C7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021587; x=1797626387;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=QL6qjfL/chll6y0+VxP5AfaexBRWxRPRJtLPJxRzk0zNGcYKojuf/O+YwK/5Q/u+TV
         R3QvIR8WhaTcTtsGbDBi2uCQtoe1w0kWT8IUItEvdwXtxhDrBvhCAA0TjBDtgvo5x3Ue
         yHwqyk/a/X/s+q4VJfG2w2FCfEGZaxhqyZCMUd2lB7RJfI5d2HsweyhMCCWBnvcvYSPS
         S1VcjdGo4rU6S1EGlv1rc1KyMxpaSL8UMB4K35HiIUFAIQUbGDiF8o/z/NkhyWz7WdZ5
         qbvN+0C8uAlPimyEMubjv1I2XmlY2ksrxFRYq3pzK3mG1Kpyo5ffDLEEgTbnjTk2SuKD
         YBlw==
X-Forwarded-Encrypted: i=1; AL+hErEdWkawlQXODqG2d0b7xKH6MhlwMMUzJqZa5QMhzh7hIFfBXPmCqfdawrHn1CV0WPfNxQlUpF4SNp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eatwHIHyI6VMZTzr9jNN9BHnh6ArjI08FHQ9bzlP/fFHGsIJS
	9xebrZ1grx4sBRh/O76P55D70DHhu3j0AMsx5u1ETJLdsm9ZWp8VxhddZZtaltx+Oc8=
X-Gm-Gg: AZFdTZdQCAtqlTc1a0Vj7ZoI/ZCRamswGVtYENLfK8lD4z/MibjVzwSR7sl55eTGuxq
	abQr5TJyAEmMQz6P3ARItKfETZNLXSrWFqTX7ryq0Ky0D9gkIhDEGQDbkRwO1OCDMcH7OJlETdH
	ODRkZhjghM39X5EyJ9pOEaDSx5fc9bDFG7TOqXLjEuMHGaNlprHuYl2EE15ZjWQ3PUAyqXEaKyC
	ZOabYKZl7yS78uXmDs8w0bigiZgsfvZfSk6ECMOMaPvMnEo8Cb0KE8t2y6bWMciI4cngZC8qwXp
	FXNyuuLUnV7yroiKkhYjId6YcebAqdQntUF4efz/wnZsOZ1PdnBCvcfnYrk7R0Z+GzLo7T7w/1S
	mTFik0s1EJGIvIjrIZarhv1+KqOVsTWW1T1Z8RxYG+7+kA/UIiqQGxw5NeAIEpfBHP45vi5mpqQ
	UaEg0ALonRJ8iSrqOMmeW3SYOPU/TcnBajOdoJD6o5u7sGf+RloBs/X8uW5/TV1s21j7Up0DySl
	dil1JXyYGUo1Ywmg1qW8ZKSTdy6bhDw2aY7HOOmq/e4XoQ98ViZHqT7FDBJsnLP2a26mdVOigVV
	n2PZNhPSicsVqCqEK1DlbliU+9hsuBi1fpPxhAzY9VsBEmWb8XAU5BX/h3TszfAg67WnQUWUtD2
	6q70Lln85/77AKVxMtljF3e+ESZFp5tw=
X-Received: by 2002:a05:620a:3944:b0:93e:c12c:fbcd with SMTP id af79cd13be357-94ae6f6d55cmr635966685a.73.1797021586749;
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm312307185a.19.2026.12.11.12.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7P7-0000000DcSF-2kdA;
	Fri, 11 Dec 2026 16:39:45 -0400
Date: Fri, 11 Dec 2026 16:39:45 -0400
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
Message-ID: <20261211203945.GL2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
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
In-Reply-To: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:

> > > > There a couple places coming that need to use the TCG defined
> > > > hash numbers for hashing, it would be nice if there was some way
> > > > to not have it tied to tpm2??
> > > 
> > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > did you just want a more generic function prefix?  I mean it's
> > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > 
> > I'm less fussed about the name, it would be nice if it wasn't in
> > tpm.ko..
> 
> It's not, if you look.  The actual hashes are entirely static inlines
> in the header file tpm_hash.h because it's used by both the tpm code
> and the trusted keys code.

Oh, okay, that works for me. Maybe call it tcg hashes since they
define the number space this is using and we can just ignore the poor
name of the enum for now?

Jason
