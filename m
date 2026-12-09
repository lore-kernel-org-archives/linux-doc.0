Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825229;
	b=eok3XzBlZspluc1/bBN2iUPdg52YPybh4NwsFWLmiBmW4lJU36ZGpprHEqmPEi2HFHi/
	 YKD0tg/n66SaiKBrRQ6NYGynoBUqrpsBBG7WiYbqjJT8xY9rQdcNDzfAcgd3vbviv1bDa
	 3XEyeA3FAEL9lyvvI5YY5l9IGRtGQcAfR4TFcr4t615xyPlcqId6Qrc0lJBvumLdskSvq
	 HgBH04jvU4rkL5ksHXoErb+InLU1hKDMOFvfnrjuNFJvaGx95LN8UGmer5awo1b3VQS4i
	 J+LMzn+xVICng668yzgzkY5vpm9glJDClcItNayp6vvQ6wbNl4ZAM33JCEl+jg+Z13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
	b=wG/fzeYo18mjmQtm4PotVxdcNZRpigX5K/AuhM4s8zNtyt45C0mNsRDHuBAL4QZGAXTi
	 O8Ho6xNX6C+LwsqabmwRkioWTcVD+SMCJok64bWmorq+hzF56Cz1sYWrbYFYSjb4MpD+7
	 WeIX0Z5FVSUMzPP4cljopUga4vJ6LxijgtbcmJV22U0aRZk8OZX1bPJz5ta1Zw02dW/C5
	 J1GKFwiNEQqnpeo10oR7AfDKZgKINP66YO0N6EVvsPJo+XZ/ssAOmH+7Dr/Tx9X29utDI
	 EVF7QyRVfECcw/Omm7LNw3Eva7BUkLcnWVfc9SbsHXSIGW8Qh80wBFxbrs2lJXGXgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16495606A334
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16495606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so8098071fa.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796825226; x=1797430026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=iYAzy74p9IBY+4wm/5EwvxFVRLWdgfuJG3VsMfWxXuDPfSB3i/uT/ri7gdRJX4+C+J
         rrMOhK7Xtd66cbTs1NMWgVt8mTFpZIuJLJejzDg4YUU/N8rkMJtb/UVlx8/OzucVTHfh
         evbUBw9U0dzwIe06xkxbBCMS/vZQgq5hb84HdsPV8uTT6c9yxQze5M/7pxKpTCXSIjoF
         EcJ0EDzL7LJDIWw8zkRtHJsyQ93THJPbunfJi7mPghk8cEPCWjoghmIx3VDr/yYcrDr4
         arqk3v8SS9MnMy9o8Y8e17NFGp6nEPo5ozKfka5WZdk1pBMvpMfqezDKjB4h0V632i1q
         Y7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825226; x=1797430026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=qJsFrrJSKa5Wi4ekrIUsvMvKTGj4h0vVceHSMdcsiFMSEniTptA38pp05qySDFo8Ls
         HGK3+bPzOIky3aD5s21mCR0rfYNsexKSP4JLIoDt0c2+hj07Emv4e1OSB4D9abZxhVEc
         kXVJUdiQB59TtrvXyDdBmqmvHq6mshYSyjH00gxgqd/bd1YC5Iv8ER0Nd4SmsWiclfVY
         SWZkRjKnUh1O/l0ScwutZSOeUYuG+ohGBcj9CD0mMHTLmW+5ro5s8cPvuIDW6lAYP6lX
         saPVY5E/refa8DRaTg3OJN3y3SoQH7q1SUR74c8fhT3HmbgtLRCt4OLabm9lHJ+WAqmy
         nV4Q==
X-Forwarded-Encrypted: i=1; AL+hErEPaZDB2ZVIRxQxy49GYVQiVVaRkwNxiaYbcU12hGfTy2YiYMGrYkll0550fdD4xyLoAm7MuxkQ4KM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvAupEovANv+cqnUCNH98WVDbZs1igOLIth/YrlbzGsxmwDgam
	h7CUwrUv/tMlxo56xARsKWqItMwi+RfsigRwuhr7IipjX9wOrRfcqzPB60RkoGMaRGM=
X-Gm-Gg: AZFdTZeau3BM+F1h1fYIB3V2G6yvHbvgfrTmya71EfOpt2SUXTSNcZ6DXUzdxd1RhkK
	gwOBlxRFiXnUMqjy3foU3EHHSHyGV4dsh5AsG0l+kqJiPm1ojH6mIMKLRzJ+PmBtNhCjsb4jhbl
	8hbjIflLQlbhgcSB0yd/7xE3G/oA3Y+XKkRZLWaGyDxo8/mwl06joxcfdQKywDWs9tnYVuRbsdX
	yTthdLtUL5YRqyi3AkWY2g+VroTpyJj7pmncXDrP4mSnyFnaVXpDsFZ4m1WOzZFTrKZi7vVLj7f
	7lxsBSc5aMjAr9gwKrzgffgL5o/HpcK3ko6y4Mud+VNKGrJZwirBJJV2ZecYzHUo8DS2P7B/oM1
	4y4I3vbDAduM+RQb5fRE3ay0OqVFoehwtdk9QZjsuTbI8xvW/2S8MJpN3hhoaVEIR5AtaX4IomL
	LWkaIPbWEJinX91m3qY9cafn4+cAI6iUB283D1+S/o8c6XFRyJCrlvA1UETBQ/o8lZHbGmR1f2A
	kHPE+r8LpnXIWFA8JZtKc0undCq+PuTjHv4bnaUAJD7J9M3LuW1Y3hX/c2nqfSKbAdvt8hlXgsc
	C61pTjN0ehChuYzVSeQwtAjnOpH10wOvauY=
X-Received: by 2002:a2e:a9a4:0:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3b04980a5c4mr4675041fa.22.1796825225922;
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743980sm4740191fa.4.2026.12.09.06.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Date: Wed, 9 Dec 2026 15:07:00 +0100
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
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlgcvMTqd0ozw0H@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>
> [ ... 1027 lines skipped ... ] 
>
>> +/**
>> + * ctlv_ext_fill - Delegate an extension-point output record.
>> + * @ctx: operation context
>> + * @request: validated request root
>> + * @record: output record selected by the generated helper
>> + *
>> + * Return: filling callback result, or 0 for an unfilled point.
>> + */
>> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> +		  struct ctlv_cursor *record)
>> +{
>> +	const struct ctlv_schema_tree *tree;
>> +	u32 index;
>> +
>> +	if (WARN_ON_ONCE(!record->tree))
>> +		return -EINVAL;
>> +	tree = record->tree;
>> +
>> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
>> +		const struct ctlv_cursor *filled_request = request;
>> +		const struct ctlv_ext_fill_schema *fill_schema;
>> +		const struct ctlv_ext_ops *ext_ops;
>> +		struct ctlv_cursor filled;
>> +		int ret;
>> +
>> +		if (ext_schema->node != record->node)
>> +			continue;
>> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
>> +		if (!ext_ops || !ext_ops->fill)
>> +			continue;
>> +
>> +		if (request) {
>> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
>> +						       ext_schema->ext_id);
>> +			if (WARN_ON_ONCE(!fill_schema))
>> +				return -EINVAL;
>> +			filled = *request;
>> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
>> +				filled_request = &filled;
>> +			else
>> +				filled_request = NULL;
>> +		}
>> +
>> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return 0;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
>> +
>
>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?
>
>I am using this for the SPDM changes, which extend the common
>evidence-get request with device-session-id fields.
>
>  evidence-get:
>    type: action
>    request:
>    .....
>      # Optional family-specific collection parameters.
>      parameters?: extension evidence-parameters
>    reply:
>      # Optional family-specific evidence result metadata.
>      details?: extension evidence-details
>
>and in ctlv-attestation-spdm.yaml
>
>  evidence-parameters:
>    # Connection or lock device session ID this collection belongs to.
>    device-session-id: uint
>    # Identity slot; captured host evidence requires the selected identity.
>    slot?: uint(..7)
>
>  # Fills the common evidence-details reply extension after bundle delivery.
>  evidence-details:
>    # Connection or lock device session ID of the delivered bundle.
>    device-session-id: uint
>
>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

Ugh, will fix. Thanks!
