Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=drZObe7Ghopk1HX5Y2TfMX9/n94sJAPoxiosvjkGubeCUFBTEqplHY+RSB+TWgjfwO5i
	 c+x4GzasEfWfSsXfmv5MoH+Gn2iKsW7D/XXMWdB3fF38zPF/WuQumjo7SiWrz/auMXKv7
	 JZv2XaBkqI9aq0xkZuWeFz3GEM5VTK9sshhA/+rzgwQ+WCX56BDLtbNZD+UeWkK8ZNxyo
	 0IvSYjW5JMwuQnvZ/0ES3K/8iiNGWIQGmsCuaultC/+pACAzwq6GSUg0huP2nYgu7szjf
	 BF43aEmkTmUbNfc2ZTlvCjyciLQH3m/riCxe135ZB5WIKmZgjPQ0Zw1lwjhwmlV5QBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
	b=5clRLNAqwCO5+3EH2rtCUj57BHl0+79M4CqGJijM4dbnszC1heQTPgFQcn1EgvEfT8U4
	 D32ZT46xmZ4FLylM8+F1uYR8zuvhJHGXZBgeBco99uskaA1YzDZMQn8ODU1ljq8p0kN4P
	 vr0vQYMXWD69CAA8F8CeG1MOfnsxMWPOTu/1IWDazBj0jtydPuWzWFKyE7lwMiS8O6tKi
	 Ja1PYuDLnfFYTLvcrY8ToBWPls8LqjFNsBMmbfH2S3zt0hs5vGIcs5FlVgi7T8ETTpiis
	 zIshWYCNbGPofDGDoYGDdLFlRWRDEM23eWmCLOn05v8+TDZ126FTwAUQoeIWLuhys8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="s/XVvDvl";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76849606A33B
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76849606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=s/XVvDvl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17333955e9.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 05:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081552; x=1797686352; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=s/XVvDvle4Euam2Y6Lfb1k0JC5csYnomNzW6Kl758e0cnduKrDoTGza3yx4MqIemO+
         DIXcaUD+JB9kRtNgboFeajSCfHDvnLpxOs3x4KK4AeIcxcQ3J8c/m/vJvioBmqR8gEVL
         i8K7DXyFECbH+hhWgOCSU8hPn1YT7Ml/AxaKGACBKbEIqjxSVPhxIQragyu5L4PYkDBF
         aTBgaMPP0rWxE8dEbfLjY0X3nDD1ohpaoVdF9aQUWUs33kmLVSL/j8o88ZxvxVSPxbIZ
         SYZikSOFC//gfqXLgqyRfmb7FN0MfvSvzwRd8BD2OA+/VcXQVcvks0B3TA9pE2LLmkP/
         JSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081552; x=1797686352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=SnGGZchrzNMeJs1uQDxU/Kgt8veBo6EVUNy3rioM9YpRjZkO1hgpC8xj5Xu3+fGMSS
         7mfTfA7ylhnEVLSdt6MXKSBohOuoSyqo4NEPFUGobiK81UdyVjc+Ws/Ji08wazCizYr+
         l0nikMZOtWTn/EhUYlK8G5hv/LghgCuRsInNZ2FCGDtB9dXPtJtHGT3DOI3JEm/+celD
         Fh7a6Q2zXx5lXzNGLG/i51ZDKxSI9flCuwpyOEJq2xkxw+EyiyT5CptbzNRXDa11klhT
         naJEQe78ygV2dwcjHwPMU5K8jyFHxAJv6+RfK+kK7mmuERgXhqASniRDgsc78kDmkC8A
         omgg==
X-Forwarded-Encrypted: i=1; AL+hErFW8ctmkZbeyJU1y+Fe9uPpZjB3iiB+wmNKXH4y7WUJsF5xqKf3Hqm8fwo9MWi9wp+6yHIr0Ac+Qco=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NuiUXKVhtGiwugF82X0p1eNC0q1ufIMl+XlmRt95eNy4YT9w0
	U3bUcLzCcHoHUudpQbjKqetyFqLei+GQTMdiX76Sb0BkltlDoTZ1qNFHvBFur6spYkU=
X-Gm-Gg: AZFdTZfAeTzpEgg8w+zwMUFTS3GBwmyK8TiASAoaaakfSloJ5InUWRbtpq4tcHcRvFW
	NA9ckQnCpovJ6qXKLWNeE8ok/7mIUlDQTOxtzbGovkDTB4+3IMtivShcy3zUl972+3gd9D4K2MF
	G74rluHjQQNVMheZ/Eu3iJ1YZvsQlUbYEnooORF5Y66sNRPs0CClbQADMF4DsIsadM/eY3sDd9N
	xedIhqXd3fBci753nixLOK9FL5zT8eI2O2xOT7VV5+xHS+YRHSDfuZAAj7yOL3Lz8vO6HADO7AJ
	0+VGs6WPtMdE8rJwumPixFnijFoqFzCMs3d79A5JhbSK9G6fBmI9pBEgVNdYZ4n6BVaa5LodXZI
	HJTVsgkCh0xVDoepcQvNUi//72tLDz3sxk/oTHpACTyvb6tNpWnC+ry57d6MnzeDtKf55VLAide
	0rY+8COdmNgQJFhxw61U5C1WQF576I5Tr4e85yJXX0ekcU9PFtLIieLQyDUF4GJB9WySlY5k6N3
	9DFp+Dz7DyqGVes/iGhmTJhg+b6Vsj52kcB2UXBeHHzPowwqgWswOmO9567hezzlmVaLujI+LCF
	ZrT4M4b+gRTRRv9OuwmBJfjj90mOuHZ7J5ooln1a5UZyI/xtkVNsdVhfxVC1
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr23144085e9.2.1797081551507;
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm131046445e9.9.2026.12.12.05.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Date: Sat, 12 Dec 2026 14:19:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, 
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	dave.jiang@intel.com, nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1JfsaaZlsX4hZv@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
 <axlkg64Cb-F3f8Ow@kernel.org>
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
In-Reply-To: <axlkg64Cb-F3f8Ow@kernel.org>

Wed, Dec 09, 2026 at 03:24:03PM +0100, jarkko@kernel.org wrote:
>On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>> >Jiri Pirko <jiri@resnulli.us> writes:
>> >
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> >
>> > [ ... 1027 lines skipped ... ] 
>> >
>> >> +/**
>> >> + * ctlv_ext_fill - Delegate an extension-point output record.
>> >> + * @ctx: operation context
>> >> + * @request: validated request root
>> >> + * @record: output record selected by the generated helper
>> >> + *
>> >> + * Return: filling callback result, or 0 for an unfilled point.
>> >> + */
>> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> >> +		  struct ctlv_cursor *record)
>> >> +{
>> >> +	const struct ctlv_schema_tree *tree;
>> >> +	u32 index;
>
>nit: just bothered why this is not just "unsigned int", or "int"?

True, will change this.


>
>
>> >> +
>> >> +	if (WARN_ON_ONCE(!record->tree))
>> >> +		return -EINVAL;
>> >> +	tree = record->tree;
>> >> +
>> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>
>Also, giving a proper name for index looks weird but cannot complain
>about it ;-)

Okay, will change.

[..]
