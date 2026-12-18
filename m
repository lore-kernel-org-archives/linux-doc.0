Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594396;
	b=cpwUSztHFE3FM3GdZi3Ty+5o6jMZnVlX4QZutBnOEmZmt5vl7ULgFH61P8mll0cEadu8
	 mONnoI1s499xOnVvjcDSTVIXbL0nsOm8WQ9bPh5gfKisGcRmWcl9It1ipdXQZ+eU9yxbs
	 jRsQvoKghYjns9XEanKqNTLOZ34TCn+uGqVdbZ4QJKT7mB5V/3weo4+q439rdOMlsbT6L
	 6jzw8gFEu6z52IPu0j0dyvUFMACZlhVwzsc4dF/zPRVCDpazj4ClHvT6Z/dAMUXfgkQjk
	 6tbCehztgQdt6DOaOtLASFyPIJiIrE2sc0WQm4Gsz8WxQGfMuTzc/wc1/eLd3JDjnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
	b=VEVnJRIY1oOuDSjAa3uInafI2QuqpSdZVHw/li/4uZyd18UqdZ7sHy3Uhh6cOBNf2dgd
	 belIjH6VL9VSvpY4bIpN+WdUWFgmTzYuKypa9UW7wMaJJDrSUFkgt8lmwigmk7MZdpD1W
	 B7FPICmrk245YN3crwEuQq0cOnGfD/wLn08jqrE6yax+GtzjySrtm3ioxSyF7tU0/j800
	 1tDvt0fjG/3ExvswT3l4E94TVD3i+mzNs3dwZLyDMzpRwplhQyu5z1nnFZLPcyRG1M6k7
	 x36KRdhh0FTvsJwTOZzb3hgo15RfRHLPOl6ZAzCwbBVM6SeMfi4/7J1UVwHSHSzFNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481D0606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5303857b3.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 03:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594394; x=1798199194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=Sjwe8X2r/ARQEV6aCE9I92BW3xFInjEic3uE60PD17nPOTHpdzEY/Lk2PKTuYCUlyy
         rup19yweMhhhoen89TpRk7s4SBlE0Al59NFyAfNekIDGA9LNNsYIR553fJADnkg7IRe0
         +o5E/oBjNDbpS4UKwFBRO8Vh54LRD3OoYg0yb+rij17Ty5bjQG8X6miz0eSs1lN0VFEJ
         axGulsz0/l78jDiyDVHvsbfImCKN8mwFBHXoqLfFts4BcWIF6H7vzsvVEQa22ydwUsxS
         2cvdFErH7J2kz4t3PVvKA1AOvxCXXpIq3pyFjZUQ3I/H08GNCbdi7XDM758FAWOJNIiy
         ddbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594394; x=1798199194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=IvZ7bmatUBPhDejpZgU2GJUbn/T0gjE1wmgDXoHf/iGldiye5Q94TlBhToUp8jCGXR
         DL89SulYcmfrFymv5ONel6VbJCwcIP47xD5WTyjl6FUDdSjbrfqecMNoAslLEVn0kY9v
         zp2cKJFpYt7TXi87BvaVuixhJrxZm5C3F3crODIcA99jIuSekVoMwFdUWomv9Y3ypZRI
         OqlaO6QrQpNKfiJOWq6mDQzcvuVSnpEpKvExVfT2VMCnUOU/2Ggh55zlgptwd4LMluFs
         PQ+z/Ai3Pcb1jVvvv09XC0G11qpWHKWq6nMIdlBpgvvrDjR6ZPJ3uScjoN8/4dLJWEzj
         I69w==
X-Forwarded-Encrypted: i=1; AL+hErHYRB+59jzhVDAyzf5oZRtTIyiOJprxGaI0mEOWdgmhVHu0LqvQWPjKSaSlwh8isVjEhFa61amWJZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbPZF6rRYfqyhHzSQWtAxo1aeACpahv/87zLjaIERRrZyq/a2e
	aiveLbmCiIuwWyGL4P8hu8u38noc7+anBerJoWokd2rQr7aqPRueqRHn
X-Gm-Gg: AZFdTZe7QJr3SyaLP+Yzm26NVU0kG2P1sc5BBlUQrQWnzWFTKvUFunYBS+5u+rVsHQP
	PziBqp6cJJEp27h+J/JVR6NhpFktl8iEIWqcsfrOaE4QHh9fzzwL8aXP04DWMmLxSLRQIs4O0iA
	zGq17RvFPOEjQ+uW2I7n8dQZFj0l8v2oJcfqASrudJJQhMxZID0SDyBqU+P4512dcKl/bOiqqn7
	F7uIXpFaJiyqbL5a17fTQME3qducwOyDkAPcp0NJixcgSEbE8q6Uhu443l+kOlt8SU0ugWLEuJD
	+wmLYZvkXaQ4EFZrDvnic8gFqePaAziVvz/JdNMxM+5rcSKyhxqpUGdFUUKkd/efO7woBl4NozE
	fJtPy6Vefy6LO6ohBE317NflK5W005h/cXuM7TkMfCXEg9X/aOBSVPEAL+tUYOYQ0SgsyQ+8Wvf
	hz6GNEXFvn+ZMsL1r6zLTb/lo1wTgB+ZshJ63d8EkJuEn7kz1CeCORXfCRoghIX4rKmZ9miYPPH
	bpR0ZHPJiABYfcCRfmMWLzEhjfypJB+ebHZx5iVIsLBViEu07xtE2uMbsqKfIlbyill0lvnvmeK
	YeoIT9Z040AO8rzqMsRiuJd5IdIkZSSmRoOlKvi73xSlE9U5fC7+/N0k
X-Received: by 2002:a05:690c:6893:b0:8b7:cc38:d3c9 with SMTP id 00721157ae682-8b7d8a3e031mr21053677b3.66.1797594394305;
        Fri, 18 Dec 2026 03:46:34 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462cf4sm53180827b3.26.2026.12.18.03.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:33 -0800 (PST)
Message-ID: <e3a7e0f0-f5b6-4783-b055-5be4a05d37bb@gmail.com>
Date: Fri, 18 Dec 2026 06:46:32 -0500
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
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
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 

