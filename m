Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447621;
	b=qjZVxu/XcAXeSwiGtoAwopFE/RPrTp/Ew2KqL8SZ7PH6Ou8RGyuhD6nAV3OqBv0WzALR
	 lVl0kCB/skwuwESrBPMPLW+kNlu7fPN5R+4Y3CZN3/SyHW/U0i2K9uKR4MhTI2CtMTgTc
	 VVelGc+Ncw5f2htFwZYEQS+Voz8NZ8lpghbKQoumw/P5Cku1HxNqLxxPW2U9DwxYpXtiU
	 7dPrLrO7aONWSsPrOfNjOp6fB9GwYyJbkKs1XBHdDmjdkl4qryE+hj5tYxA7LEB6UVATI
	 +W2Of8Ev44x0d3RZgiITJ0rpd0U2gd2T4pHg0NEpL9GRi4EVhbz9zUvb5ntrZSTPMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
	b=hS+9dwCzMj4QjifPFMZvv3tm/dd1wpQ2NT32+20nKghZLs+595nhJ4xtpRPskpFMGjkT
	 gk3TgKq+AOQHw1yeLmQdNI4nnTc2P9St4Nw8U0tXKT00oZv0EMOMF2MYAV5dcC3eymoLK
	 XItYJqj1ffGEENVUHMqIEJ4/tB6O8OX6LSRkAuBQrni1ZtxN1wZqmOtqGAbYJT0kP2pHk
	 vnMf0R/X1wBDtAX7OMTtDc2OHbhtCd0b+WzfXsd5aA5yP3lc8jRRsI5I0VxCs2R6VVFkf
	 Evg2Dzm5VP7jx9QMejANs6lGjRdBAsuUQ3EFr/F0q9Xt9f9NoIrphDK9nrg0qFB6lgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58;
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184C5606A320
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 19:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923e770686bso9410736d6.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447616; x=1798052416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=kvwwyg58gwdtYw2lC3OGc8d4Eg6cRZ1Gwp+2E3M2wHLIugsL7G21myLHgr8BXqWg27
         PdAN70C9toMXfzDLjdHkGh9Arjwl8kn7bxj+10vBVeuICs1UfzT+cGzAo+cbUeOk0i/t
         qNvY1D5P81YNL1e70kxKaaTnp4u1P+5kFfd0OMbnV8Q1QZeU37PCtLdhujt1k6ZML9ey
         FEq3Sy2NsDGK5Nr0+lEsiGW5guWnxJzailHeiF8am/1ZSi56GPvXfiUDluA8/OSDOv79
         Cxvw34xmp0S62ZKqj6sNF94EtHmiVGYpZJwJ71syQdnFjXgcSX3gkW5HbGfhz6281Qet
         Svmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447616; x=1798052416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=cWpkhH4cp9T96A7C1OXb5QvhseNvX4r62SXCshPaApXiQn2UGIiHvpKNkLeH7Ooc/u
         WCC/hOzQFr9j0f9nbd77kH5vYSEuc91EBEA/odd2FE1I7NJBHQWYeNF3jiIHmi93c7ij
         Sp4F9iKF3rrdccenbu88ZOAIJKlpFOQCPO3U0esMiUZwer4+tqmHZxAWfOTvDqSySWqO
         uOCjfemM+DbRg6JoFUNI47TMa5ab/EnA735EpvSJHELm6Hfsr4RR14jS8T6SCo2KOoGv
         nZAG4nQ0+oPBQpbInUetd97FC3XJr3jXLMRypMXVZHrfclS+TUPulvjjI/DrL6NwGZt+
         dU1Q==
X-Forwarded-Encrypted: i=1; AL+hErGNLZ2age9qU2jngtrgiph3yJJQI9PWmYXijuVHPCyh31uQp+5eIEpRWm8DxIoCaJw17KE6yx71xoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLIH1pCQSnlSTc0tobQr+ljZ8U1hIDKhDxYhZcTNbIN0fd289P
	dfu0ylDSTjX9vqVnJ+kaD61btmhVsZdQQ8sRofDiQd/09PjtVjcDIHfZ
X-Gm-Gg: AZFdTZf8yFF+XajnT6w5laYnyVlOYrka/JPKBeNO/Po2Q+3MCY3aZc6N79P6t02HatF
	MChMGzMn1FPzCXI6vhxhOJnpDiaVB15+mDsin3gU8Wxy1e7wI0ks4By8b4aUSw96D4Sx0GqRrbg
	Jj3E3HdRGbGLy55L75Gd3wlOGmq96EkAkE37Jaq6EK9rDd6RdyxhWhjsxeCv+GKPHUVGwUetUPx
	suhOiSNFGn3KaN9df9pZsNEig0wofl9IfwuzlS5E1uaPD9Cf9rx3QvzP66OWleLGPAO5IW7k9x0
	7Yrr/tFPPUqj7eUNE4bQTcdLmsU5XHDQafQjPdWk18xPJShKBmbxxnhIeB6Tu5fb3OuwhNCZfHO
	C/aXFPnGQrc9iAgH83OB+CCRw4b5SmDd5i0u9l1/knecM4UYlXEsb1EU/wzztO90TjpzKMuRYV2
	lLmagwrGhtKYglgC3w/zYdUeWk23jm8jIQuMpbwSjPemXXtTD5kQiPFjX4mUiJaB4lXcBjbPunF
	AV2c87Pyps+Ct9MlK39XaKy+peKCDFIatETNhmQy0pWVuXfQbyEfX/Jeol+HlgPdHLc5KGB2mvg
	PRRVsR1h/SPC0neGNMmGFeO+qwbVhk8vflUuoE7RWOzQlyAOVfWLsIJbbbgamY2qhCx/NmZQDpr
	jpA==
X-Received: by 2002:a05:6214:dc6:b0:924:4a58:456a with SMTP id 6a1803df08f44-9244a58458dmr5443566d6.39.1797447615550;
        Wed, 16 Dec 2026 11:00:15 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841f84sm24463936d6.33.2026.12.16.11.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:00:14 -0800 (PST)
Message-ID: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
Date: Wed, 16 Dec 2026 14:00:13 -0500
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
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 13:46, Jarkko Sakkinen wrote:
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.

Some background on where the keys come from today. nvme-cli has a
daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
them from a KMS (over KMIP) or from systemd credentials. A systemd
credential can be bound to the TPM, including a PCR policy.

The plaintext is in user space for a short time in both cases. With your
proposal, nvme-keysd could load an encrypted blob instead, and only the
kernel would see the plaintext. That would help for locally stored keys.
With a KMS, the secret arrives in user space anyway.

I think this can be a follow-up: another way to create a dhchap key,
while the NVMe code still finds the key by its serial. Hannes, do you
agree?

Martin

