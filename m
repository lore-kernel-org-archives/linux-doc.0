Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622224;
	b=VqSLwaAVHUXMdBF2bjcJMibMuu6cwzq7eqejVo7WSdqxTcUQ4iWZMqkwRscSTPug+g6u
	 3prIL8jrke2eukRCDNF/eglSWMRe2LcyubwgG06tDsKKTDjJ42+VyI26HRnIdGpsctVRp
	 O/YphUAtUcmNzEnbrzeGEcBQsEIXDvi+3/SvQ/8EBN0rxJZ/U3lXn6VCT/oOMqZriEyNc
	 bGdHybTXKRef1di/UTx0UOQh9BIBN7+oBy0TJG3FO4xcJryMcRFWmEmYuTXIUlvMJIm+C
	 brqy4Bxla6N7r5dFZqLAt0KpSbcYY5Ykwo23SqkfBa1PQTG8ME615MIV+J6sO3oxmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=CZVjv24stllEite+HX5uzpRDYA1P9i8dT3tlmSYEIaEQlUDprEU5yv0QDhdggHUiXtJM
	 wORICDND7tfjAgeEVUxcwkrFb29t2W7LlRqdOMLUoaddPzVE9gdbX5fSniucUCj71jQF2
	 2bk46qP9JxBNMzbSYtcHs1Vsfq0KFq+jsS/r62ECUwuTeDi8XGsvA2Covp2GsO6lqCrgJ
	 ID6wqsOWikLzVIfxVw9pVOUzWbVf2ifxMqeDQvvOOjeyGD271Zs9LUm6hZq7YDgXJWwy1
	 2eP+C6sM+MXcK3z8Y1gP69I98Y0PlSCdXni60M/bzO5RUuSF6b9pCji1CEsKQJBXTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC3606A689
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACC3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-84--Js0rwzRNjigOTfPNJJafQ-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: -Js0rwzRNjigOTfPNJJafQ-1
X-Mimecast-MFC-AGG-ID: -Js0rwzRNjigOTfPNJJafQ_1798622220
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce412136b8dso4492175a12.2
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622220; x=1799227020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=rsxOTa69PBS+t4NPAqb+4/ThLehv7JShPyx97jKqpq4lIDcefggrfgitDsuKtyYmMV
         Yo/JQ2ilNSTG/CkwhAxEnmlS4CK/G6LMQ8TT0GeGIYCIMUPiYeZ9ua7tTzcB+PRgSVMd
         tCzHHIrvQgC+J9TKsUeK8g7eQ2VrK0TSwXMwQ8QeDLnVtR+5FPXhYKeY3hTOZCpZLojZ
         kB2jlL596Sy30xEMHWCRCG/+EinTt6DOIVL+Rgtn0lEq+fCobtNrf3Ty3/5JcABd6rvB
         ZqubcmIzb7PMfLPdG6+m1tOsnu1479+L7UwgmdKH8xv1kLKxWAwGTRskQiEK3i9RrTeH
         cxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=kORHtBztkD6czC6+QiuOXV1Xa0Pbhfs76gKXrBjXyZyig9GZkxzNDmrlq2iVUPy70I
         18IM8tRdTx4425f9tQ22cHCCz/zU3d3tK1eVF7EY0ct1GDk3l9WJoNUvc9xC9u5Kf6dz
         HbGW49pF7EZ1HCUTtzQ6lxg4ssA7ORTwdXWCqBByJOgEPilwWkXjfiNkyqlRfAlCSQRR
         HKtF0fynxjvezPrO0TkUT7oBd76Rbtb8i9nDepGa8ZGCkcIJK82X+oqY+jZj4MV/GF5n
         iEa1lxATpIfPEQ+EyEohsqGcb625/CnIbUKJQhs9FNq8GXzSQUQ2G9r6UAPNr3ke6ig8
         3n+A==
X-Forwarded-Encrypted: i=1; AL+hErF0zhwTJbd5kzXW3WvToO0p2cpBRuLzw1HpCnYBGlkLfzzQJSnyK8y0eZoYZ4ttsaCf0XiI1gYRBMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo71gOZW0PVUHbCDzyI6BlztDSInfe0cVc2QXMIS4PFMwy3vZM
	HXHD0eVanVSbCEC6DZLzi0p7xZMU8eqyAxSwuoeaRjPZuQtlCZSOmbGHPuqpGoXQijnEEU5+Hcp
	Fk7buOki3hQzD94+FjW5NtPSHSaDCzFvH1OP4gzM0siDr9CwkwyrGoAK0f74Y5A==
X-Gm-Gg: AZFdTZePRG3V63QZyeqZ6VHaVKICfSWpOjlbEi9/IwbtptWdzMetg0ynnoM7VeM74Y2
	ohdc1tT5x3L+SfzFQLyRCStyIj/O0YP/+tERgU/yIU77S89ZfknoeVz9sT9jWCtLd/YYKGMBd6B
	N6PJ2Adq2BRczDqEI1QZGM4GgMc6eW+IjAEV+d1ohxYEVYbqVaWactLl/4OBiiuoVromcgmga+5
	IjlNo+ZhqHDCB1jtJujLOfh1absCs/Hh44Om9cZd8D+vUCBpLMDKjI3YAtO4gomg8HzahmtLDRv
	U+iQAbeNAg5Am2ioyAvEoIXkObHOu1X0/bw8brKKBh/2y3romCLSe5kZC8oTHL06KrrgEsJCQGH
	dpDBsify10zGi3jcAzfM4Ansn6Q5n/vY/4B2ShmQ/a3Ty+AQZZQh89JVH3qqJUqboVoYcA/0oDb
	4z4bBSqnWNUkUy6clZ/HwpXmP0fDGRamLu7Q01mGkWyClHWi2f8h2wq7I=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352691b3a.47.1798622219729;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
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
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya

