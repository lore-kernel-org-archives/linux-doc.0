Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254581;
	b=d42+w1F4OLuqIR/+xuElRPgHPPAy8g2H73uJW/I+3ko8RcvDoIM8W3i0YWMsJlQgIB+e
	 +CTN1koRVUxFA7xGeYbtQyopTPIGvSNvzF0SwevIDz0SituY9iGzJ9+Z7X6NnLN69G+0W
	 8PsM/Wg9eavLRlAGPYnaGf067O/RjtxulXxIimuMQzF7KoyqZvoZaPHeS3pljsT6awlRf
	 JTmagJEluDgtDWZv5a2+u+OvCgOv08tTA62IMOVjNI2t3VDujbJQm4MDd5H0+2+fh0kh5
	 EBCa/yzEzPFfhetzub8niYjVOWxdnpbdlQqL0Ho2v+nQbOJVYc6Tub12GWbNSKGtSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
	b=zpYBPb/RhlEKaXGzZHleVn8FHo8/HZxQb+x7K9r76EaADbcyEpIlKroBeVCajxNeBG2H
	 cMgZ0XWOVsFgFVPLe32ocbo5Ua8dOqXf9lyL7u8fZPimIQHDFoGJX7Ktjw8IBBbavWkH0
	 kDeVe16XYSBMIRh18wjmEzz12cZ0oJf3CGBZLnbbcNXGb3/Na1/2Bgf0QxIQSeBnU316c
	 CNEGvQfuZ9jVPI6AMprh31wPqYoxnsv5xn8mC7aiVaOAt8JZODfBN2vQEZXR5XL5Xwr6f
	 ZhHs0eL4UtmWtSkvGztlZQOtI9TVgfQmNDy6nJRU777kTVzv6DTN0Wcd72pa/44J7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz;
	arc=none smtp.remote-ip=209.85.128.193
Received: from mail-yw1-f193.google.com (mail-yw1-f193.google.com [209.85.128.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AE1606A32E
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AE1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz
Received: by mail-yw1-f193.google.com with SMTP id 00721157ae682-8b4d07494b0so107647b3.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 05:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254580; x=1797859380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=OEXGUTQzSPSKBpzPyCkgiPxV+/MRZKEzWwvfQ6QxxclW/5LlD7ubTb/6M/pzpORo/+
         yiQChjNhsVSQ0Tjv7lONGYvVAXnZGy7oQUym3emIGFZxF6n8ghKvOrftGzoKY0SG5Pvo
         oK/g0ebkte0K3qj2WTIGk0GXy8E3DbXopVXuYHkVq522PWPE1J2KfeN6lQm2GNZbHnR4
         wR7zBbgyFQCJ0ilh1xsbiqtTdHqIRoRvKgYEL2ZUgGyMzj8CSMNKnigb2bqIkfEC3vOM
         mjDBW6SI52DFXfyivT8VbS5GiCRvIMDthkchcXme2YfV8J5FgoZ6LRFrXQjrHOma8m4J
         MhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254580; x=1797859380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=JCTZY0lx6Z1rfUAKgcfQ3h589y/9sJZupnWvwqGY+PSYxZOcF66Wqc4yf5E959FG/o
         W00OBRz29Q2VkmSbLMRZXMleTks/8ZwgPqngzN4RnKwIcTWlEWiEhdHLhmt7mXjPJID7
         I5aX1ACnb/y4zfLFS36j0Ex6kFLlKfl/UFmZgNTxs1yim1Jl3H/jGq/sGe34vp951dhd
         8V1UYTlRFRqTFF7SHpCaA4CzpCKQfNZyCxRpMQLb/qpyoGDjS7ly9neppy+3enKQiK9C
         aBa07T8JIAnjFV/IP6oNml9ZUsL+l1oh09BYX8kpUf8GX/rCD8UYu3IlUJrq1xkhAcwy
         JsTw==
X-Forwarded-Encrypted: i=1; AL+hErEijuhUe4aiOClJw6FqEKEJP4Op8vzvDKWCiLAW/bE52+YaTuHoLEygio4byKWwKj/SmnGKNpPiBWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRSrI+m8PUbs1aw8wUJxgZuJrwpW97G2/BA4qnv6LO5bvV/CAJ
	D9eiQyFrTHkvCEa7Od94TPsEc8Lgf1NSnUaiAKpIE93jIFis0KM/6Mpd
X-Gm-Gg: AZFdTZccHkkyIG6er+yc8GS0VwHtRgpSu8jFHW1sSaiRBEQ459vdimvmiO0xg7UuAES
	DOwk3aOddvOxLv9zIPK75Vmr8J/Pf5K6jnYjp+Ulqgbjx8NVQ0kfI+13tYN1A2jXUrrSCrjT4zm
	DNby90TYFQ2GA2drpwxngzgiR609mTvckcLMggbeQdR0Xr/MjHiDS0EjB9TPH2BFgzzSIOBr5PM
	2IIT+AEIcBBI+yDkgP0X8UEfvOwv7CyPr/ddPI7/s2gQtRqdlSOFqXErtsC6H7f9Zoz6u8QJrA5
	v+U8/VlMUXKKtW3gYgT+vCHPKI8z5GttcGzDMY85coIufXSEsywfoiWubFBnpzzMwxV9SJuiuIe
	/3FN+uq9zd2rPQKOsxMGEGz53/vyGNeYbgRhOjAkbtNBmjZAGF77WqWMZWuTZ9PxufCUAuaW+u1
	vMiby6J83KmBIIL43q9zOQB/NHSIo4iZoqf19I0GAiO7QiGQR9D6yJkhZo1w2YOBgLf/llV8zJ4
	MMAIrxrsxJ4k9ltZmP28r16BcxRViMTHlcowGG/BsOQKS4T5+unePguMVVAIpwfyPmnpRt740R0
	aLsL3ymr7I1qfSEGAqxeP0+tlxuxCM/Sfo/t
X-Received: by 2002:a05:690c:4983:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b76f34a42amr32289867b3.15.1797254580429;
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b811ffasm25310257b3.16.2026.12.14.05.22.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Message-ID: <0590a2a4-eb7e-43db-a04c-3530e4ee1d20@gmail.com>
Date: Mon, 14 Dec 2026 08:22:59 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
 <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
 <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 07:57, Hannes Reinecke wrote:

> Yeah, that's the problem with the dhchap keys; host and target
> implementations have different lifetimes. For the host implementation
> the current model of using (and updating) keys by reference works
> nicely, but for the target implementation it doesn't:
> We can't update the per-controller keys, we can only update the
> host keys from which all controllers derive their keys.
> The only chance we have to get to the per-controller keys on the
> target side is via debugfs, and I'm not sure if we should do that
> for normal operations.
> So if have no good way of invalidating the generated keys for the
> target implementation, and we either risk of invalidating keys
> while they are still in use or not invalidate the generated keys,
> causing issues when lookup up these keys.

Hannes,

Thanks. For the host, please keep this model in v9: a reconnect
after "keyctl update" must use the new secret. If v9 adds a copy per
controller on the host, please take the copy at the start of each
authentication, not once at connect.

In my use case the storage side is a storage array with its own
NVMe stack, not necessarily nvmet. So the nvmet side is your call.

Regards,
Martin

> 
> Hmm. But maybe we can make the generated keys _not_ show up during
> lookup (ie disable the SEARCH attribute), then we can leave them
> as they are and wait for the last reference to drop.
> 
> Let me check.
> 
> Cheers,
> 
> Hannes

