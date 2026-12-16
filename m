Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432698;
	b=CdOl0u6Zw5AxeG6330WVaiI/mET+LlwPmqqVrF92c6U8so3T2h3Hy1KSANuE+h6EZ7w9
	 OYowDZShkltppZdLKd4/pi05fjdFxodW8rW5dkkKYUN7JfaGWgqyQFIRd3imBO4LNvPV7
	 rfcEDFfDVvPBZVr+n5gqXJ47dJcetbXB4wJQByMCXNCHwwx0BpJ7P6EpUyduMnIYZahvM
	 NUxxeUciT58rg9t03d7/4YD3W1ohuyJSnXYPwIT/6T83Ib76grUUllmVycIpBY/Zc4a2j
	 Ay8llMTe8GmSQUWkwZHlTAhKJYvlVfNR4uPkpYnZct4mX4gNYzIhmzcarS6IUQOr9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
	b=r/RdxV1nL+8wDVxubL9HxZ1CL2Pt4N1/B64ioiNzz1UMLaeFIf3Y0FOXnfy4v+pRKn4W
	 1douQS00QKBPYV8ROOe0b7juI8ZQrQP0C96xP1Dbz52EaQ+g2mJJknsInCaLoZodrf62w
	 /fBOHbys4DBhM+SS4Rg4U/+OAX4yovK7tx0+lqpXFPkfrk2DU+D056Y7rqKdnmxElsSb3
	 Ep+JBR5orhwZ/pixqHlZ939wBd7TNbohAEqXUcsNZLSNWlOFujmkbNJkzlICOALWMH0TX
	 F55cffZ2OEYzpZJEFojPK0YfFn5tzvohsRY73giTFRN0LQbzLQVEYGV0fMP/GU9bOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tUxFN/KL";
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CEC606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUxFN/KL
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94c6de10494so93085885a.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432697; x=1798037497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=tUxFN/KLJ4wUzyEEgmEahf/8VJysWVLY97G6KUCu5hwNwifQ9cU3ab+hM8Qk0wdkg2
         XeTD8YSn5pwgj/8IgwuxsrVje6saQqabdfLC+Q3NceT68CdtuqgFMMEdHeyoZFAwqJhK
         QzxIPh4pDg/2g+4gMBEAZNgrGKMZ4+v1MLH9+GLZM0aKDWQ9F8vQ72nnYxcMW/apj6CY
         ZPC8hygXokZkV52sw6tx4dMmqx8x9qe+wo1NQvC3j36c9ONCMzv6CXlp/cNjfpH966Gc
         9iBT4mJkOVFfPUsDRyKFZmtwRdhIo2ELUqMaCsOOPa1sS8CvoGd8tmKagzRDbKB1UkXj
         mwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432697; x=1798037497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=zu31/CCWDOSvtTkXaV05Cn81qG/Gk/T5Lo7iiSULd6wFN10pHsuLGBpPWjGwwIrE+n
         gDrO+aEXUoJpn6cBo/J44XbHfJ1685fFCsURyHej7af7rxb7VrpLCeusHiVBo4qJZ4D+
         E3QYEEZqy8NpFABVrhlPSG+0AzQ0XSE/1bBY6SexCEUuL/kx534deF5TN0IuI7f/rC8I
         bCK7ZVa2Trc4JrVAmhbDMIWinTrNje1nyKFW0wmCBvLemxe7sLYYdKSSxV9OmsHBcXUb
         NRIqdYEN5gIX6JnWREBs5HFpE7uNv5P6Hyt/gAauuWfUnMrzfJIGOzPJgVR2d6c7n8a2
         ScRw==
X-Forwarded-Encrypted: i=1; AL+hErG8jfkx6VnqGefVLvVpXLYoTWoAAVa/bnLsbJEzCC0+o1lvkS17rz+5+oEYCxNwGejmKNWRh7Ye1Es=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8m/e6N784EJDima/VJ47ZcGTsZ8Ry8Q25ateDyWudjYFx8DyK
	SvFLTAf7VRBIKR6dxxWhphsGkWXnAkidABP/VWBhxDQm0+p5uZTPAkos
X-Gm-Gg: AZFdTZc5ZYytsw5TRs36YyZTxx4PFh2ppv1ZaN89BjDM0FNoj4Eo7fd6Clr2UlPFwAR
	q2MGGwuTcCqDOiFrz54+kCa6dWpJScEeUvrrNfWoFX35H1PB1iN4UnhqYE8B9oY+NDweXAi0VrN
	NcbtVufrh82C3MMSmnusA046xkEcWrLqAjdJV+WWDRDQNPizQxJ3f8Y2jfZjccLYLHQyv27S7Vf
	56tuU8LCG7vV7qeSIE+CfuYDFdcw804LPkhiCeyCsgnT+pOd47d8dnaPgE7hZOdEl066j4zYrlv
	J2UjFe7J4TKv/dyYppV/1YKV57aeO9/QrmOmLn2TgIXX8B3Tm/KHUQq4nQNxELU3Qw/1QGtPGzv
	X/Ntq//ub9zv1n+zzq5g8J0XHpJcdjCGWxbMk53p3U7U8olHy4ZdBR2njq30tTuiioZpuARm8qq
	J9OD2Eh8lXb3b/gNgOv93aCX4LLYK+GzNOaDPF02zww6+VvsASWenEcjP6Fzd6D4LMBxo9Vha/y
	Wm/sxShYEMBrdboNwPA2YXu6q+PeGreipRFGTnLSx+hpopfPtW40HnenCaMAFe1VRubY6l+hrJw
	gLdUs4pzqsmA5MJ+rLCB+s4aRUBNBF6nOBG7L/g/8kPLGr4B9aUWmdZAvFblPY/CsHXeTgQOuDc
	Sreo=
X-Received: by 2002:a05:620a:28c7:b0:94c:96cb:96e1 with SMTP id af79cd13be357-94d45a26bb2mr526565585a.10.1797432697459;
        Wed, 16 Dec 2026 06:51:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm195324785a.22.2026.12.16.06.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:51:36 -0800 (PST)
Message-ID: <828e1a80-ef34-4575-9649-8527101c683f@gmail.com>
Date: Wed, 16 Dec 2026 09:51:35 -0500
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
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.

Looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
