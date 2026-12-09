Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808826;
	b=NHnv6N44YU/wn6YicIOpxbC/uNiOeC59/NKk39EEgmqqjuO/esR6zAEynArGCveliZQo
	 nxdFlwAlgIprHjMI9Ow0uZUDALdFsAfvTpmR6GAfu5faoMatyOTURKSm/lqs2OZJpqjGz
	 4i4wziBLS9wb8k4UxQSfffEPeRD1P2LyksD20dBNS/TkeSXCxZqgCkVUzRpFaPp5hTpg1
	 qrFyxlj5PEoji3IfxCO69AM4jT3UsbIEPcPj6ErJUQeSqXvKvCIZ+xXc1dax9B0Btznmr
	 cNxEn3Bk+AUIdY3+VHRH369B1liBSNXoSgg/x4Fm0eAmspAp7QBGMxTYUMHy/PcN/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
	b=TaY4j/3jbr4B/44neYoYwxiJSHf80loa4HpNLfItfAxSwLsGESAelaMUpoQ2QdBTjyHK
	 xF/lbvkVLTAtOUeBKzQJaMGIdw2zybRF4TLvc5XB/UiRMRvK1lyLgYW/8KjDZ3sw+1qf+
	 EaMOIfnaoF7mUH08UHxGTJHz5VZw+Va8RVxMAcNHXK6re/rG4tVUa65XapHOhspANz2A/
	 dB7K9ziHArCY56+t/zqBjiqJ14QEbXeoWlFnJffVTXY9zyAFAiZBrOnuvbhyomlb72eqG
	 7Ud/+/KCUAxern8dnrixE2hxZEQH7I4kjbgWfQKGLAPJZ3Q2F5azqql5gKIY4oOviYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A08B606A335
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A08B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so360309e87.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796808823; x=1797413623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=DVU73Z1dfZ1Sa7MaWKrPnZMN63uPgQk03wbkFVvOKI9TE5QAZ0811mPK5ubXatMv0S
         Zuo8C87EebiLJiaJN7GqqPBKaMptfmBD5To180M3S61SLF+PcK8+8C+eyMExC4n2DYGC
         hwkw+uToU3ws/mvNYD0/2Jx70tqNa3JYFinsbsWh5f4IsUQ1GPCp/vmzwP2oNiyO+LGM
         Gn6jwZKmDwdcWStxroB7EQkz1uXZBm6dS1aat5JUjMt9qslHFmQYCdXbj5T28a6Ae2HU
         uHMtgkfL1vSOVGi12JgTVu4ktr6RX/YzSW/7vqqbI2YtwbRisg5Q/i+FUc08zh8dqOd7
         UyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808823; x=1797413623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=yYZ8nNjgq7iSnRgiRfo/2v4sq0yrTdjfpYOn6yl3I1lSQpXpf29PQEN2DPm2Slv3me
         U7melOHq4KY+mG75DjWkOiGd16R3NEa0a7iKOBfErY2z6elleH5Y88s9k29GjjzXckSo
         V1ETKGFo3ZxpegfCr/9Jr9P3fepfNhGLghohF/0+IvAWSOvbgmYJzBDf+aBr3v8z+aLh
         +/WgLSaqocopbb1xbfwMt9UbuD6fV2Rn+I8kVk0oUpa+9js4I4HV11bbs/XL8UiAKOsH
         ULNg5/nMZqr+Ztbco612H+RP+KKRnrskKNLVnX6qG2+CyhmgrTaK6azDsdrWuUcClIsn
         4QQw==
X-Forwarded-Encrypted: i=1; AL+hErFjFcmdutYtrtk9MQPq42FM43N9E3G60RlS2CaTqqMhxeMs98H+T/uEpesiCg+WwEMYa6Co3V9MKdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFP7pvM6V9Tt8naQ0IBo+MGlMfv9rou/wYmF64CyFU3zMjB4FN
	tTfkUSO50Y5AW2d87LJEnxAibiY5htNW7dotFZ0JfFZ3CldQD8nLr+vECHOVJzQtWUQ=
X-Gm-Gg: AZFdTZeq/tXUHxnnoPB28gErJ/2KwtDSnPYWvvC3S/7+IZtKBdS65vkkOtUUU4tAJyi
	80zWF4ld+tLbwtmz6ridmFrD2rBnJYDrEg0+mEE8ag5+mupcqvuHh/PlJNjldj9nOF7jQiRES2t
	hMyMHQ28fM0s87nbjdlJuGcsSm88gcR8gGPEu4KkpRZeYOwZLC4/aUy/ioSnBnIal8nI7T2QQoG
	XkD2evW6gU72azfJdqbq1h2buTMTSBXs6FQpJOjZqdN/ql7rGp8cU++NClIRAXiTdLBHFwy/9il
	Qh9/fF5xAdlFF0e4HHEDHpRT8RL+//IwXN31OvK7lW/DaEqr3U7oSzOPJc1oEY7k68PQhOJB6H9
	Xjn0IS2vIqduMnUhocF1ItMTpi8I7W/swIkH5JzA9Xcyczg2wnowTzXhRVOszU1WYZdbkaRFsnF
	28WK5lm1yRrzd5f8p5PGl5CfDl7WyXiVHgTx4hB7OfmfOgeAaLl1d9fvjggp2NHXvprMIT7mXCv
	YuXRgQ0qDFlT3Tkvz/BZmGlBAX/fuLEsBaEHkuzKwTAz6thQbLbc05XHosVqed8KQMO4Yn8RwUT
	AuImQm52IXB6Nwe4Q8SxC4A8ozuRBlfutfT/kg==
X-Received: by 2002:a05:6512:2528:b0:5c1:4e18:39d7 with SMTP id 2adb3069b0e04-5c3b4bc648emr581619e87.12.1796808823355;
        Wed, 09 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1d5sm418736e87.84.2026.12.09.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:33:42 -0800 (PST)
Date: Wed, 9 Dec 2026 10:33:38 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
>On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
>> >Measurement registers
>> >=====================
>> >
>> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>> >when the current locality is not allowed to extend a register.
>> 
>> Did you think about NV indexes measurements (TPM2_NV_Extend and
>> TPM2_NV_Read)?
>
>I thought about this. Yes, but they are an expensive resource.
>
>Side-effects are numerous such as the loss atomicity for doing quotes,
>evidence bloat and slow as hell roundtrip time ;-)

mr-selection field is used during query by userspace to explicitly
obtain atomic result for selected mr. TPM2 provider could check-refuse
that for NV-index-based mrs.


>
>If they are used, I'd have a some kind safety explanation "why this
>ought to work" somehwere, and write all down.
>
>Br, Jarkko
