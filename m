Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758905;
	b=EZ8nakq4xpEChGga+/Qzpy1+YmyEKs1eYAGtkGViIlOmMumKGtrsPgBpBs+LkvqCwgiZ
	 f07opbSs3c8oatAIX1O1K0SafTmtpRHh5AhfeojIpKH+wnWxPtJ23KEGwYE93xiFXB2wy
	 TSzaoXKUJWcaVfNyVp+/lX9zMkeLHediMFQBYXZrQ4q5sYeRM1AplHUpqkm517w7rDK7P
	 P/PFNGO3Rd4Qul1mlCfGHGqF7RMQOt5MqdKnjvqexRbbsHqzk5cdYVnmYfd/ZLh0uMLVM
	 zBcImfl91DA/YExAZ8yFGQnYHUNBoMgEO3IJAKwWxfwE9luYqYtW30S7EY/KHphCYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
	b=LrAC+JUzPjqK7McO7eLJrArjAX6fGeffoPziNr1fKFHwHgSh6UwbVFyj8Mo0TcO4g4Uy
	 yjETwcQckfoigTxNCr/K0r11U6IFqTLCyGKLAzxbOrbLaZyHILiDFh2fMikCG+UznT2TP
	 qUBFMuzn7R7J9wwKNJmY+iErJ27g3tplkQlDqL90JgT8R6WmONPxWu35YHHBx+0Mg6sRm
	 VUZDvxZDwpwiv/gFTWh6s3xoMsUPRtdhVMNXDVPKEtTDy6oFQ6hs8oTUufEhrwIamC/B6
	 Ms/BDgbotTc6fbmcgpq6Pm9AuYeY17+PUSQKBgkE2/jt/Cd3bNOkYJKtki2coPER08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E33E606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 19:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E33E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=RFlZBtJ4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so913035e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 11:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796758902; x=1797363702; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=RFlZBtJ4rHSRkdiPzqv5FkJE9aXqfBkKAFyKKkXSwAqiisr2tfeUHsY5mWOuL0IMSz
         +q/+w3zs3dr+ueI4tc/fO/0F0YuMHN2fqAEX2wp8jUAcU8n8ktug5AG7vDTS0pEJ2VNt
         XJEbDsZSbhz5HcidGpVP3y8UYFewrJPBbQpTPeffRHp3Ms4Zkto1kDMFU/6ibqr1DcZH
         gWE4ladHjj8IyxbgLmLpvQrlUMSyyR3lgzrVKzp/96hlih8nuuBkzY8VkzdTLuusHpis
         vc8fA+IQGb41bHazd2kCGKrsy72yyMaVGrxKOHph1feqEd2TVWw3Z1kNUtAkGYe345zS
         gelQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758902; x=1797363702;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l8P+ZbctxMBwX6ld4dvsOhaHmkODbdsSMpzfeQqXZqs=;
        b=A7ic5IDy9y/kK0YBseceW1kQPeV4arANyboZd9lJLiGlbroW+GNCo+haOgyX0+jvan
         9cDAk7BrrEBE+EDNXaRwyk6BhDUDeNJFX4C7WbeZEu74n8MzOYu7QrhYh3rR/+30ZiJQ
         1vCklaNycAPv8d6J5+25eNppFniX0Aw/x8RFwKCXzqxuTwlq+fInyntSxZboo9H2KVSR
         XOV1Y7AzIvgubWQlhmLCch0DLe7HcVllyMm9PLvSpvg4VLdjkk6J87R8qlhpX0u2dxTm
         crnaDoLJnRODS96kKXFHYvD9lVh/BLGPd1iWNJW2DdnYRlm4WBthjbbT6Ccz8NWPY/M1
         7t7Q==
X-Forwarded-Encrypted: i=1; AL+hErHaNxCqQLNe/6EDO3Xf6/MHOqNtboArusGdeuu1HijjMjVZi2t1sWmW6xkKY3u/z+vp3MKUcRezBjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rqNonnFSlTsWgkOhF8dhmSxXvQf3F3H1J9wbtwDIVSHdue171
	Nq9tCuyp22Ics1gl0orbrCIIJigUu+esX2wfMWEK0qwI3q4XAf0Pnr9wtN5vA8IAbSI=
X-Gm-Gg: AZFdTZf5pU9E8+KHdndekaW/sv+9sB6VkI+1r5n5GuTh0lehY1UzRee/bLbFjZBvFFk
	Sps+8jvO5I3tcF7jHAPSWhIvqRm4qZ+WovnA1Ajnu8Q5ki005Y6TYOJyE1EFe1c5Ia77hgujw4Q
	HdkS6z4TNN3+DCSFk1wClQKy4frL61DjPuoJnLYKR9duCaLYKVpwv1k+Xf90A895j/pLLaDsP0y
	bK9v32jz0T8WFByzhyrgeNTlNoLSbzV1CTnuBe06s94jTW1YZ3L66mapMQ4snfpiEd3apcrsvH4
	Pn0zajajOFS60eL5m0YPvWiR3o/qBTY0fTLOcpQcarNsSkfEzrgQvx7PiV/r4DOUFSdALvxJlxV
	5zJV9EoK1xYsots8qmpK2Q03ITyfR1mQmkMgrl0o5at8uvoFJ8nr3Fp+0FenVhHrryRalF6nde3
	jr6Qm4cBOe5hOULOyrBteVw/k/Bsz/5ALJI7Ig2cABC9xt4R/L5jWPgQ+xkXTFom42S3/kUCz73
	SZZwP7VgjKwYmpWISDWSMMTEKPVHqES+DayIr21Ak2KSCgq0o+rCAUEdxXfhaR3qikd/oXiDfnE
	U8Cq+DgImw8cldlCuBKIuYUqTsYZD3W3umdJ
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr8073195e9.18.1796758901704;
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ec5dda6sm8849375e9.2.2026.12.08.11.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:41:41 -0800 (PST)
Date: Tue, 8 Dec 2026 20:41:37 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axhdAjPGvwVCrCd5@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axa9Zw07B2rlh06m@FV6GYCPJ69>
 <20261208172119.GD139675@nvidia.com>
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
In-Reply-To: <20261208172119.GD139675@nvidia.com>

Tue, Dec 08, 2026 at 06:21:19PM +0100, jgg@nvidia.com wrote:
>On Mon, Dec 07, 2026 at 03:17:33PM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> >>> >> +  # A layout of an evidence object that one vendor defines, given by the
>> >>> >> +  # device's family.
>> >>> >> +  evidence-vendor-format: extension
>> >>> >
>> >>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>> >>> >artifact of the compilation process?
>> >>> >
>> >>> >This would be more usable if there was one enum but both this yaml and
>> >>> >the driver yaml can contribute values to it. If we made an 'extendable
>> >>> >enum' then the values could be full 64 bit ID numbers with the tree
>> >>> >coding so that the extension works the same way as a op and record?
>> >>> >
>> >>> >Though I'm a bit nervous about what happens if something in a driver
>> >>> >turns into a standard. It would be nice to be able to make the
>> >>> >driver's ID promoted to a global ID without changing the ID. That
>> >>> >sounds like something the generator could learn to do later I guess.
>> >>> 
>> >>> I see your point. Bit if we have 64bit enum value what included the
>> >>> family id, we still have per-family namespace of enum values. Hard to
>> >>> "promote to global id". We would have to have one range of enum values,
>> >>> some of which would be driver, some global. How exactly you see this
>> >>> happening?
>> >>
>> >>I would just do the dumb simple thing, if we put something in a driver
>> >>and realise later it was really global, then have some syntax like
>> >>
>> >>  xx:
>> >>    - new_global = 0x1212342345
>> >
>> >Ugh, hate this... Will try to figure something else up.
>> 
>> I was thinking about this:
>> 
>> Say we have extendable enum values, where child adds values prefixed by
>> it's family prefix. It is a bit confusing to see such in userspace, as
>> the parent values do not have any prefix. So should we add the family id
>> prefixes to *all* enum values according to where it is defined?
>
>I think if we have an "Extendable enum" I would follow the same ID
>generation scheme as ops and attributes. No need to differ, IMHO.
>
>Userspace should never look at the values of these generated IDs. The
>generation algorithm should be entirely opaque.

Okay. Makes sense. Will try.


>
>> Also, regarding promotion. How likely is that some vendor-specific thing
>> (format, etc) is going to get promoted to something "generic"? I would
>> rather think that instead something new will replace it.
>
>I don't know it is hard to predict. Hopefully not likely.
>
>> I think that 2 fields, evidence-format and evidence-vendor-format give
>> to the user very clear distinction about what it reads:
>> 1) evidence-format X -> generic format
>> 2) evidence-vendor-format A -> vendor/provider specific format
>
>I really dislike the vendor-format, an extendable enum is much better
>and easier for everything to use. It fits in more logically with the
>rest of the extension system.
>
>I want to make enum extensions for things like SPDM too, those should
>not go in a vendor bucket.
>
>My main ask here was to remove it.
>
>It seems trivial because it is just fully re-using the existing ops
>numerology..
>
>If it helps down the road for a promotion then that's a nice benifit.
>
>Jason
