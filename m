Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808832;
	b=GXxvcw9gUyMqrJQdKr1+R78PWqq81pKfsHn+rnY/1MbrF1qe+tpA0UQV9DMHoc5xPztJ
	 /zJI2Gk2lWFz63+SM+xD5EdmVXc9aRh2WusJCrtH98dkQT8kxe+hZjydVaYRqADSDswEh
	 T6zgy0HiZ8ZLbk+YyxAABDRQGkhnxszFSqhZwyo/zSKuIycNM5TjlSYFfU+purvh4JjBD
	 EukvfOfIbepHjuChe3c/XrG0KUkncVHvocmw7rMJnav9gJSQbI2AZ/HOeHBCrBhdyL5WX
	 EzWTouHLf2FBhJAFPWEzkAt9QpungB0WlxKp9fxSEc4T0FdwweFQ61xOi1agyxPegvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808832;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
	b=4RrTfivYetFoThk1vj603IbxDZNqHIg5UuOfgPgfeZ0BRIS9UMXNC1n1aExSamIIkmwM
	 9qqNLVaRz2Ent/w4K5na/Fr5ye0yXjaUDRMBF8bYVWKEEZUOypcF2C8BHSwL0g9SI7Ks5
	 Ge5I/XR3mx2UG14lZxQVL/Z6Ac79wkdHrd3dwPmbLlVw7qMnRPDvAWUzAz+okzC3NS2K0
	 Mcspqy6KOeQO8NWVswNTKpBOAlQtxKsEWj8+BO40gSwDDy3sk7jEqSMTtpOxUDEhk+gM7
	 9V/MH+7+sIML6PlNdX7NOvegE2gl8HqsZn1K7SHFfA1j3Gm/ROEXHLTkF6aBBPP6gWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ch3W3JIW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWxehwtO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA6C606A338
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA6C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ch3W3JIW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWxehwtO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
	b=ch3W3JIWqAFfCmfswRNqHyuO8Gjsj3FUhKJB3fqlrh7zR0DjeL0itairJDS2ma8nnJKl93
	JSVppXOPWVXuUlZVSTDi6ObWGcQwKAo/mANDvHFpSdq/xJTFtdinCmvtMnUWUqRNlT4d+Q
	eISqX0ZZruUCxdNSvREvDmIK8Ic8s+k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-4giskj8EPn6-u3lFD41k1w-1; Wed, 9 Dec 2026 09:33:49 +0000
X-MC-Unique: 4giskj8EPn6-u3lFD41k1w-1
X-Mimecast-MFC-AGG-ID: 4giskj8EPn6-u3lFD41k1w_1796808828
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so512198f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808828; x=1797413628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
        b=LWxehwtOUvsd1qX5HlPgTpy0z+dwWalUeadpGOTBoWzJ5aZHmuyVmch0sMjDa/WOL0
         BorJVzm8OCsPPCZjzUvses5mKaR0uOVeP1pSqHObIW+aS5nlucICUemwJLDhTr+nbKUr
         G5nDCTdzyqIkGuMLU1ekncVg1F+Faog2kZ1bo0BHqOPWOdt/cQCZdmJKkgLZbngJINpc
         lexh0TB+wJ6YjMHqPu7PUrO+mT00qRidqzjqjaAudYLIcBnnSUdg50DE06D0uXhTcl0c
         y/4TufxhxDyC2WSBYTVZ95gIV6hrp5pT4Ja1qp9iWl2UV54tPpxki38JwiiwWtjaR46Y
         oCgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808828; x=1797413628;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
        b=mm+lZC0p8meUgOmsN/qPyWnjLPGBPqli3JcKHamwfI+c1GyywPfGvG9I835n8WZLFx
         +MF/WBzP5IT4r6NBrkdb61j2FpLQRBqHJ5zf91PLGawaUC8ZRWM2zbz9pEHFzUEFpYp+
         JgChE4s3B9zknWRn+qqoirH0HVD20dWO2D1NxIPY8x/FPr0ay1Qg34iVLHKL8vVej6Ao
         pgL+7W2v3RuJxDa0hjqijQOsMx8SYxLGafTjmMW3Urc+5iLv1l5oTkhpeP68CIdb7zFj
         43EgqJY50WDoBuHH0PWdjHkbEcCcO+4IBH8LYDJSs1hI7Gv5VCb+H1vlI/2qfoEUrMeQ
         WI/A==
X-Forwarded-Encrypted: i=1; AL+hErFgbZHCGzXVBj/DyfQQFlJTAb/t3mCpor1jk1sQ8km9mY+PUz/mxPw+lSM0z67YSwGb3uf8MQHZem0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eipEQEFHNxBmMKAnmoZNk4C32xb5Z/Fms6PI0LnYPbwlgRSxa
	e6RTv571uEcbVb663y/s9hlvmLLTplNzNqX1mgbEl6XJavIgnnujV/LQxwm69VuNWlrJOU54o1t
	0jwH6zEHNDqYwokOaQAeiQXFfgtLFJypp5Q0gq1blkWmPs/aKg9IzGFQr3XAeiQ==
X-Gm-Gg: AZFdTZewOSwxJFiDXm29NAAZKQbt5On9L6sYugiy3sStcjpPOIYYhzgGue7tjw9ICk5
	+YOgHiVf+1lk4mzhYibljOi+/JTZazuaxGpamFnnB1SJsIyjxdhSkZAH7kKs+iwct9DzCqjx63l
	mTGn3ROH0mM4pB7/WECFBPitP2QuZnc5b/NxcEtfnbL7mkMIbUzk+AQD5LVYJfffl61VJ98Lada
	o0WFJeuGTKRkFgLMJDXM6UCCPKguXCW4lf5BrFFtHu1333WL5wh34HTHpeBmvM5q0en/7jbnVus
	IwMODuC63DdT6pEPLzU2wzYkasmUhqqvOjrnFK4tIuOXMNRHRVxJM9qwIrezgaIn3rhOGkRl/uD
	2Mf5DN1eBVm7j35oK1zhdYRGsdIp5FsVscCY81TFl4cPD8HKm+NCA06pTPxFRGOkq3QWGyzNYs2
	d7urxw3XdUCJj7CaYgzii507vpCeB1N1nuQRlmQkILaAI=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bc0ed48ab5mr37425685e9.19.1796808827751;
        Wed, 09 Dec 2026 01:33:47 -0800 (PST)
X-Received: by 2002:a05:600c:3e0f:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bc0ed48ab5mr37425185e9.19.1796808827316;
        Wed, 09 Dec 2026 01:33:47 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee92sm23710835e9.1.2026.12.09.01.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:33:46 -0800 (PST)
Message-ID: <45bbcc6d-98ea-4e07-a229-da7231160865@redhat.com>
Date: Wed, 9 Dec 2026 10:33:45 +0100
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
> +static int lisp_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
> +{
> +	unsigned short family = AF_INET6;
> +	struct metadata_dst *tun_dst;
> +	const struct lisphdr *lh;
> +	struct lisp_sock *ls;
> +	struct lisp_dev *lisp;
> +	unsigned int len;
> +	__be16 proto;
> +	u32 iid = 0;
> +	u8 tos, ttl;
> +	int err;
> +
> +	ls = rcu_dereference_sk_user_data(sk);
> +	if (!ls)
> +		goto drop;
> +
> +	if (!pskb_may_pull(skb, LISP_BASE_HLEN + 1))

Why + 1 above? Either LISP_BASE_HLEN value is incorrect, or `+ 1` is not needed.

> +static int lisp_newlink(struct net_device *dev,
> +			struct rtnl_newlink_params *params,
> +			struct netlink_ext_ack *extack)
> +{
> +	struct net *link_net = rtnl_newlink_link_net(params);
> +	struct lisp_net *ln = net_generic(link_net, lisp_net_id);
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct nlattr **data = params->data;
> +	struct nlattr **tb = params->tb;
> +	const struct lisp_dev *tmp;
> +	int ifindex;
> +	int err;
> +
> +	if (!data ||
> +	    !data[IFLA_LISP_ID] == !data[IFLA_LISP_COLLECT_METADATA]) {
> +		NL_SET_ERR_MSG(extack,
> +			       "Either an instance ID or the collection of metadata is required");
> +		return -EINVAL;
> +	}
> +
> +	lisp->net = link_net;
> +	lisp->dev = dev;
> +	INIT_LIST_HEAD(&lisp->next);
> +	lisp->rcu_state = get_completed_synchronize_rcu();
> +
> +	lisp->collect_md = nla_get_flag(data[IFLA_LISP_COLLECT_METADATA]);
> +	lisp->iid = nla_get_u32_default(data[IFLA_LISP_ID], 0);
> +	lisp->local = nla_get_in_addr_default(data[IFLA_LISP_LOCAL], 0);
> +	if (data[IFLA_LISP_LOCAL6])
> +		lisp->local6 = nla_get_in6_addr(data[IFLA_LISP_LOCAL6]);
> +
> +	if (tb[IFLA_LINK]) {
> +		lisp->link = nla_get_u32(tb[IFLA_LINK]);
> +		if (!__dev_get_by_index(link_net, lisp->link)) {
> +			NL_SET_BAD_ATTR(extack, tb[IFLA_LINK]);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	ifindex = lisp_l3mdev(lisp);
> +	mutex_lock(&ln->lock);
> +	list_for_each_entry(tmp, &ln->dev_list, next) {
> +		if (lisp_l3mdev(tmp) != ifindex ||
> +		    tmp->collect_md != lisp->collect_md)
> +			continue;
> +
> +		if (lisp->collect_md) {
> +			mutex_unlock(&ln->lock);
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already collects the metadata of these RLOCs");
> +			return -EEXIST;
> +		}
> +		if (tmp->iid == lisp->iid) {
> +			mutex_unlock(&ln->lock);
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already has this instance ID for these RLOCs");
> +			return -EEXIST;
> +		}
> +	}
> +	mutex_unlock(&ln->lock);
> +
> +	err = register_netdevice(dev);
> +	if (err)
> +		return err;
> +
> +	mutex_lock(&ln->lock);
> +	list_add(&lisp->next, &ln->dev_list);
> +	mutex_unlock(&ln->lock);

This double lock scheme is quite not nice. Can the lookup be
postponed after registration, to acquire the lock only
once?

Side note: I *think* that if you move the gennl related code
in a separate file, you could leverage ynl to generared some
/most of it.

/P
