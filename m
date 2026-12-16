Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441910;
	b=aqZbyWQE2WIk+8vrvcCh02yKKLOIXshlAMbvDig72l2bNVD3iNINzmHJxYVlzA2zYhBp
	 6rwhwt4PJ81zlHyzziBqaFCMVVOaTxgfhzgDYjhBbZmDth8Bio94tdnVb1t7+88HXNj6H
	 p51GC5y9VGDY0aPRjqUyq/orGgpaaT9JNgBxjcKDjTRozNkfL3wWhjmdENbRLfhhICNGQ
	 G55WBsWvjraJCIXCjgDIi5vH1DuKzzaO3smAg5MtMg8n5h2pelhpgrp+F/MF881KRhQFr
	 tBOzUdc8m8rrtqEkNqYmlXg94JzHglcIBLJ4D38bjQJM8rkAvtfTK9bUz5z0ybjDl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
	b=dujVYg+Nm0kRKdP/xejc6fONmxHw0BwTNLPvdlD2zIasCKSdTk8JGZHi66Afdo3W0vR2
	 QwYktfdQof/ITBxTpcPe2xHDmBee0DRAQsG9x57Va94Ahkufilke5bYOJbSJfM6JJEs14
	 eb/CAqCE4vr1cUj3z3dxv6C/tKaP63UU9qE0MWhkKq6K4S8koxuh2wF+pMAI6gNw5etxl
	 wPBvXxOc9cw1cI5xxrQGeKD8bzfnAHSezlGcPLXR/YqOp2NBFv4HeTGfEkGnp+pWo7aZ6
	 23Iwk/XfvypBgHOiizrmyLNLvyuCpLKCG9r4uk+ae5VEBBrbCf4LZGeorL6JNt7vOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA3C606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-9243f3868b0so2442966d6.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441909; x=1798046709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=eGko4grJCfSxiOMkoFSNDH13lcuA57ETuO47lZTaTxKNVeyjzLjCOL0myqkdhckQXU
         8tD+SWDB6YdMQqMCXQc6wzQACnSjCnOX6vv2qRP/8imbJoA2pnRPpYhFkYoQLXvfppMQ
         DV670PtCwM2IoQ3bag9OI5w30SCkYjUaQZR2oy/6bwwgGasoTzMZiwNkzLzOAAW0Zm9z
         ZpfsYa2U3zPK1lwrJyuldH10zZbZTQejEPOOxptP49pvP+rK3lNNOqNalqogPHoqtkhu
         7ZuUD327yWoNv+sCHm9C6vr0qAfAnOogGEgJYwPQx1+osS9xpOJQwdmr+Q+nh5Eaxgco
         zz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441909; x=1798046709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=atYncgyyo6b51aMSZdXTSNCo0Yb3RRQVHytNBvd43UYhDoj8d2GkxlJydCtSOtyuPf
         ATdqy0r/8JrkJ4hFaz1wMRyriECnxODnvHxVgL02/2+0eyoBYmUfisc4SVTaSOpyHbWR
         zBwER0C7LyhMm+PuM5/4WYcFFGEV74FRAIhGr/DIGOO6tTywXbA42dtQHTBLIjTOGUaH
         rgmKGCEOqmkM7q4h2pt/62XSg4m0W78ljUq8Gk54MfUA/AczpCGeBv768NTpbKRKJBw3
         WQZ1zwobg9CAWz1Kno5yRsvfsz3l7yt/sUctTvh9SUKdgabpgNmBk+mRLwlPOHLE2aYQ
         fc7w==
X-Forwarded-Encrypted: i=1; AL+hErHfPD6scEFFU7wKkcOXLnKY+gvun2NcGrio4PbdrtIK/ruXVJLeNl5ySmPQonTVufHMvddKszherzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuszPQzOdD3GeNpZe3gODjqkiRtGsC2Eo9Oree/t84YRF1OI1Y
	cUExEy+BlUnUoysyixAgcF8yjG1e/Fy8bqyYMRpvahBhpPOt0Swy/5/B
X-Gm-Gg: AZFdTZdGz+w+y6UtJ+q+3BZ8TmDGNawD1bkHPyVznNFdEcy5aHW2KBpy/5+ZPX/KyuJ
	zm7G0AXbXe9S/9TrzC6/SyzWczEZXO2/5LWyuzE7xfedZnGQSBuAm7A8op+Kwq6R3JAEwuDtmnD
	cRbI0nVeHk1lrDpCL7sId9LxX03rasAdO6N74TmSruB56rujR45LGPQHnlcjZnNExRe9oMXTezK
	z9GsilMONXacQ+PVgQyEg9bhlbp39nt7GDSkzN1KyNP0H0Xf6bH4hIDpWYppy9Dy/XVO4lIY+9N
	8llVHwyDomu8gvLSugIafzXnUMceJq4eQsXU4hAc7iS6YyACzDIGXGHVhuEzdtOQo4OefTCugte
	lPFDR75/xu1cUKlB3BLztSkPmf94lwY28Bhvih8ftuBs/pg8dc+PDgfGSQPBZ1fqUZ+jpa3+OqG
	JalJFTAq7qU95a8wUhgPsJQ1L2YsUHa+fqamXw+UxanfXmIpjWtW+QTFKINnv+uBeI6ndGH57DC
	X9hmWHcx3MvpmMyRheb7tFM3LuMhinmeGGmtkBFY1+LCVBEL5W413OFJo1O2nm9c5AOGQ84/AC8
	TSedcBXtG6OUP+SefS8IufyuU5dKZjXmW81A+fdvIWKVNxbb9Vlbj0DE+o9cWnI5RySHJ9VJfC7
	Flw==
X-Received: by 2002:a05:6214:3f92:b0:921:d4bc:944b with SMTP id 6a1803df08f44-924358f2fe1mr54683256d6.43.1797441908784;
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm23232496d6.10.2026.12.16.09.25.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Message-ID: <fa5decd2-ee3b-4591-abdb-036fb13cb077@gmail.com>
Date: Wed, 16 Dec 2026 12:25:06 -0500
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
 <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:13, Hannes Reinecke wrote:
> We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
> sysfs attributes, and dropped the possibility to write a key description
> into any of the attributes.

I can do the nvme-cli part, unless you already have plans for it.
libnvme already links .nvme to the session keyring and finds the key by
its name. It only needs to pass the serial in kxchap_host_key and
kxchap_ctrl_key.

I will skip v10 and test v11 when available.

Thanks,
Martin
