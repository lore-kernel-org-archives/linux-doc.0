Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366735;
	b=QbaEYbXqeWgLiNyCJoZ/5zdA2AbGqoxEQg9dCIUENf1JKAV9FlwI+wDcgIQLeum8yKqn
	 bBWI/NxzEF4t3y634Cpd7x248WqwvVZAbvi1wumtUb1g9+fo7X7/bBDUN2//m5VmkdMI7
	 8JPe3KnV4W7YS9y0KtmeuhvNTWnX4y2/AOw5ygQMwRet2W/OYySTvgf8X8xuEOYqW+Uvd
	 q4J9dNrAmV/TrUojwabpmVZy9sMUMRAZkCM26MF5n0RwvNmvGopdcw1Y9DPrXjf7XM9Ff
	 suZ401VOmlK1MBSGvdqX08FS3uQuevTPKCsIC1sSk/rlWAaA6zsp43pA2joZ3elQ9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
	b=Y5TvAbqymmfBnx6t2MKayqw6jLJRoBuFKhARvaT6KNf8ZyGtBU2stMTQQArGAiRzgOHJ
	 QQQIbrCLGNRP6TnZyCNKJFET8u1S/tOJ1Zdnnj01ebNR4nZm+IUJcr0KotQKr9Pwr/C66
	 YLiu4ujzitHJw5rn5O+E31NIgK+aAg5/mMdfDZ8/f+VEL95MDGGGJhnKMHRp7zM8Stxv2
	 +ha3miT6lCAuJWcbnk3UcvYq8eo9CWgWb6Urb+flks+CL4tJE0C+GkvUr//M4yTQqm0e5
	 uccFg3/xhRwj+7g0OK6bT5L9c6CjTuscDty4EDwROdzIUiCDI5TLeAUY0ADLl/hOqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=UsOWxFQS;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC365606A321
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 20:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC365606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=UsOWxFQS
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9987195e9.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797366733; x=1797971533; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=UsOWxFQSXT0PPAIc7IfgI8OZZsmKvjVwDilO/j6v4fyqnkPVWqMA987FBBvR6YlSMy
         QkQrUmAlQnTtOrYOKn3FdBUUixigmqbABfoNDASoycfwgKaJJWCDsIAJAuZs9Bw8KoXv
         JxnZz/87Ndr9dMEF1IvhRp+gXX5rs7cUDJOjcFoLcbfmltFEiufhPQpJKGw/xdaBcMaN
         pHDf9w7k3hyTEzkdnGA19kb5VLNQWa6Soiwc/SEdf7tN0M/XeZ75lQWOBFGFRRia4OGo
         58QZhSdtUakLOcAPSkxA0zeSRL8glacLTe6hm/ComKif+0lv66K4Ag8xgO/nj0BNhuYr
         OGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366733; x=1797971533;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=nw16FrAIjW05JSRVNkpcx0eroRJ7cXhl48/3PkL3tlg2VkSyc13ZC+fYgtfuCf8mp6
         vIok/1wBs6NMpCBG4rdh5WHWvGKmXdrWKej1utLiV/jhxgFTSrOf/PYTL4KMHcGNqSqL
         kxpXKoxNjAjDN6FHB3UPfKkfqVjrfCNYIaHO0ZlJdvdW8Yq9EJpZEYYOdKrQocQKflRR
         zCKhX/uIg1izlpwiY5WG+eNWxRgID4knfnsEXkluwIesjl0D3jwef6BXSnoa8R/Vwzw6
         hiO/oYQL76oiGTjpnl1SBsG5pdbKFTq1tnwlx68jTfqdxe5BOZHqAaIQC/imAydRAmeV
         2HmQ==
X-Forwarded-Encrypted: i=1; AL+hErGdLZ3UaktRgxb52Gw/4AtsQPP7rN7UDlQfb4QNdsV2G7s3NWKbGW0/gRZCE6n8Ga6AnG/ICiYN2EY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE+CDl37aR9KWoJo1Ys7Nsak3pWef0x0lo73qh1MzKYcULlrZ3
	KB2Z17PcrGhUIKzj9A4RoOAv3YNlBfeJIXomOMeO4wuXWMSqdZkkm78lOF+7QmX9Yeo=
X-Gm-Gg: AZFdTZdw0yRd7wTOuctEki0xpXsOGJzz5Ptn3YbdQSOIlKockkJG/REVb7Bky0qe9Pz
	8+qRiEroqzlJf65M/uzLRWS2JultT312ZZmPLjC8zu7uGPGOq+Y+auscgcN/KIDfzagPdt/sUMC
	lHgcj98ztucMsnO2vSQlq6dkpBeSd4zZttb29Vh1Mfd9F72GR2A7/laL89M3jRLOLnv/51+4N/p
	sLGEzPVabVTRrIHmD7DcHZRPvl5+1OblIZ1rQDybjbsUMEfIpIE/LMIQ+O5LBb9esgaKLXioqod
	MIdv8QlFKpSkubfg66REIrBsjdc/OdvqA4O29b3Eg7uPfEymgcHWaUXoj5R053gHQkx4/IPkNbl
	myxsKC0sc9Ftjql17Mi+zS0WHGmV9rEd7D4OVK10tMUYVI6hfLVOcrSj5mnrCMKVnNY7pGYYJ9E
	XpzG17aMBpDhm2zy/2mbycUD/1TSJSNWCPQE0n9JuopFHwS9k5dDPgPVvDGsKUW4E/yh9Ia4H29
	Ou3IIycuVrc+GasBxQ3u9/oRrqNX/Jv6oQv2lKoWVYxa5tsRtMNWOmGumhVpdubyLrLURoWkoaC
	VPpaOlDxY9LpHW47hKGsxXjZRqpl9J+KerQPEw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr2633105e9.33.1797366732489;
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Received: from localhost ([208.127.45.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm65326875e9.5.2026.12.15.12.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 15/15] tools/ctlv: Add ctlvctl
Message-ID: <ayGjYwSoA2gRFEgO@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-16-jiri@resnulli.us>
 <yq5atskt1mjr.fsf@kernel.org>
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
In-Reply-To: <yq5atskt1mjr.fsf@kernel.org>

Fri, Dec 04, 2026 at 09:23:52AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add a command-line client that discovers and queries any CTLV device,
>> with optional names from a specification directory.
>>
>
> [ ... 182 lines skipped ... ] 
>
>> +In JSON, a blob is ``{"file": "<path>"}``, passed as ``va`` memory. An input
>> +blob holds the file. An output blob is written to the file whole, so give it
>> +the ``"length"`` the operation writes; without one it starts at a byte and
>> +grows to each ``required-length`` the operation fails with, the operation
>> +being retried. An ``inout`` blob is read from the file and written back.
>> +
>
> [ ... 1376 lines skipped ... ] 
>
>> +/* The device does not say how much it wrote, so a file gets the whole blob. */
>> +static int blobs_save(const struct blob_files *blobs)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = 0; i < blobs->count; i++) {
>> +		const struct blob_file *blob = &blobs->files[i];
>> +		FILE *file;
>> +		int ret = 0;
>> +
>> +		if (blob->node->blob_direction == CTLV_BLOB_DIRECTION_INPUT)
>> +			continue;
>> +		file = fopen(blob->path, "we");
>> +		if (!file)
>> +			ret = -errno;
>> +		else if (fwrite(blob->data, 1, blob->len, file) != blob->len)
>>
>
>Should we limit this write to the length returned by evidence-get? IIUC,
>blob->len is the output buffer capacity, while evidence-get reports the
>actual evidence length in results.length. That can be smaller than
>blob->len

You are right. Whenever the caller gives a longer "length" than the
operation needs, the file ends with bytes that were never written.
ctlvctl can't use results.length for this though. It knows no family,
so it can't tell that this reply field belongs to that blob.

I fixed it in CTLV itself, for v3:

- A TLV of an action's request may carry a new header flag,
  CTLV_HDR_F_WRITABLE, by which the caller lets the kernel write its
  payload. A family declares which of its request fields take the
  flag, integers, bools, enums and flags only, so the message keeps
  its shape, and op-schema-get reports them. The kernel writes only
  once the action succeeded. A failed one leaves the request as it
  was sent.
- The blob descriptor got such a field, "written-length": the bytes
  the op wrote to an output or inout blob, counted from its start,
  and zero for a blob the op did not touch. "length" stays what the
  caller sent. The core fills it from what the family wrote, so it
  works for every family and every blob with no code in the family,
  and op-schema-get says which blobs take it.

ctlvctl asks for it and saves only that many bytes of an output blob.

[..]
