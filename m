Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289280;
	b=mthjGCO7gAxzFIeu+VFli4PLZOvgubP1Wl6Jh/TCnqk1Fc610o6C4Qdmyl57Aa9w4odS
	 B/BCtCtzjuTFC6UiOskjgyRwL/Nml89L2LrnYwFukkf5ujjr9rzdkPLVchn/umg+zE/U6
	 snmxz8hAlUJv5XdEMQGREmZQWGGYSUlPTFfLzH+6ydqxBLS7neRa8HWvxYfHmEclpFTqa
	 K31O9/l0R07KV7X+brdMJNdp5S0VNtWVz3QIYYYyGa1n9txt5AWW4whA/QBolIJZEw0tq
	 1iY9FikRFUvTC/WSrrll/PR/dTglzlptRRDD2kB0nHK7/ij0uLq5qzEcuhKEXM5ml8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KfBIwEW3tUEBIz0d8pZR/bFuXAm36Cc2Xf61TVbEKt0=;
	b=xJyFZ3O7nQsm7DucJr3HSC2bSLBwx0XHX29S6ExDbCqx4AwgKdPTAMik4ODm6hdLZeqL
	 lRw5v2th7Hj9vbDqJ/j3H3wzaRd3LqFMz0Pa2hTNgvjB15gO7E4gcT4n7txZIpR4aCW+N
	 /ltjG6YnZax9V199oH+/jailC6903q46zOOf807otR4fidyOOcimte2haZxYcFPDNnqT5
	 UamB/vNG89kTd/mIhCeKK8B6NUaqzUI1TWf2767XcHOlW8jL7aoWSo4ISEinEMW51qXGT
	 ufgh6y0KqqfkWwh2u4IJ8jJFyXumbkLp5tiWgSWtwasUB32zugF+kL3laHeoJ4V006A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mhVlXtGq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C6C606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 09:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mhVlXtGq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso109343435e9.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 01:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796289277; x=1796894077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfBIwEW3tUEBIz0d8pZR/bFuXAm36Cc2Xf61TVbEKt0=;
        b=mhVlXtGqhynYs5bLxb5YXrj2YnKU2CiZV/tn1+NUaLyhlBmHQgihasyuJxklz4eXJU
         wmQOL33+WmOdEJiQQsLs3W2v+L7hONVwiDCEmL/4SKkI98WkKmHPXA91TDFby01t/42n
         WJMKPdMcV9zxAsCyJT/YAzzkQaP4PVdboAIH1X1fAeqIBonILHR/jjFJHaNoEM84AAoX
         lW9EAJWLQQXBmfQ7ZbQ6vOUf8HzjevSpmpiQJ/iZ9o4HZ2a9RODNq2OF49QZXxcdHhzB
         tSZxu0Qxt5WLSuE2r0e0UNAw2FzQo7mm92Tw/LLWJtMaeGsCnCOWH40LzD5vp75R1FFR
         C73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289277; x=1796894077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfBIwEW3tUEBIz0d8pZR/bFuXAm36Cc2Xf61TVbEKt0=;
        b=rAwt+BbQhkurY5ppTUWCVfnJmFXMtZFq6tZsOORuH2tMGOSm9pWchiIE3Nbz7Pwr1W
         t52aC1JuaJgvlyrOq2e3qQ7AuPfuDzcMc73etWKeAXbxkCT4brk9O5OYMDYCZQ03iQ44
         B5DZ3gokIvIq6e1YWle7XKOtkYEghyQXOmDY/LMjDKnojTGSpc6SEN0LOP9UiIBF74ka
         zZqXtlMTS7t9MBsOEeTYvu/DBOan9KWAT7Gkma394JPOdUxt0DOzrM5YKkzeBlwhrex9
         VwW2OFfqB1pSn4Z5QwjWElb2b/1xGAqQRJurarcNgZ5YBTAzjb1dMFhmv2HOPjY1yf7X
         h3WQ==
X-Forwarded-Encrypted: i=1; AL+hErFChwEdZeG5w8HRdSpdeFCKNyFWSbR3NpgjzgxdNFvWpScnGVB9Ngk9BIbq7HPoMs0ElB3mv6rmcaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qxg32FAmT54AzQXL/UdE/nWUoPIKfr37bl/23khJPQCufjQBD
	EO9W+65ujK/XriT6cjuZCfz8qv/Xjk1OvrTu29HRKfCwbQjdJIYhsoOKml6TLNZuXLw=
X-Gm-Gg: AZFdTZeB6j4/zvZh1V0YtAJ+DZJEwsJfDghK+sHarAGMgmRWNs9lgmqaa3bx8427ZKI
	KvACOqxR+y+ZkH79hZfsK0nkNGE0kcqAk6VqHdYrGFn2gzLyo0hFvLSA815C7Rt8xw0Gt7N2/Y+
	vKoSTr+YvZctAp4HFjgGbXGVlg25FDrrg4t59SJantONG1HX+TlWEIKpc9qxKbjgxEsrzHOBRAb
	9vHks4D9RYdQsfd2f4ZZMdLw7I5LxTz8KM+zePOxDS3qxTXE+lV7GWsdgIuceGOdSVmU/panPx0
	RUOMtnj6kiYiJYkDz7Ieo/mHKF4fqzJDcFBeZvysXBcumRGvYi7nxTtrlVlZrR042almQTqITz1
	w2cez225+Uu1Gk3QqvHxcKZfvlsRcI+PRxNzsDQRrvpAifJU4iIaIPIUTDYYT2MELf+6UfGEBku
	iuHVNAQopplWwak2TkYKdFlP5eJvEGcZoz/8fKSTlgjlKb/e7c3FY9vKjutRURx4e8KxXrXrSlH
	pA5/+yiA2xkeXlTvh1Rv8wHEeNCvgoSfp9G7fc1O9f3spKsor1JIG8Oy13vc4SuDFrNsZhu8Hqt
	md2qpOj8+hN1TTqQa0+mv8AgGfiTAzRCmkqCeD8=
X-Received: by 2002:a05:600c:3555:b0:4a1:9663:7639 with SMTP id 5b1f17b1804b1-4bb8882907fmr876442805e9.34.1796289277416;
        Thu, 03 Dec 2026 01:14:37 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm56091625e9.4.2026.12.03.01.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:36 -0800 (PST)
Date: Thu, 3 Dec 2026 10:14:32 +0100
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
Message-ID: <axErfyEaDkjcK5ri@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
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
In-Reply-To: <20261202150802.GC868208@nvidia.com>

Wed, Dec 02, 2026 at 04:08:02PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 02, 2026 at 03:55:52PM +0100, Jiri Pirko wrote:
>> You are right that my listing does not say enough, though. The PSP's
>> report differs by format, but the SVSM's two reports have the same
>> class and the same format. I would let a report name the object it
>> binds:
>> 
>>   id  class       format                  binds
>>   0   signed      snp-report
>>   1   signed      snp-svsm-report         2
>>   2   auxiliary   svsm-services-manifest
>>   3   signed      snp-svsm-report         4
>>   4   auxiliary   tpm-ek-public
>>   5   cert-chain  snp-cert-table
>
>Did we gain class recently?

It is in this RFC v2:
evidence-class:
    # Made by evidence-get over its challenge, and signed by the root of
    # trust.
    - signed
    # The platform's log of what firmware and the boot chain measured into
    # the MRs. Later extends, through mr-extend or otherwise, are not in it.
    - event-log


>
>If the tpm-ek isn't signed I wonder why it should come out here?

It is what the report signs, one step removed. REPORT_DATA of the
SVSM's report is SHA-512(challenge || manifest), and for the vTPM
service the manifest is the EK's public area. The verifier cannot
recompute REPORT_DATA without those bytes, so the report does not
verify without them. They are also the point of that report: it
tells the verifier which EK the attested SVSM stands behind.
configfs-tsm hands them out as manifestblob for the same reason.

So it is unsigned evidence that one signed object covers, and
"binds" says which one. tpm-ek-public was a poor placeholder, it is
the vTPM service's manifest.


>
>> >That seems OK, as long as we can manage that code wise. The reason I
>> >suggested offering a default is so the driver can have some kind of
>> >natural order defining all the evidence it supports and not contort
>> >itself into a specific ordering to make id 0 something particular.
>> 
>> Code wise it is the order of the provider's object table, nothing
>> more. The rule is "the first signed object whose format you know",
>> not "ID 0", so a provider only has to put its signed objects in
>> order of preference among themselves and is free with the rest. If
>> some provider cannot live with that, a flag on one object can be
>> added then. But is it needed?
>
>I'm worried things like AMD want the snp-report to be the default
>unless snp-svsm-report is available. That isn't quite so easy to
>express in a static const array..

It is not a static array any more in my working branch. Now a provider
adds each object by a call before it registers the device:

  attestation_evidence_object_add(att, &props, &ops, priv);

and the order of the calls is the order of the listing. The SNP
provider probes for the SVSM first and adds the reports in the order
that fits what it found..


>
>> >That sounds aweful, I suppose the issue is DRTM/IMA may not have the
>> >loadable modules for every algorithm till after the initrd starts.
>> >
>> >But how does the verifier make any sense of this when there is a gap
>> >in the extension? Does the TCG log include the hash algorithms that
>> >succeeded?
>> 
>> The verifier replays each bank on its own. An extend entry of the
>> journal carries the digests of exactly the banks it extended, so a
>> bank's replay takes the entries that name it and skips the others.
>> A bank that was left out of an extension therefore has no gap in
>> its own sequence, it just has fewer entries than another bank.
>> 
>> Sergii, feel free to jump in here as this was your suggestion. Thanks!
>
>DRTM would be using the kernel interface so it is a bit different
>
>But OK, just make the comment clear.

Done.

Thanks!

>
>Jason
