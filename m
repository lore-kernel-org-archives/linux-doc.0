Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735592;
	b=zy3Mm7lLAGxlONN3fyeX1g6NIynEKERnLposh15bHrpy8Vc1gxJaJOEZeNdic0n2Yfjp
	 9OjhGI90z2/5w/PqwG6xRiPe4Dk7jOGaWKUPgp9aECsOFst+VUNBGszu03EISLWWbpiQJ
	 YHjbOgVHJpdJOa1FRA0R+LYDSHNVk0Md0Z+FTwdV3ix7XepTiYgN8lwSXTBalUTs9Bo9d
	 376GSLHRusuoY90FovObben5tgJT6NoSU5HH17NAKmGUiWbaRRGCpZ9CkNS1AVotQ2sNB
	 fbLlTTED/2BqvF+jE8YbLxH/YWCrgFqTxVaf5JRR2c3umBU4e3BjdKvvEuE8zlfSKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
	b=J14831I6mI/zYcoI3wlXeO3MtCiS8Z4ceusW7kXrjYugWptUKDSVRxu5+SP+eN4iv2le
	 8zqi28WdOmEeQBsV2Y8qjGw8nLyq/cUpG6SnVl88GByZPq20MziIoFNSg2QjwIBIn9S7C
	 9hgmei19hI1j8lgOl880xBIpLWlz4FYuqM8A07IbyMdQo/5mLcdH/6wRCW5kZGqbmhWeS
	 bmt4O9vS6imceGv+meaiWe8cbYeZcs6cnKEDbJioGHlzsc1MOYsnFAkxXkqslifQo60qu
	 FQcf5uxKnAjxdv0K7v7jlHDLsa/oTU7DtlkxM4SVhVldJuGScHI9BBRNsFsmhcn+4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="ki9EJrr/";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A67B606A32D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A67B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ki9EJrr/
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso1065199e87.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796735589; x=1797340389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=ki9EJrr/TzV3JTbbS+QQELYYTCjcIwiYeQuucdd5tIvzF8GPY5SnpqpqpDy1PY0KeU
         Ks6D+jwk+a9WLytlnJQMEUBhyDLHLzsJrK4hcOnRFrabO8KkH/s+GiAwcQVXE6nrqe6w
         qe++CCW86/XuFS76k+E9hq2tP+Pj+II0aq5KFVnsmGzaqpQb582WlUs57G7RwMsk4eTt
         s0NbkiWxZWDZPEDBgCKN+aEWw/34ubzPF8roZI+33oaAiZgQrRnynQCEVviQKKyiM/U2
         V7d/uJsCLp7qWtSagcm5QSeXl9Bbil+VX4p6QMJ0pIwIYEWNvf/292JUTy/mTZhF6NKJ
         YWTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735589; x=1797340389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KAVaa1sLD2v1vX47yQxS6DmSMBhZ+i+yeRzKrz1fhM=;
        b=0BsGAma6oU4ynH4PLi9yUjybZJ9+n1qYBLgXzq6LMvbL4QCSbHucNjen0wjvXrZ3zu
         dg5o8brCBJqzEh1NsurD2JLfnftNvoUuJl1zq/BcsSQkyrbPSW1lCnUl8sS/fGES1JBn
         OCpuA4i+Z3b8YtPJvUn2VmvdrdpgACYaSnjQJgM/VGTpRw39AJ239/eQvHKg+CxYWZZK
         bNZ+7CmGUPkEbzapm++0fTZH92Mz/Jqbpj2suaWb705N+LbP0MGB+pVF+o9p6aUWnQRJ
         u2ZHdc43SsLWTB/Jpi3VmGOZery3xVbBBIE1n9pUPgrb8kkAPYcucrx6sBCi99XRv6mc
         6VUg==
X-Forwarded-Encrypted: i=1; AL+hErHARuz7i1XfKjgyfdj5oRxq0UUiLY1PQWhX4kA4fr1u1mDk7D+dchBdpfIY1XGnozLZ+aztHLxPAzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEesyJ+EJthbuySQ11FhZ9mb4MMLKt3cUraH3gLVG+4bLAA8fg0
	aw4KeSsPZdCYBFC8MX73kCZ/HA3nEn+mHcyrsKf4dh4DraSIm/YXEQ0tqXaa3t8E8hE=
X-Gm-Gg: AZFdTZdZieE4HP3otHKaSDRqT+E5A1YVFR4Y0PZKPdT5HHQEnyZX82tVjT+pEquXBWq
	0ZZoQzfh5YtJq1lZId+zXt7qv/QYP4Cmo2/OEmapg9GV/hIrMEm277mjxg3dJv2EE6rHiYaY2MP
	ehWEexhSd+tFWWMVDkPqTSJzRSom5rrTT4YJp1FfH4fTai0UnDEUL9sgtJUIiptb1YsHZeM7O8a
	w+09RYw3zarFyh6OVepvSaTfC+lyHDDBGHlbp4c8h77/8royohSeAaJxQK5fgTcdddgfJNQ9eQE
	iE+TF41Q7db9Mu3b5ZPozgw4r1sqKCqxIrzXaWH2jo8b5ohAEp+D5w9N5R8H5TxBVqMBbGgaAwf
	sehgyclToe201AxsLIeWwowysZ9F72ipqfIsfSmH4iJSKVj3HRIud5sFGkVNE2Pp8IN0TJBBWWF
	PxVuGD1kwkLnHEpoISK91GFUU5vpepxshub53XPTfHdF5xqmJt1mgUBSQ5nUFZs1cAcYa4aXB3T
	anvTht64S9nubPX05Ur0Q3k5vVwgiWnxgnXxmBj8bZkTPUd9e6oTBv7laG7CCwl6zTYbNGryjhs
	jcVvB4rK9lLhV/R1hh4MmxmWo+sh7weBmqNHl94=
X-Received: by 2002:a05:6512:3a86:b0:5c3:a845:c32c with SMTP id 2adb3069b0e04-5c3a845c502mr710922e87.65.1796735589043;
        Tue, 08 Dec 2026 05:13:09 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c38fa28752sm2573430e87.76.2026.12.08.05.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:08 -0800 (PST)
Date: Tue, 8 Dec 2026 14:13:03 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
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
Message-ID: <axfclvint6AYbKTb@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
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
In-Reply-To: <20261207161507.GP1074888@ziepe.ca>

Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
>On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
>> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> [..]
>> 
>> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
>> >  name rather than 'ccel').
>> 
>> I renamed "ccel" format to "tcg-event-log"
>
>I'm not sure this is fully best, tcg-event-log is a data format
>
>but ccel/acpi/dtrm are who created the log, and userspace does need to
>know that, I think.
>
>Maybe tcg-event-logs is a new class and the format is the ccel ?

Does not sound good to me to have it as class. It is a format of data.
CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
within. I did asked Claude to do a little reasearch in this area, this
is the result:

+---------------------+------------------------+-------------------+-----------+
| Device              | Object                 | Format            | Profile   |
+=====================+========================+===================+===========+
| TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
|                     | through ACPI CCEL      |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
| machine             | ACPI TPM2 or EFI       |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
| guest               | linux,sml-log          |                   |           |
+---------------------+------------------------+-------------------+-----------+
| SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
| guest               |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
|                     | only                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
| Intel TXT launch    | heap                   |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
| Arm dynamic launch  |                        |                   |           |
+---------------------+------------------------+-------------------+-----------+
| TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
| platform            | ACPI DRTM table        |                   |           |
+---------------------+------------------------+-------------------+-----------+

In future, there may be more formats to come, like tcg-cel-tlv,
tcg-cel-json and others.

Note that one profile may be allicable to multiple formats.

Makes some sense?
