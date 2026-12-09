Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808998;
	b=rxMY/CQJ9rGl6CyRmCjvWiXiTwYE6QTbw5sl3tnwpjKzGw7mhb2bFr6VWfdD8H7ec0s/
	 KqeslLwFCOg1enNludNLOimQTCLfLaucPGv8Aia9DgQU1Xj3p4exsb9ZbZO5PLaMWSP6K
	 eCJJMc7FOZRdeybKOGh/aQhPqUOm/pljSSAzWmHFRKTaMwpTT3EJ5L+JuhkXuFUPnJwsp
	 QXLcoxp33R2neTK44s808IlX6NQrEDsa9jsBm66ebvnSW0OJUJ7T3f0en1ZZiY3hgQTXU
	 BRFE/yiPx8WNqBUFWfFomFC+pJz0DLLvNk8yNyN7JUdQnIp8M7YngcDau6iSpnnIkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=eA4eXQe8MhTZullodMX3wZJ/V0OO3xqbGv09TobfgbQSu5ivVAPmGOIl2CTcrW0zwxuG
	 AQllVa+NLBzNjDjsoUD/hERhTPP2GVoVALTjtdi60j9ENLKKGw1+bWHaq29dp/JttTKIQ
	 /apnz/o11JuVKpmwINFA0OENtDIjpeqR9A6FBUylUR55AWZbuJ+tZh0LoucdENIDXsg5q
	 F2Mxub8rUI+0ruaqC19xUTMUIPGeidGMWe4KDmBLs3AYnrSynKpsMysgYrqbvR1eUkKPf
	 Cx8tyi9iuPoJkmVwLYM1q470kp4wSqRjXrV6YABlik0AZzLtO8X88YLdLfBLjkv8ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3DF606A330
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3DF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=icJZgCUr9/48wdadT9zNYNPJAcMALUEBwkZrDxFmr+67+SCpYeXJYqChbcqpk942jHoppf
	RVoOwpin+/N5FgNNP8awBeTmS6IROh99JLGPGy4htmtjHY1ijKSQ/zGGPmF7Nh3UWa8KgW
	QH0dWzou/24NxJvIGOXSWtU5g4yE0NU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-8M6NkjYZNI6FStxnkUGzJw-1; Wed, 9 Dec 2026 09:36:35 +0000
X-MC-Unique: 8M6NkjYZNI6FStxnkUGzJw-1
X-Mimecast-MFC-AGG-ID: 8M6NkjYZNI6FStxnkUGzJw_1796808994
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso2393815e9.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808994; x=1797413794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=GRhV7papdbw8aPxIGaZ6zwy3H2YQxMzYHeeKpe8HihTsK/j0fv0cCSE1UUWkkuknj9
         vRSlytgerbhYACHGTiRPwHgBkH2eesK0nAZYWmv6SyvX+hMwkQpAkpmrI0qSFNDTTrB0
         tL4wezS0ZvVBo9tnmmWC6/jkg1TV2oxq3Isy7Qf2vR8fos9xdAZl5uZ4xq1mI0GIyQSm
         qoee6YtUhtBhmlUQoNnpFgxv1Fq3Pgnmdw7uOu/xg1QoQBBhWCxYW8dYegv4pXCJecxb
         IPX18qvmmY031pW9PjT40ACwHtjavW71EDo4L6P0Xtvll+aFkQlsY/Sgs5kJjHXD/fgQ
         dJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808994; x=1797413794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=0vz7ni+kZdR3DsZU5+CL4GPmYhnKRBRl1h7E2bJbuXM8swiHw6PbAZRPI1Q8v4GZwy
         BRXjMsnClsExZXUugAfwNmlxGU/CUErKUublrS2KJGnw+rpXRrL4s2FPVdZ8vZma6cjP
         5J34Bm9cTdXhSwkXswG2Byomo7QkeSbPUZsQoiUESbNLvnCv0o/JF4PSKgCL7ZBZpCk8
         I8+uf6y+gCIjLbaeCqjBgeMVDtrCiWS/TueS6UtJY9wBHuvynEKDtN1tY4n5qegmbfVy
         MYkrn2m7tRK0Ag07vU+hyydB4IQmsBaQdxxYC4cp1iPCZdVwuVYouxWG8siL4yhHs+AS
         tddA==
X-Forwarded-Encrypted: i=1; AL+hErGbHJJa4IHJDSYITtUMa0QpzH40ZXJR8puicha7XfQQ25sZR9U16/SRF4J7O5oSrIBQE9Uu68PTYDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cktcrwj5Ld9TB4escBq8Wk3jNKSlqRzQFJ2+cvIIXt79Oqxq4
	7BU8q/iTZ329uEAGVm4KHwVTLSMozUbM/X6n/0D6GbpfvtHuu09vCjC63KtQz0UO6DYeHPMwzuj
	DcBNssOzz6RXWIc8H2viyUmxLeb4tcImnOBZEs3LeDAb+fTAwSfF5Z3HdH2mLlA==
X-Gm-Gg: AZFdTZcX0hoXiX/l256inDj/Rqbo8BL27TuKE1UNRm3sHdWlWn6fnQQ2x591c0pnMOC
	3x2tVF/q20n7WB6JK9oAwJIA+YviaJjnBfS4qaIQ+0KAiWsgNvleG/LqRoPfhHCpWGa4iSMfytB
	NledIGPQbyxQCpeOb9Hi1aMYvMG4O+EKKYI57AIm8F27UKtRadNJc9cd1FugmwPwXL4N53az9q7
	eii7xT7n9NQgMN7A44wUrGQg1vJ0lheR7OfWEO8L9zcjTvAH1jdCLieuS0TZzc7jZEoF7sWHhon
	jDJVaYGgLy3zKU5xhI7y9Hdz0p5KeYGE3VDt5p4iD8T561zcIr3Ds54DJTMmMoHN8x2eVucmoZs
	5H/RfYBkPfHWJq1Xl5rwEEni8rXR9ncXbC8t5w9KoxLtAA88gkW+zlOEwy3LR6JyMXLo2UzoYOx
	QRPY5Qs7Dgy2IM35R/joLUiGT9rd80kMgFYM7bgtNc8y0=
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628945e9.3.1796808994313;
        Wed, 09 Dec 2026 01:36:34 -0800 (PST)
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628405e9.3.1796808993808;
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm28812815e9.4.2026.12.09.01.36.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Message-ID: <65633436-fadc-460b-aaac-eeda7b8e653e@redhat.com>
Date: Wed, 9 Dec 2026 10:36:32 +0100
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
Subject: Re: [PATCH net-next v3 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> +struct lisp_dev;
> +
> +/* The UDP sockets of an l3mdev, shared by the devices that use it. */
> +struct lisp_sock {
> +	struct sock		*sk4;
> +	struct sock		*sk6;
> +	struct lisp_dev __rcu	*md_dev;
> +	struct list_head	list;
> +	struct rcu_head		rcu;
> +	int			refcnt;
> +	struct hlist_head	iid_list[LISP_IID_HASH_SIZE];

I forgot to mention: 1024 buckets will yield to a quite significant
default size and could still be quite little for large deployments
Have you considered using rhash tables?

/P
