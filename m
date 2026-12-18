Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594366;
	b=uMZ84gLlcDb6TjMwJqAR+s+9TN+RN2HOW+Tz5lKEV17/TlovVQ1z5hmzy0Wo8R1Qldyk
	 AneU2tFouriNll4FgD/lVU6aO02+t/x2yRIHQ1ftoxnD/WoBn7NE2bfgBGMZk15QUm8mZ
	 T0mJwi2vzRdLDkMKYbCwOaxFWvG0pQbWMDJmqNl/myVlAmbLELPJJgBQLyyJLprWVFaGE
	 aUtY9ETiioOjD1h86iW6FdTQqCxEHjbCs54Ids4B4IKyS4RI94/0uEH7cobXZOJxj/TVv
	 EQmzskqhMkHxE4X6+yEgrar8COgVaeP/URGP3ghAW2iHIf5mRGKjBjvJKXuP76OCetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
	b=cCNqRSR+hXK/HnDdkx+lhAd66cFjjUCef+lzRsUNCG0z5nTEfJV6nNY5tyFscGOk1jII
	 UHe7XMerqJab540UPfLC9rh4O2cZgX2zjcRIzXubE3GwsOHfY7HzEmsvDvgpqXtgCjwR/
	 mebOczEXgRkJldz/1qrnyCOq1H7N7UMOvmOVkWy07Xe7s4/6oJhiNSjplo1LshkHEfTXE
	 zGYCd/bm4mpAHnbcZfQXQqfpzq4JbQdCTp45CBajkIy0nMPJ9FWzy11i3ZJXRDrw5SGy3
	 LoMM3sh42jTMAEeNc5as1yQj+JSpqFts9uA+ky7KLqSQKD91VMesRtv8Vjhp1/zNh2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7BC606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7BC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b507dc8215so2315017b3.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594365; x=1798199165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=fsPS6DYZSi8mQWnx5FHv+bDT7UYyktZKOQWHwSpFlz4i72hmW/kVI6Cx3kFj4GTbR/
         ZefxEi46SdGtCb+2Am1zGFAx+Ji2Ac6i/lKzAduQl+YuCKjp+TvvM4uvgVaqCROsYkSQ
         GfVsfzj8C+TpmZYGvjzC/U3uLeuQT9fyahkdghHh/KXi0y2kjEGPizzLMgrgt+3ZUfVu
         yiGRSia6hcww4qh0qtehgddWFfdF/CXxhlve21QsxcoMwJ6RtFr1ewM/Z31zAGnukf/F
         wVJqnVGp8oU0odxT9ci7W496Ec7bDGFnrze4318BeK+mACkDzK2kKipwmcGg0n93LBH2
         wudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594365; x=1798199165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=NLXb9Ai2au1DY9iyWcdCKunAmlAhxclBMd1T0vBRKky87YyO5O06009VW++2Hgmb2s
         dZMExUHdOHpraprTfHjdyOH+2bgu5w1vFNHkPYrxilafhmojEbZg5kHyP/mrqXCoL4+2
         LbreJ/WVXqGFvdq3l3q8HrwTn1BbMM/x86iOn8MZ+UWVsX/LsfLpuNwyep9/lecxtqT9
         39Q+sFDSsuJnGlqDrAXBOkZgH79v/ICfq+GkRxz+3GWZ1Z4ocijdpM3v1x+JF/qJ/J3u
         WHnI6Abm4QPk0//mUJNGArWDNoSSyqKB/k6OFdwuiSYRU4hGFo8jyyjUyQXbr5Mt9OL0
         sxig==
X-Forwarded-Encrypted: i=1; AL+hErHPz1NzQWYEjgguai7zu1hzYqACRmPrZMZzTKmjx2nA5h5YfBH9TC+CKhgXKaHSIHtvYb6JdQ7mfu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGanfuibNJdMFLQ5O9wyZkYfyDLmE0TjySKGJMJI3X6PAG6yy0
	Rnh7QYG8VmeMEK/VrtAOtbXgCEv0GA4xLrQk/QYSE3OgFk5HSEkH09W6
X-Gm-Gg: AZFdTZcTfzUFXqer8rxRurgnAIle3NE3s8YZeeHb6jVHizegWhCATtE8LAoeZMagsVc
	WToSoexdnmtUWYw9sWY1bYL3lRNwnGVv7Jon4AOj/rkRWGyZu5xK+nAM7+Xqm/m9IEre/4vOiMw
	IrXfMFOZUVFiNT91aOZuczaix5Fdq04R8bsjXPFQi+0Y++IvfB5xyk2Q1DBHFUZ4ZS/QutKMYXI
	5Z8PYkeURwLoLm+yVD8qT3q86n+9m8d3XtvVn4uu2I9R69DPi9sZ0Lb3GuZukCfAl06t0UnnI+B
	fZ6/g+63qCmORHQx25xJYTjQ0D7oE+rMfhHXNkxO59K1RKcJBj5Pt/WE/yHiyPSQWw261vB/Wsr
	T54ZZql8WrteLjs5w2ESe4EB/4YOj8OfpTFVTrYix7Qah+fVfWOzRtOMsK8fN98xIbtLHDalwDO
	cGFR59OHa96SDZoXBbCVcIIXsqTrVpc9s3of3P3jPIJkrrkvUI5/tBhQCekAW/904pED/f6wfKn
	crp6uoGUw5eN7SqlxiWV2kjrbE6fUkrOcmhDeSZ6AQkqKvInqk/9JKeHFOP+ST8O+U7GJs2N/7L
	XRBoOgCk2L7GF5nUECON/8rVsdmS2iG0kr1d9tNMia8vz2mbWz7k/emQCQ==
X-Received: by 2002:a05:690c:78e:b0:8b0:f116:122c with SMTP id 00721157ae682-8b7f3ae89d4mr7454157b3.8.1797594364928;
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm27465667b3.4.2026.12.18.03.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Message-ID: <b6678338-15b7-4eef-9b7a-f3a8d5f52bf7@gmail.com>
Date: Fri, 18 Dec 2026 06:46:03 -0500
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
Subject: Re: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 

