Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291753;
	b=SNZ/zxdJqVfOxTtDEwn7e2KEI3ot3TsCfIW0A5GjjH09jfhEdbviH5jRkTaCVVbfZsu6
	 xmOtRn6anWf8prghF3cKkQxUZ34SkrXHgetPvOcZ0h7MVEvqzm8zOH4yFdXc13NesXSaq
	 O3gmcTdxqNoakGIAaA5il8VxSx+ZPf194N1hf1Os6DSpPf0TX3J6za0qIl4EkDzUBGKwL
	 tZe6YNKE5OS+W2ovhgpknq+kMSJGfR7wSvp01KAKKtDlWvGczyq39zbEeZ1hUnXKRgWYQ
	 N2c3cgSguTFKQWdW6EgxEbNPnqreU+6p7gbnUR6btjax0mAccYu43p0/CuVdMjVWFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
	b=Or9gxMvoBAB+DFgsbI6i7RLX3waYbXzJF5DwVsmf0I7w0i1NTyCZj3U+BvnhosSpYpmu
	 DPCVPT6WjUpznDai6574gcG+SwOw8SrC1Ul0wsz/XTuVDePV+i3MyjrR4FIZAJvWG40j6
	 QfoemrPdASXkkcDdBHUYuuSTOSAl1HhW5PzTJhrtfUksi4bYQBGx6B7SYYFWXy6F8Le2q
	 YHiXimgxBHCjyBJLN3P2ecLakPKCG6FbJie9gqyoETR0qIQx1hjXJyDqt32wvgDqXmgvV
	 d4oZo5pWlI8BA0bENyQ+yL9RDatWaMiUdz5facH9EtjOSKEEduuiHT63/eodZ0+vRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0750606A32F
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 09:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0750606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so8133401f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 01:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291751; x=1796896551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=ouHog2lbXJYRXIcUv2prirNWkJMLYN7T/Ydb67cq/6YQndAr1pQMZ0zCrwC9zZm1x+
         YW7w6t6TikOvkkUtR8SSVVLvK35tadKSVnx5ck6p+EKRFcto25Q70YmYcIOW/xaQpcI0
         hLHI+pcObpn+U9IsCZSp8NoG6k+wLvWIw+0UhRcRfKOs6rujb4uH8CHWGGgMBO4P/b93
         x1hzc0K5ZAm7CJlH8VtQTK9FOeN/LPBz2jez7FUt2vvRpQ4xjajg171SlH1QO0dPpe/S
         5F0pD+raa1frlTT28qQXseSZ7yc+zmlW+4Ief8gPTGmhKE6+fnSoqS9M4DwWuvouR3PB
         5HOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291751; x=1796896551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=BjKqTk0X1bJ7XdEgcYmfPhwH2juuZ8l/+7fssD1uYq0WhdxDEs0diy0rNQZdStXZVJ
         j9MYcKtIR8DUG/7HjQmDICl1AdFpYRKiOS6yN7ABHV8srNVU2Od57Flqqqb+40EEnvii
         H6bl55OM1CyFo+zec4WoI5Hz+GTXUgi04xfRyLN35S0xTbdKJWdIC+ZUL/AvCSzUFiK8
         1Ec74Mz3QwtNR5At8177k45imkGOX8B/Tb7IFDtggJedwGCj7RvNtWAN7E3o0i2lXJ9m
         SgwKurfa3FEmHjExCQSpqVGx1qCOE+Pxo24QrBQr4hktI5LIgB6IS2Llrecz3nBRozlE
         +4MA==
X-Forwarded-Encrypted: i=1; AL+hErGSJjTt7qbtrYuUU1UgznU7h5aDMIRSC8QqHHjOE1GsR6POzFPPfdmg/m2oxS9eu6n1LDIa7eA80dA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fw8PzKhMNEuOHMY2WYsoJTW71m/8FyrzNupwOsmRstz/UoFCL
	zSq8J4I5xuRDu7dkd1khUW4dds0xKVKaYwbux5h7SW+/PPFUZRs+gdWtiQSTqEcK7Jg=
X-Gm-Gg: AZFdTZdD51eZLwGaEohKVcIGupBXmj0LBiIIDHue7qFIxUH+sy8OEMGl84Q31yMklHE
	TB6G/2SIZjOeFR4IkzWWa69M/bUSrqrIpqyhLrYJeuZpHzplJEHcRlMd8BjAcJL5x/MKedcK/bt
	2MgDZgqpUs/yrfaGkOpHrCcveIJGq1q54ppDd3QZNwUm9185sBTe3AY5UGTLzIuelaWCE8sSK+F
	CgBYH9yqqkGYdWjQq99O2NbVd4Ab0aopWRqWGkYIxmV/yEOOvRiFi+Kzo17m/hqZhKOuu7q4lgz
	apWGmYdzpBipsRkf363R3Gl/DY+NSn4pyU0lt2ZOuEFGLvk7KrmB0qRFrJPMN7NznCmaRIygRBB
	IicLZcUemliC5AuI0SjDAWXkd3quWCicQ014duixPlvO5Zqql+pktPpXO+1EcRUNinm+TEhcQoi
	7sVJzeR9l2sZm+OXDfoV0MPrC/2aXC7W3vFI+8lyjWesCGg5bF9QYycIXgX7/JdWDkwiIaeE3ca
	TyAiOYnepEM+XbyvznzYi8pCx8IIR0aH3wbF5MSmiDnuvU3X9zOTJIih9yILBtmO8fH1fD1/Myj
	GnUq7X1OfbZgHtcdG+381cdnK2jCqWvZx160fHg=
X-Received: by 2002:a05:6000:220a:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4abb4b84c8amr81099475f8f.41.1796291750816;
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm84856908f8f.58.2026.12.03.01.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Date: Thu, 3 Dec 2026 10:55:46 +0100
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axE8PdRhtkdYjn4B@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?
>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?
>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

Yeah, I was thinking about marking the "extension" somehow as well. I
just didn't find any need other than making it obvious to the reader,
which may be enough reason at the end :)
Will think about that.
