Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432578;
	b=pejHqYISjMrVC3c9UQ23vaeK7evHkasF5DMBnRN5JMuNK09W5z/4Ve9hrMTyCNkL7peF
	 8LIKfg2JjEK/RSlsJDq4UaAvqLy864tjQFJ2oRgSQ0eL9+enKO3ewE0WWwRWdoihX3GAG
	 G2m7BlgtT++CCl+20EYZ+BlNaAMl9j+kT04LcZ385FeWDhIAQBdlNMwVhhc2KCy8dDEhL
	 N6GGLu8tADC+T8slzQkxzaYwk9Tym/JHdNJuZZQUuiQeNoemLeh5eVK3WHoNHOfjDvPLa
	 Sv+dIaywq4G/ArU8b36OYvJptMK6Vo1P1bVrEXzOT/WwCH54P2aNplM7GOuzKaBnQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
	b=byG4nSKIlZEUSC08IKHBL0PxwSwEKJk+iwGWlADzm6tYAx5dPFd8Kw75/+WZJ64kDCQW
	 7FPz6b7NO5V4TPACQk6G1Q1Qwt6RJ5wUMLx4JBe/Ay/IKhr5fQTMotJWThMgCiG9iWdcw
	 sekm80IB9THam58JaoeVlcBpKmEKKLRFZblVX1wQvO+NxUlPPTuu4RrA5R2ddChJvdcWP
	 lIh7zkVy1M+N5VhhguSYr0vgE1PEEii2I21mcTBbc2xtdGdTLL0v9A2qjAfn8GUfpmqpo
	 c9Q9+sUuxqyJhiudgn0ivRr7wuYBnMdqqyMpsTg2VMryU4rB7ELvr2vylvjrmHNk/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/62NxDX";
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA64606A322
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/62NxDX
Received: by mail-qk2-f2.google.com with SMTP id d75a77b69052e-55dca649a63so10698071cf.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432577; x=1798037377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=d/62NxDXsGAS2ihgpwkJsd19RLVGGHHsEAl02XyNXv53pRwbGWNW34nZJnQPkWE4UT
         kTFw1J1yhlAeJ5384fi9TpVueCtyZWozPgKM5yleCggpgGYg9z/ImpstrIZYDTCF3WkF
         rpjKf9snAxAdj/T5B8VCB2G/6oo57DRZckpvKn+LxFxTlA/cHF/zhyepgUSll1aEbWsq
         CLHBKOTvSieV5r3sy6q2gFt0JDd6/TgkvA6s38lApday2WQjXOk1SinyGaPK5230/AaN
         576itnmNxQtYhogBT/ktF1vVlfpPGrX1yB4NBrn84QxPASLuaWMvcvGvcfORBigSsePu
         pIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432577; x=1798037377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=VpnM1/vDR4psJI3QdrhN7Pe3hKBgrm3xBI3eCH3d29fahE2sguCCaQS3tVdhdZ3DgL
         +ugPlyEom4EFCl29LPjF/vvIkqnx+Ptq0wzFZO/XUfLj7B5xGqQZQUxm4/HKTvtCBt8u
         lwWca9H5IRBJD/AAJ6U57OHvzS2Z2hfRrFDhVjT1dFJlTyw5tYnvGqsLI+7fQ1GmvOzT
         1GfwMLx5z0iMaCr/lpWBQ6VsEHxhSZmAnp/nyBkRwexWEEPLBlESf7wu5/ukgZk8/B0E
         cJ7Wjlr9k35vhDK5G4h9rtFgZ/6qx6zX+PCin86FYzaM9RSum2PQjgTh8I567cVXQnUm
         xjVQ==
X-Forwarded-Encrypted: i=1; AL+hErGYKo5iAhr50HKNILnHyNAB0nu45nIkPYI5X9Vsr1IsakTAspkwvDg2krIW8Lcoerf/iMsJKc0HHwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq66WaxQq5RyICo35GEMMNVRrRsN7mm2T8boiqCYNMUxfLT6vs
	+Yth9n3OtLLOsv7ho88zAq8pqTPjLB7rK6Z3mtEsVDcrX59yOCFAgdCy
X-Gm-Gg: AZFdTZcpj6MmZfjL+bGh6VHblNNp4b3cpQkUCIqh4hWtXhO3oG62ZE2oTPt6umiuKQM
	RVzoVwkrP/VsR1Yf/lINRU5AkKMPq+8oH3q6cmlbz14kOWjrcQ1plT7L/iBXkyRzO8cQCx7ZgC/
	gDbdfsbWEbGA27Xn8t4pNjKgJhiKjJgZh8N9RyWqEgbAhzHaVtPxtozPc8nsunaaWHsOwZ3dep1
	Qr7A3Q+j//NjwsoGaCxvMyODJtYO9i9ATg29FcvcGscHHrOCfdO1onuSmUteqq0DYAbKAVoOpnK
	FuEIMeIRJmjSNnI8yCHLIWrgMQprSWwqK1/vB7EKz1jn1yBrk6HUAmk7VG1a93sv4nFoR8N7gBI
	vTA/EYs5uvQ7+P+Wnwx5FyovIzo1ro2XisKOsHR1rhPjTjVVi+qOuS/2p5cXyd1abvE8LaAGFlT
	j1KYFDU/sASTYgYBwfdREGYIS+sqD1m7FVTF8zcRAK6kM4zhvMVgD8SVs80jmZok0oNR8fl/5/p
	bHwfYHxb2g/YkRt4puM4CPQs00fzlFKkuGVqpMxTnCMKlyQUzk2piZeumPtSMxwcZM1XNJO049+
	K2nE4OdlIVsuWLice8YBfFVlaTboAcNQdduNOnGiTeFyByqX9qeSIx4CJQ==
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr54118761cf.28.1797432577022;
        Wed, 16 Dec 2026 06:49:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm20550361cf.5.2026.12.16.06.49.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:49:36 -0800 (PST)
Message-ID: <88fbfe02-9089-4bc4-a811-cb62c9cdcbc4@gmail.com>
Date: Wed, 16 Dec 2026 09:49:35 -0500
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
Subject: Re: [PATCH v9 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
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
 <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as argument on the command line as
> raw data.

Nit: this is a function argument, not the command line.

Otherwise looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
