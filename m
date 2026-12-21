Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845322;
	b=sjTJCS4wTUE/bjUaPt2y6aS5EtC5hfj/ALg/EMdGoLdE7jRp+MnlOK+pCD/mydp+Rj28
	 NeNnWJChz9Xm4L46tZgr2PeYScRHNQfDgrkPvEvLwnZDF2LsQFl6nQTRhlEs0t5yVITzK
	 H0Sfe27fvB7lXk2gExnm3eD3J85hNePihVVXictsgiYnXnMt3f/y/6o7mz3l6V9kd30gk
	 kLhVhp67wubhjDionh7D9u/y7Mtxb0NwwXGadcAZxr+/rD2LEw5ikv2Xb68sipZM184j2
	 ahdTlKDGGiCnNy9uY/YGjbj1R4ZCWhaf5j9+gj+BFpxQdshwKU7bsKG5t4yULG1b1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845322;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=1Rk31gUSQdHVESmw/3zNjv2BE8hGQJRjhUVKkmjUHxE=;
	b=gtXrJg0mTXWe0VHheyt/2RivgNIPqmlgzAg25YQLgo+FZv6IRKkgTK0WGAQ6U35m4r5m
	 lTpVZne2Y/Crmi20GZxGoYsyYOwZ6Wn8EE35lkqdLROwmdlisWQMpnPJLSdqnHmvHSEIt
	 0gBqbTH/zuWM8ZhPwHcvOU1BQAfL8h14jjiOuUaKLF/bm4vG/BCDN8O2FTxehcMijXyzE
	 Vrb0XdlEsihGEeCJ8MO8AeReISvJl2H2uLlPiu0MZlRwMLcHTaRmmANdmR3o0V8n2BzSV
	 nM8P6s07x77WSTLCdW+qdqjz8aiHhKwuDHMzcfIqXL6yP287+z6cDFjxfHpGFwjO5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CSOavcqI;
	arc=none smtp.remote-ip=62.149.156.87
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268C8606A33B
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 09:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268C8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CSOavcqI
Received: from [192.168.0.184] ([151.47.140.245])
	by Aruba SMTP with ESMTPSA
	id fZh1xFdna2DgZfZh1xJyIJ; Mon, 21 Dec 2026 10:28:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797845313; bh=PhjkEGKUK/JFZRo36HF+Q2CpfWyxIr2tkgfjmLNa8Q4=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=CSOavcqIOScAjtCGc+QRhwNdihXbXo9drj59jctY0ph0zKtZIKrZnxdW4ijmMsLsW
	 /GytSTa4tHYa+CkV+hwNRduxi7JuG0jck0gUUOgQ8Fup75ypjNBrgj5GJNj49vrIA2
	 zhjMqRyE0N6M18phTo+MoiDCARqymaEkMMralVfhYVooLQ0lixygEVN8EFXHCVoOAC
	 6mO70ASITSJz6T1ZgXrhiUDEr8lWptsSVmXxx9OB/sGPBvMDlZEMJADEmswqFTDXJD
	 wR5LnwEsHIFKWpuu/C0Zot991xXLcbab2dh9qk1yvgnzPTilsw+Fg6up1iO6c9pWTj
	 xpIiD+6PSBcvA==
Message-ID: <d1d3cb39-2b06-40c2-806e-149b27501a2f@enneenne.com>
Date: Mon, 21 Dec 2026 10:28:30 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfCYVniLSZUQc5tK2t/bCHY2e6Ab49eM1GUrZiqIxMhIDwRUx5yItjlteRWFHAjS54ZfoNDwJr8ue3ysUPsWQ2bwyIbqL5xMPCj9FiFDYmjhbXIz+6qu+
 gnkFDpo8mtGIbLkkKcJIyHeF4T9zyW68H4yEpS8cQom9k9zraHHPl/4aLodoTV/7yYmYH2ouqqgSWmBta82S0uunLvP4W1TUasFMsk3p2tChaQqCLpoy9p49
 +HuLTat4Cu/Qi/BTlYVOpunjXNTgJD9q59giNaz2CFw+0oJn4afpOvLDtmVloMyop8W1ah9QQlwuWoyvt09Q+xIOTzO8LUcFwHypBNwE1EyiTV2YVoRyn9TL
 ZqrEHO603D8R27l8mEAEQKXobM8loy2dGFk8DVsNQPCeyL0Km+H7pqhA1bkMAQooP7fiYKjq9PjIWqjqz+ducBa2uD7SjasJwU2GE3Yd2GXNhLj/Q/hDPO9z
 IaDbGrrdSNav3ljsH9b0nLNM0q5TSoUOCTk8sPc5yjmQeS9oXY9ltO4N6Ore9tbbjbmeGdOt9GN+FVwW7Bvvo1aDkV+mAHkp0lXdYhZgQntObplgodcyJAFD
 6KetOvUTB09mc9k3lTrbBnGt

On 02/12/2026 18:21, KhaiWenTan wrote:
> Patches 1-2 prepare the existing generator code:
> 
>  - Patch 1 serializes the PPS generator sysfs callbacks with source
>    removal using the existing info lock, rejects opens and reports a
>    hangup after removal, and cleans up when cdev_device_add() fails.
> 
>  - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocked
>    section, since the timer callback takes the same lock, and serializes
>    enable, disable and removal with a mutex.

1/4 and 2/4 look like fixes to the existing generator, independent of
capture support: wouldn't it be better to send them as a separate
series, ahead of this one, maybe with Cc: stable?

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
