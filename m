Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293011;
	b=cejUv9OFHRhKe/Oix9tflYmueb00toRTu8ZSp+Xzc73HC/zjrH0PcJU1bRSeP8on9mt2
	 9MNzOYskzkfQfWv2NHvpVpbZ0Sl3vO2Nkun4ynprwKlzgKU0k2AXT5YTvE9MxLxrSfbvC
	 kMS/m9+5qb6rNezeHLrYS7iSYif2bFIhVhiPzfzjbHYWw9OmEY/C1teLEldW9UXDLua+/
	 Cbqkt8U9xHcGHwTeOn2ixQIb7sSWCGMHMnrpMIOCcUt49AzC3ml+lg5kMQ/ta6w4tks9B
	 Uyy2MLFsA3BAsqXNfkPD/lDYbt9XKqyHbze8zuOhPbGsWKxqpvOi2UtgJihbWnqZLdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8HlKEd8UezWrLzc2Sk73uiuOIPvLocHOQarr9+PQKeg=;
	b=KGbRET3Cdo2BmoTSDQ40y5OCXtrKa8c/SDsjZnDIKb3GIltpZlxYBxEBfghk76cfZbkW
	 ZKi5/0k/aU9CPq4fmR7XizhB79rWemeHN9WgRpcE1eMsFh8w6ODKrR3wmDAieMYEl/jD0
	 Ivo1hF5KEgVkDBzRvRQV42WdVTL+XNCPzOewRciijeAeojiGbXOaJhwwsFOAp0JuURASS
	 f8ju90Y3wXtYVxUDyLwVsRMKD20zFWVpbw80egGtjktL7blmp+kuzh0e1ZD2vlexJUWAf
	 TkomreZQO/gLcIEHnIVzsNS4DPBa10513XM8a7++NocRVq1MX5pOStJ3jag0RMnR9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=kdznI+mZ;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C69606A330
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 10:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C69606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=kdznI+mZ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so9596437e87.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 02:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796293009; x=1796897809; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HlKEd8UezWrLzc2Sk73uiuOIPvLocHOQarr9+PQKeg=;
        b=kdznI+mZQgUUsHMykx43ioJjMZQl3a8gBv930WyLX3EGO7GWP04Iwa/WUKRbbg1Rfy
         0eZTj5SrXnmq8BPC0Xz4uYxyLTLskzA8EpEhytIsvS0xNg5845qmRC7NKq6GQ3WCZKGz
         4jHC1TuXqFn3WeF6UI8u2Fjr9eAXS6lpWXPnibJ18RjSvqeAEvTdUG7rQ4rWl+EXdR6o
         eIae1mC6x1jpA7ZaB+HvV2GGTOCq2+aN8HitaVqFKrCvtpffZJHj1C9LbYyHNUiYuCMo
         +QQmzSQmGRQIEWR3Ed8K0r7apapzLiPZMC1KXmYRAO0jczZDb6adn8CpCk2UIwDi7RUL
         J88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293009; x=1796897809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HlKEd8UezWrLzc2Sk73uiuOIPvLocHOQarr9+PQKeg=;
        b=MbUrv3J8N1RA1kdnGCn59WnvJcjeGsl8ZiGcmgbi2Doc5iT9wLfPHeARhG3fRHavBb
         eQyKCRaauInJ+3vpzIofZk8niPLPg5drYhI0ynd6Se7Tukp5jBm8fP1NxfCB66GpgttG
         1+GJdWu36Cj9cvQxyyeOEeoxM3pgM870CFcGhgU4QYBkAb05ILyjtw5lPewmwgaD/E75
         T9RfyXuRViJ8toDb/3dj2JPxkW0AuooRIFlX0REI+C3KPyE3urVC5tW0RUIoeElwyjDm
         zUkkxpIGphx8UeG4qoND0obISzscWY4Hq+6nKpsGEs//Ax4VD2SAaP93UAvCUnhEfOZH
         KKmw==
X-Forwarded-Encrypted: i=1; AL+hErGbRf5Eeaq1Slo/LL2hczh3TlCPT5/17VgGl4z5YhrdqrSoMY7mmLpO2iINnrITaA+nI8vr/TXGXlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pHc2is8xW88VTtDhZAae05OZECGw9uGHt5BNqItxTS/B8JsTd
	WyAqvOfafJSQu2C0yq9M+Sb+cVvn2BVf+GFdoEdZRXTQjeaKYm6INJpeor9IdY2TfBY=
X-Gm-Gg: AZFdTZdKUOvS7vb8Z+aUFm2A05W/0ctlte09D6UNTrbtuXwOHT1XUGsfUgXeqTm83VP
	Agzg64FMOtfKUWKxlJ+gD5xlzmzh7NeZV8fPMnikOHRKbtA5jLiLarNHoITHP9xt1/b81ck/BA3
	bSK4x7HxRMZ2QiFQclfGdKBugQVItl6wHpjrVPVaYBmbBra6BpLEyxb31PHV+XulOwQrrcaTC5k
	Pavl8ny9yDtP9APSKcDu3DqK38Obs07/lNrYRG+BtsAUYm4kIkiczpulwPvK1h9bynr63qLnBwL
	e2O/k4lpN++AW2kFfzGkbp0gqUclPB/D5LKeGvrZCXfBfb7TTHF/oadq2JQADmkCh5YjUwzZkAO
	Jw5lrVrgXvL/JselG1tE5V0wx4YV+FezsivLFmyoblXHQdaAcmICunlIGvTKISG3jLhbzQWBu+e
	oujlMzl//FJRasP87WrNPlxdFJR1/5cvJ4A6Kmn3mtXBVFPtU/Sk2pTHB35T0qNMRdakwXFApxA
	ZT33aGGL6LguODO90q5hUpmWA+rgtgsBzPLeAI9YmQU7zYW2KddmBji0XIF8G9ZMXsU1uzClDM1
	zVOEgUBV+Mczz68kOj0zBmQhGq7ucz3T3QO4i3iGZAcjKw6y8X547fbWqdRG
X-Received: by 2002:a05:6512:401b:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c3384de3cfmr7489346e87.61.1796293008530;
        Thu, 03 Dec 2026 02:16:48 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0176fcsm10252573e87.34.2026.12.03.02.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:16:48 -0800 (PST)
Date: Thu, 3 Dec 2026 11:16:43 +0100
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
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <axE8zBsGqfXQjBtA@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <179573913907.519186.16798649738277789303.b4-review@b4>
 <aw2B8Bz6hClyrtUY@FV6GYCPJ69>
 <20261130203738.GC114472@nvidia.com>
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
In-Reply-To: <20261130203738.GC114472@nvidia.com>

Mon, Nov 30, 2026 at 09:37:38PM +0100, jgg@nvidia.com wrote:
>On Mon, Nov 30, 2026 at 03:19:54PM +0100, Jiri Pirko wrote:
>
>> After IMA is work will be posted, I'll look at finding the instance
>> through the class device instead, so there is one ID and no limit on the
>> endpoints of a parent.
>
>Yeah that makes more sense and more broadly we should have some string
>based way to identify the ROT for IMA to use, somehow. I don't know
>what that will look like but it can come in a later series.

For IMA, I have following identification in mind for now:

kernel parameter:

  ima_attestation=<family>:<mr-name>
  ima_attestation=<bus>/<dev>:<mr-name>

The device is named either by a family of its chain, or by the bus
and name of its parent device; the "/" tells the two apart. Exactly one
device has to match.

<mr-name> is what follows the last ":". It is either the name mr-get
lists for the MR, or the alias "ima_default", which stands for the
MR the provider marks as the one for IMA. The MR has to be
extendable.

Examples for a TDX guest, whose MRs are mrtd and rtmr0 to rtmr3:

  ima_attestation=ctlv-attestation-tdx:rtmr2
  ima_attestation=ctlv-attestation-tdx:ima_default
  ima_attestation=misc/tdx_guest:rtmr2

A device whose parent is a PCI function, and any attestation device
on a machine that has only one:

  ima_attestation=pci/0000:00:01.0:rtmr2
  ima_attestation=ctlv-attestation:ima_default

MR names are unique on a device, contain no ":", and do not depend
on the order in which a provider lists its MRs, so rtmr2 is RTMR2 on
every TDX guest.
