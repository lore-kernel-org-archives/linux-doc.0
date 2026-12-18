Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594540;
	b=j2itEBBK38of7Ew8+Xx5tZrbNq1FSXNK6skJ3Y+3vFgnVHXzgKFaC702ZIC3RXGCzA/k
	 GSUYKHmSum0a0OjhuRWEB5GcUDOB9I4GVo+8sopuZXhQbBn5aheHdLcReNqsUiCxO7WJP
	 pw2iLHEBD6nAKkxMT1r05dR/V1Vt47PkZofSxfZJVo/Ku4PG4EnEstxf7p/LJEoKxYUss
	 l4CjnW6wGzvCpJZq/cucIz7Z71EyMmmKz8zfWnWmOmQf8me04yzr0naRIx8xsPQzjCnr2
	 7imLLyaolAdKEdZWxl6RgP9vDKQLvJFMWtVxTveVbByQgjtZLlDgeqXUAs5k2IaJ39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r+6KM2JeLILFgqksGiXzHzAaOIdKdfEJy2g9Hu8nBsw=;
	b=vCKI4Aa7o/T3ikYsN9Gpwmv7yMcKaJjJUgTWTneY41PlG8cF5IADz9UNZFyMPu6clEXw
	 g7RtSO5Z9SuGbtJHz7vnJu5TkEsRphEvN/E65lIHxuRA85OUUBQX+r8y9YXv7+fXO0RSh
	 hYK9DsDIXuK+TL5I00RTQYWMbPlINdXxC6+LRRlBbt15zBbvoInRizUG0zU4/mzN7HQtk
	 o0Xnu65+u8loFUUC5YNMKzj3EaOXMd2EkEHLYv2vdbtaWFp3atj3tHKmJmxnXr2znr18Y
	 Heg5YBIa/22FqRQRYOlP1CE+6YmW3zF0rqpVvjgzYrUp8ROVuUlS9eciXlW2y8xguFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMvyAvEs;
	arc=none smtp.remote-ip=209.85.128.196
Received: from mail-yw1-f196.google.com (mail-yw1-f196.google.com [209.85.128.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE422606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE422606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMvyAvEs
Received: by mail-yw1-f196.google.com with SMTP id 00721157ae682-8b51871c5c4so4319557b3.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 03:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594539; x=1798199339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+6KM2JeLILFgqksGiXzHzAaOIdKdfEJy2g9Hu8nBsw=;
        b=NMvyAvEsLn+8q6DYHUaCoFE1ColWov8iy0t4pYfwyE78m2DhUfoqpMjJ7XcJJ37xKU
         W4rZiCRMRtKhsqq2A78sRCNnwHXICo5yveq4V5YUBzh1XMMDZrtu2WCTiQ+ln5Ow2frf
         /7ZQGPGoQ1Vcim0HshTnUYGx1Oi72eNZ8yb0wd5T1g1SzUDUTtvQ3n36p3vCv71hkk9G
         xnlMTBLm52H2Z9M0i4ibTV9AgQkF4LuOQMQLAqfuho30SO5Wktxr3OX/dlWMAUu9ULgt
         s+vxS5Ha/ujp1n6pAnKP1oEQ0Ngq8umsjzsZW4QxoSDBxI9PqI8TglPQx5GzKQxUUla+
         LU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594539; x=1798199339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+6KM2JeLILFgqksGiXzHzAaOIdKdfEJy2g9Hu8nBsw=;
        b=a7MVz6l5d22KdrCSPytPDLw6W8c5eMKX+DYBRq6cFFW+Te1+F1nV5Ps6zOp/YpEUCB
         O22MwLBzmVYbFZJ3uppKkVznHpacCDnPliBRgCpf2iQ41nLW9uKP1gZvwEw0gIdDMHI3
         0UjNhlMbSQLTr9AivpkQF9gNgAhxmA5vBkpc0FDXeOJlWeJlLMrthhlXvcC78Hm0Yhlz
         aJ/psF9Zn9NsFIu1bR5YXHlIjwVuJ/wAC/lFeHDdpG4M9I/HpIp7flU7C1vjjkjOxYdT
         xGvANJYXsCMySYTt+w/yqBacH6KdDlnAYmK03feXuXaU/dDXRnCpPiufFntkYSTDdK8n
         ms+g==
X-Forwarded-Encrypted: i=1; AL+hErG6yO6kIaYhplAfGH2DS+7s6jUKGPQXQ5Mz+6wO5PykQ3VE1x7PeUIczi2mrNwbCcZdXXcikw0Ks9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/0LT2yJSjU7L7TEmexXNG5TCiV0hkbG2JoPKjuC0RKUWGUTDk
	XVDnTV5VREDdF7UZjwBqaHXryxqfqwozQZ6iN32uknI/pJrJ080EbzGzLVEbKiQINdk=
X-Gm-Gg: AZFdTZcsPUSWj/fSYhdJ4z5inVcvJFzS8Gg5M0gOPPBIjPGzkV10g2fjSXoKF5JofH0
	pENjopWYppVwnsz+tfQW8C6Vr+4nnVWke0kehxniQuq/AmXPmbCHRAWIXoFpsn7gbVOXYhzSsQf
	tJPxoLdGWIsln6oKEJnmnzeWRgiWK2xhma8L5tDlc0zs5PaPffyrftRqE3QpK6Db7qRx8ikVkAR
	TK+XrEoH20Pnrk8VgmifBAA7sZEqIh4M9Oo9OKDYquCd3msn2Z4b3ZHCUN36a8knGyoZprmYrRX
	itqu313QK8O4osRxyGPB0+2tKBut5JsOynVNvN+REctB0dxo5i7gUxtQDtJvs5H1y/xMOkD3c1z
	UdCrcXjT0Ig/Ol/aCcfPKgDJQ1b/7ACTAf72v9bST4irBI6BNxwYZwhp5xWVFtriJ8GbHb30ehF
	pLPV17WRvi1W5tmzLanF3IGkiFgQMQWbkcNHvQd9t2uz6PG2U4c+a6mRXCu4cEUCctv39vD4UTl
	8pW8G1SUhHZ9rhM23Ul/UbQ2RQrlVg3rQWpp2HfsnjD2okylJb9UZJQIb14LmN1OKqfMh+TtDYM
	tY23peUCF1b+Uy9l9HDa9f1fh7j8QEXGlV8gsX7jn3sQti9wtBXfAtV12nzr6o7XJe4bqFXS+Hg
	RWg==
X-Received: by 2002:a05:690c:e0c:b0:8b3:4b5d:b29e with SMTP id 00721157ae682-8b7ce8aa072mr24124247b3.25.1797594538886;
        Fri, 18 Dec 2026 03:48:58 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a844d523sm53285177b3.21.2026.12.18.03.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:48:58 -0800 (PST)
Message-ID: <043bbdec-3052-4825-bff7-aec94b666392@gmail.com>
Date: Fri, 18 Dec 2026 06:48:57 -0500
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
Subject: Re: [PATCH v10 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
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
 <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> Instead of passing around the raw key parse the key data
> when writing to the configfs attributes and just get a reference
> to that key when creating a controller.
> When a new key is written into the configfs interfaces the old
> key gets invalidated such that it'll be cleared out by garbage collection
> once the last reference is dropped.
> As this was the last user of nvme_auth_extract_key() drop the
> now unused function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/auth.c     |  23 ------
>  drivers/nvme/target/auth.c     | 155 ++++++++++++++++++++---------------------
>  drivers/nvme/target/configfs.c |  54 ++++++++++----
>  drivers/nvme/target/nvmet.h    |   9 +--
>  include/linux/nvme-auth.h      |   1 -
>  5 files changed, 119 insertions(+), 123 deletions(-)
> 
> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 5e2bed728d848dd2a81eebd00cee13a505b98ba1..5cc4f04b0783a455befd38310b15d302cd0728de 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c
> @@ -140,29 +140,6 @@ size_t nvme_auth_hmac_hash_len(u8 hmac_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
>  
> -/**
> - * nvme_auth_extract_key - extract the DH-HMAC-CHAP key
> - *
> - * @secret: key data
> - * @secret_len: length of @secret
> - *
> - * Extracts a dhchap key from @secret.
> - *
> - * Returns the dhchap key or an error pointer on failure.
> - */
> -struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
> -{
> -	struct key *key;
> -
> -	key = nvme_dhchap_psk_create(secret, secret_len);
> -	if (!IS_ERR(key)) {
> -		pr_debug("generated dhchap key %s\n",
> -			 key->description);
> -	}
> -	return key;
> -}
> -EXPORT_SYMBOL_GPL(nvme_auth_extract_key);
> -
>  /*
>   * Start computing an HMAC value, given the algorithm ID and raw key.
>   *
> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6457ad2adfa0f8fa7f018bc02520747475f15b38..6339ac3731cede2acd6efd13787cddce5f301e08 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -19,53 +19,62 @@
>  
>  #include "nvmet.h"
>  
> +static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
> +				 struct key *new_key)
> +{
> +	struct key *old_key = NULL;
> +
> +	if (set_ctrl) {
> +		if (host->dhchap_ctrl_key) {
> +			old_key = host->dhchap_ctrl_key;
> +			if (key_serial(old_key) == key_serial(new_key))
> +				return;
> +		}
> +		host->dhchap_ctrl_key = key_get(new_key);
> +	} else {
> +		if (host->dhchap_key) {
> +			old_key = host->dhchap_key;
> +			if (key_serial(old_key) == key_serial(new_key))
> +				return;
> +		}
> +		host->dhchap_key = key_get(new_key);
> +	}
> +	if (old_key) {
> +		pr_debug("%s: invalidated %s key %08x\n", __func__,
> +			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
> +		key_invalidate(old_key);
> +		key_put(old_key);
> +	}
> +}
> +
> +void nvmet_auth_clear_key(struct nvmet_host *host)
> +{
> +	nvmet_auth_update_key(host, false, NULL);
> +	nvmet_auth_update_key(host, true, NULL);
> +}
> +
>  int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>  		       bool set_ctrl)
>  {
> -	unsigned char key_hash;
> -	char *dhchap_secret;
> -	int offset = 0;
> +	struct key *key;
> +	size_t len;
>  
> -	if (!strlen(secret)) {
> +	if (!secret || !strlen(secret)) {
>  		down_write(&nvmet_config_sem);
> -		if (set_ctrl) {
> -			kfree(host->dhchap_ctrl_secret);
> -			host->dhchap_ctrl_secret = NULL;
> -			host->dhchap_ctrl_key_hash = 0;
> -			host->dhchap_ctrl_key_offset = 0;
> -		} else {
> -			kfree(host->dhchap_secret);
> -			host->dhchap_secret = NULL;
> -			host->dhchap_key_hash = 0;
> -			host->dhchap_key_offset = 0;
> -		}
> +		nvmet_auth_update_key(host, set_ctrl, NULL);
>  		up_write(&nvmet_config_sem);
>  		return 0;
>  	}
> -	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
> -	    !offset)
> -		return -EINVAL;
> -	if (key_hash > 3) {
> -		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
> -			 key_hash);
> -		return -EINVAL;
> +	len = strcspn(secret, "\n");
> +	key = nvme_dhchap_psk_create(secret, len);
> +	if (IS_ERR(key)) {
> +		pr_debug("%s: invalid key specification\n", __func__);
> +		return PTR_ERR(key);
>  	}
> -	dhchap_secret = kstrdup(secret, GFP_KERNEL);
> -	if (!dhchap_secret)
> -		return -ENOMEM;
>  	down_write(&nvmet_config_sem);
> -	if (set_ctrl) {
> -		kfree(host->dhchap_ctrl_secret);
> -		host->dhchap_ctrl_secret = strim(dhchap_secret);
> -		host->dhchap_ctrl_key_hash = key_hash;
> -		host->dhchap_ctrl_key_offset = offset;
> -	} else {
> -		kfree(host->dhchap_secret);
> -		host->dhchap_secret = strim(dhchap_secret);
> -		host->dhchap_key_hash = key_hash;
> -		host->dhchap_key_offset = offset;
> -	}
> +	nvmet_auth_update_key(host, set_ctrl, key);
>  	up_write(&nvmet_config_sem);
> +	key_put(key);
>  	return 0;
>  }
>  
> @@ -151,9 +160,6 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>  	struct nvmet_host_link *p;
>  	struct nvmet_host *host = NULL;
>  	struct key *host_key, *ctrl_key = NULL;
> -#ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
> -	u8 host_hash, ctrl_hash;
> -#endif
>  
>  	down_read(&nvmet_config_sem);
>  	if (nvmet_is_disc_subsys(ctrl->subsys))
> @@ -186,59 +192,48 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>  		goto out_unlock;
>  	}
>  
> -	if (!host->dhchap_secret) {
> +	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
>  		goto out_unlock;
>  	}
> -
> -	host_key = nvme_auth_extract_key(host->dhchap_secret,
> -					 strlen(host->dhchap_secret));
> -	if (IS_ERR(host_key)) {
> +	host_key = key_get(host->dhchap_key);
> +	down_read(&host_key->sem);
> +	ret = nvme_dhchap_validate_key(host_key);
> +	up_read(&host_key->sem);
> +	if (ret) {
> +		pr_warn("host key %08x invalid\n",
> +			key_serial(host->dhchap_key));
> +		key_put(host_key);
>  		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
>  		goto out_unlock;
>  	}
> -	if (host->dhchap_ctrl_secret) {
> -		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret,
> -						 strlen(host->dhchap_ctrl_secret));
> -		if (IS_ERR(ctrl_key)) {
> -			if (host_key) {
> -				key_invalidate(host_key);
> -				key_put(host_key);
> -			}
> +	if (host->dhchap_ctrl_key) {
> +		ctrl_key = key_get(host->dhchap_ctrl_key);
> +		down_read(&ctrl_key->sem);
> +		ret = nvme_dhchap_validate_key(ctrl_key);
> +		up_read(&ctrl_key->sem);
> +		if (ret) {
> +			pr_warn("ctrl key %08x invalid\n",
> +				key_serial(host->dhchap_ctrl_key));
> +			key_put(host_key);
> +			key_put(ctrl_key);
>  			ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
>  			goto out_unlock;
>  		}
>  	}
> -	if (ctrl->host_key) {
> -		key_invalidate(ctrl->host_key);
> -		key_put(ctrl->host_key);
> -	}
> +	key_put(ctrl->host_key);
>  	ctrl->host_key = host_key;
> -	if (ctrl->ctrl_key) {
> -		key_invalidate(ctrl->ctrl_key);
> -		key_put(ctrl->ctrl_key);
> -	}
> +	key_put(ctrl->ctrl_key);
>  	ctrl->ctrl_key = ctrl_key;
>  	ctrl->shash_id = host->dhchap_hash_id;
>  #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
> -	if (ctrl->host_key) {
> -		down_read(&ctrl->host_key->sem);
> -		host_hash = nvme_dhchap_psk_hash(ctrl->host_key);
> -		pr_debug("%s: using hash %s key %u\n", __func__,
> -			 host_hash > 0 ?
> -			 nvme_auth_hmac_name(host_hash) : "none",
> -			 key_serial(ctrl->host_key));
> -		up_read(&ctrl->host_key->sem);
> -	}
> -	if (ctrl->ctrl_key) {
> -		down_read(&ctrl->ctrl_key->sem);
> -		ctrl_hash = nvme_dhchap_psk_hash(ctrl->ctrl_key);
> -		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
> -			 ctrl_hash > 0 ?
> -			 nvme_auth_hmac_name(ctrl_hash) : "none",
> +	pr_debug("%s: using dhchap hash %s key %08x\n", __func__,
> +		 nvme_auth_hmac_name(ctrl->shash_id),
> +		 key_serial(ctrl->host_key));
> +	if (ctrl->ctrl_key)
> +		pr_debug("%s: using dhchap ctrl hash %s key %08x\n", __func__,
> +			 nvme_auth_hmac_name(ctrl->shash_id),
>  			 key_serial(ctrl->ctrl_key));
> -		up_read(&ctrl->ctrl_key->sem);
> -	}
>  #endif
>  out_unlock:
>  	up_read(&nvmet_config_sem);
> @@ -278,12 +273,14 @@ void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
>  	ctrl->dh_key = NULL;
>  
>  	if (ctrl->host_key) {
> -		key_invalidate(ctrl->host_key);
> +		pr_debug("%s: drop host key %08x\n",
> +			 __func__, key_serial(ctrl->host_key));
>  		key_put(ctrl->host_key);
>  		ctrl->host_key = NULL;
>  	}
>  	if (ctrl->ctrl_key) {
> -		key_invalidate(ctrl->ctrl_key);
> +		pr_debug("%s: drop ctrl key %08x\n",
> +			 __func__, key_serial(ctrl->ctrl_key));
>  		key_put(ctrl->ctrl_key);
>  		ctrl->ctrl_key = NULL;
>  	}
> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> index ff3a8d74de59966952a3991542077feebae10770..dc99478f8c0d154dbef3b28e698dccd00c5f2b70 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -15,6 +15,7 @@
>  #include <linux/pci-p2pdma.h>
>  #ifdef CONFIG_NVME_TARGET_AUTH
>  #include <linux/nvme-auth.h>
> +#include <linux/key-type.h>
>  #endif
>  #include <linux/nvme-keyring.h>
>  #include <crypto/kpp.h>
> @@ -2234,15 +2235,28 @@ static struct config_group nvmet_ports_group;
>  static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>  		char *page)
>  {
> -	char *dhchap_secret;
> +	struct nvmet_host *host = to_host(item);
> +	struct key *key;
>  	ssize_t ret;
>  
>  	down_read(&nvmet_config_sem);
> -	dhchap_secret = to_host(item)->dhchap_secret;
> -	if (!dhchap_secret)
> -		ret = sprintf(page, "\n");
> -	else
> -		ret = sprintf(page, "%s\n", dhchap_secret);
> +	if (!host->dhchap_key) {
> +		ret = snprintf(page, PAGE_SIZE, "\n");
> +		goto out;
> +	}
> +	key = key_get(host->dhchap_key);
> +	down_read(&key->sem);
> +	ret = nvme_dhchap_validate_key(key);
> +	if (!ret) {
> +		ret = key->type->read(key, page, PAGE_SIZE);
> +		if (ret > 0) {
> +			page[ret] = '\n';
> +			ret++;
> +		}
> +	}
> +	up_read(&key->sem);
> +	key_put(key);
> +out:
>  	up_read(&nvmet_config_sem);
>  	return ret;
>  }
> @@ -2267,15 +2281,28 @@ CONFIGFS_ATTR(nvmet_host_, dhchap_key);
>  static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
>  		char *page)
>  {
> -	char *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
> +	struct nvmet_host *host = to_host(item);
> +	struct key *key;
>  	ssize_t ret;
>  
>  	down_read(&nvmet_config_sem);
> -	dhchap_secret = to_host(item)->dhchap_ctrl_secret;
> -	if (!dhchap_secret)
> -		ret = sprintf(page, "\n");
> -	else
> -		ret = sprintf(page, "%s\n", dhchap_secret);
> +	if (!host->dhchap_ctrl_key) {
> +		ret = snprintf(page, PAGE_SIZE, "\n");
> +		goto out;
> +	}
> +	key = key_get(host->dhchap_ctrl_key);
> +	down_read(&key->sem);
> +	ret = nvme_dhchap_validate_key(key);
> +	if (!ret) {
> +		ret = key->type->read(key, page, PAGE_SIZE);
> +		if (ret > 0) {
> +			page[ret] = '\n';
> +			ret++;
> +		}
> +	}
> +	up_read(&key->sem);
> +	key_put(key);
> +out:
>  	up_read(&nvmet_config_sem);
>  	return ret;
>  }
> @@ -2365,8 +2392,7 @@ static void nvmet_host_release(struct config_item *item)
>  	struct nvmet_host *host = to_host(item);
>  
>  #ifdef CONFIG_NVME_TARGET_AUTH
> -	kfree(host->dhchap_secret);
> -	kfree(host->dhchap_ctrl_secret);
> +	nvmet_auth_clear_key(host);
>  #endif
>  	kfree(host);
>  }
> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 1dfdac159dab044566aac47862665784feddec0a..9ed125858cd574778c334f9c38f78c2819b4b9de 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h
> @@ -399,12 +399,8 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
>  
>  struct nvmet_host {
>  	struct config_group	group;
> -	char			*dhchap_secret;
> -	char			*dhchap_ctrl_secret;
> -	int			dhchap_key_offset;
> -	int			dhchap_ctrl_key_offset;
> -	u8			dhchap_key_hash;
> -	u8			dhchap_ctrl_key_hash;
> +	struct key		*dhchap_key;
> +	struct key		*dhchap_ctrl_key;
>  	u8			dhchap_hash_id;
>  	u8			dhchap_dhgroup_id;
>  };
> @@ -998,6 +994,7 @@ u32 nvmet_auth_send_data_len(struct nvmet_req *req);
>  void nvmet_execute_auth_send(struct nvmet_req *req);
>  u32 nvmet_auth_receive_data_len(struct nvmet_req *req);
>  void nvmet_execute_auth_receive(struct nvmet_req *req);
> +void nvmet_auth_clear_key(struct nvmet_host *host);
>  int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>  		       bool set_ctrl);
>  int nvmet_auth_set_host_hash(struct nvmet_host *host, const char *hash);
> diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
> index ac618b82585ec8d81f1aa92823821488eba32a32..fa183b02424fe8fa17cc040093ba5f5282ec1ba3 100644
> --- a/include/linux/nvme-auth.h
> +++ b/include/linux/nvme-auth.h
> @@ -31,7 +31,6 @@ void nvme_auth_hmac_update(struct nvme_auth_hmac_ctx *hmac, const u8 *data,
>  			   size_t data_len);
>  void nvme_auth_hmac_final(struct nvme_auth_hmac_ctx *hmac, u8 *out);
>  
> -struct key *nvme_auth_extract_key(const char *secret, size_t secret_len);
>  int nvme_auth_transform_key(struct key *key, const char *nqn,
>  			    u8 **transformed_secret);
>  int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,
> 

