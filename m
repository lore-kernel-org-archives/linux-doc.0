Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802907;
	b=wL72MkEnvt4GaKGzb0GAR/EtfBwTjaC8zXEAln6GbjGvv0T0w4675oD33dmH41AFbU6q
	 Dn8OYFAANBoeEUTMSDlnD4Khi2rNwQ/kmPg1Y36kCYcaLgYtRyUT+q26itPK45S8hV2rX
	 zDrNLMd2wH9JQoiEqrSTbjc4vK2wJwI12HHKDGQ3ElC/q3LDPiYLG3m9qRh7WhXyRiPJv
	 mS165vOeClgeh+UBi7F7a6UCJRwoFeTRskMlmoc7zH6MEdh3Pd7VCLrRp8Ugjr3Qzl4lE
	 f5mSc6/et4kGHaEw2LNw+A4UK+cSfo4kcJpWb9xOTT7Wps1moFgAhDla3EO/KnpaBGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
	b=fPgIWTn9+efVdqQHYd5aDhu9vFhShknlYb7nsrGMaDuPvu3XUMr+xARkO6qqGf5fia/z
	 e6jkydvW5RXn3cbc5IAmtqonB+cxoxwQhT5QcA2f4qJqKmpx2d6A1RJEvQ6v24LPkXlcr
	 4b4CJzaKpKuR5j0XupadZJwc4TnKha/1ADIr0a3tUMLp/cCKEc4qU5drTGs9kdy20vrcs
	 xF+WVTspcEBn5LD9zyqbtq6la75xxUl3FawtOCcE4mC65cXWUvkNp87TzJamCJguLjM86
	 i4NRL+OYzXdgvAkjX0Qgodlt8tXcJCSIRQnyk9Yol62wNej3Hgcx4NGZDly/7Kdxm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E72F606A684
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E72F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so16734005e9.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802906; x=1798407706; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=TMUED2mx0UiF0JfDCQBYAXhQqKEL7WRToRMCXolO7a7pyPJwgzqatCMSsVDGjT5qED
         U4pGRhG7q4xLZ8zttw25HuEDewN6FuXQNOLlo/dvxvhYjy1k7kw6GoHl9GL1Zv2kje/g
         +VcrWgwrRtKw5dE1NNE1g/ac7FkIzuxC+G/KI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802906; x=1798407706;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=VfAWoSm9J0xvZZfCcUIXctUhF7TLpUbYC1KrRlkO4+/pq+Kk9Q7lDcQCozBZZUy5cl
         jYoBKKF+KtpJM4ndGO8qTFIUWARJ18hkxMUfvpj1c7BXoajst4MAJevrDYfMIphtiSNh
         anstmvh45c0mX5Rkgv1JuZXXloGGFulw2EA6H/NhDCdkp1dtSMDwM4F2P+nLPg1RBR99
         mgUGDy3TUHBbd3DU76tjXvGQOLDTvSCMykJ1mCYEnCJEx8UBMPN6L7zwPUAumbA3cget
         oQnwintxdp9KvbaC6DO51LP86pETm3p9qH57dI3FW9xvdcPPnFvTwx80P1UgetMr4PU7
         DnXQ==
X-Forwarded-Encrypted: i=1; AL+hErH1h6se4D4UooqiWeMnQUUAB1KUaO3OA/POY8gxLiYwkSU/fTz8/wPi1T1aNskAQbFFEku/MftnCSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF51dSkA3xhoilqSKpYWMtco/dDielYjL9qlEZn7RLgid/6+ukq
	OYgHNwa2ts5EvJRnIyyYkCaEllstQyGIX70PETbz7PZ9sQrOQKdAVlM9apLE57eIm6Q=
X-Gm-Gg: AZFdTZdy9ZMgVFMx4kTuqOkKRxCmKzpreZFg5T85Xk5cUk0JlRuIRYBUuq4/5MMM812
	V3Y5W9jAH10lm2XSnf6+Z+RKlxGLmIsKligspnfpYnUYRQB9kcdVAFH1w0mVp7DgYKIO7QZnBDO
	UJTYPTvnh+aRtFelHXDi9CNOeGjRdGA1/wNqepYvOds6t9yvO7MMZmbzxRPA04+8opKurC78IqI
	NtEeYBWvyLCN8WZXiZWv0Glj/wIcdAmhJW4G+grcTv4RVAPpYcbixwXuFJnJIO+kQdcuAhdcmb7
	lF6f/CY87NoDSpynQiQ8YuKOSm9lYQUQfTjkD/T5eeqZSYAOUYBuM2cAHEYRxsTFZZUimzOEPMx
	6vZnvTfP77cmPYSo5tIlNanJADouODYbmFCViLB4KvRyZ7WA7VnsYbmIe7dqP+39sQ0vHaZUnho
	jWnvVPiTIjEpbPRaJyTgsjcS37LIEO+VUYgX8Xw2vYVkP4KH7ol2j8NGmP5El77XSwoattiQv+a
	naoYitf4QAzSA0Ct3t7lLnWIyOmZ7HFCMCKcxOw+6Yp+P3eFc6+s2SWLY0PwPXaCxQWbtFZMN4d
	gSEh5Piot2aTnFBQynVMgq7HZdHAbnZmezrzMpqFm9kyIed+D4FsSMAxvCn5M01ZVbCmAfYCRpL
	GJJbGTbcoaJV5H2WgL8zz6UM/W7p4W7d2fQhXghzW+kp6fTK0NpaItQnb0zHmE9tc8ajoEKus2W
	lESAxaR3JPG5G2ECGiMDtKhsq5tuNYxd9X/gBAxyz2J9Z2bYYu41SWplgVzMQFD2IJ4i10hnAsM
	iR3IE+3DnDkOcPXdSpwMjR0xjaGEzkhCR6zAmBy39M=
X-Received: by 2002:a05:600c:1f8d:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdb25815ebmr85091835e9.12.1797802905847;
        Sun, 20 Dec 2026 13:41:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm151924375e9.1.2026.12.20.13.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:43 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:41 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLlYZSTkfbe_Ws@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <179722196802.970686.8301377917650347244.b4-review@b4>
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
In-Reply-To: <179722196802.970686.8301377917650347244.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I would also prefer /sys/kernel/liveupdate/

Sure, v3 will have the files under /sys/kernel/liveupdate/incoming/ instead
of on the device. That also lets sessions/ and files/ be directories inside
incoming/ as Mike suggested which is nice.

>When you send the new version addressing Mike's comments, please also
>use the new live update mailing list: liveupdate@lists.linux.dev.

Will do :-)

Thanks!

Chris
