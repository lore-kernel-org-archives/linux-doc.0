Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809621;
	b=loLdarrVc0Mh6wsXvCiN+QspiWqJiGbuXzCcSZyDY9QgHPrXJuQmq1OGUuz+JM3HELlo
	 fufMNHfyAOfnyPIJuGpIZ5OFPO4AxfskBoF7Iy7KQfQE7OG7jJ6WiJtn/l0usvPyKhAZy
	 DMRPgGctDBq0KYAX0PQSH009Fwt6WivZEbo81YuSkfPzOxCVCXONYOJ48YGRNJYzPp6hA
	 bBojCCxnENllO7bTvRqBe2Cu/X1x3aOCNk4UQWSQpgTDdi64xlffNkp0bectsIw2ushRc
	 sIKPU+sG4m/Ml8J6lgmUF6YgrScPG8GWo5q4DMm1i7HFUQeD9Tlj41ZGNLqtcKUgGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809621;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=aXO9U+tD/gI+LFZ2xIxv0mmdleFlrTX98oeM7HsvfG8XqNaHgOxfaQy1bdvJC4pE2i1S
	 ddYIjoBtQ49LYTopc9XMDwmbh7CsLzB5/QHdaZxjqnXLrsNWqihxAt7Rz4MSidywft4Od
	 0tsKJF+vZQlI9ktO3j9Sbe8SxndylX8zWUyDPmKeP09ljLYfZpVWYiBxLqol7m4og45+A
	 Vgrdr4Ri2rf3/R/K/UIvIUrja475Bb0i0TMb7W9tcSGa8BD+3cG5PFXYhBqespndTrkEr
	 vW6H7qIpknceGJT6XOz0L90JqJlJKroSw2lwIhE6/z3GG535jIV+tWe/oF5UJetjPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XixiohpF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3BF606A33B
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3BF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XixiohpF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s1OltB5F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796809619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
	b=XixiohpFMdusC50XbuVewnnhTpunp6Vj50dnVLPb7xUy9+8NsBIf8W1MBNkNEkt4mxUHwd
	krmAJYkbcGzrh5o+mE4fClX3cZz36c/OEMrCfe1m0d7hKZCEewX0VRethC5Uzo7IwbA4Bq
	g41UbPZSjTMvKcK4MoX/y6APru2ArH8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-t_cpi9L0NTi0a3EVejjUfA-1; Wed, 9 Dec 2026 09:46:58 +0000
X-MC-Unique: t_cpi9L0NTi0a3EVejjUfA-1
X-Mimecast-MFC-AGG-ID: t_cpi9L0NTi0a3EVejjUfA_1796809617
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a17741243eso3885975e9.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796809617; x=1797414417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=s1OltB5FcPYm5KR/LUYw3gwkOD3eSoJofOmvTzwdiXs8tutl6v6Pi+WXL5lYsUkyiI
         5/nonVt9ch84n2E99vvjQCsFfKjP3N1kIoyF6+EHszWyCl1orX6NFZDGxz7qPK0SbXDO
         vezuNvEORVtK+vgckfj7CKDqIH7cfcqfKCH4HA02DZ2Ol7ee7jlPeA3xwRO5m0vF3tsA
         4jrx0wigOk9cNXXth+kmOCNMjMaW+bbZlC5nZrogjvkS766pPyj6er0u+GLwx0QMZmhX
         I3kcWSOYDru1V/7sBKlSRvG/2llRXd96LIN+K9+tVkCmBxR8f4E/dHiZAd17mNI+1oMh
         /Q4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809617; x=1797414417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaOJnzefU3vrkpJOrVNDlYUSnhZ1o3vQ/3wOWaZrWYE=;
        b=oYXs20k5s9pg4YVxt0WzVVyD/0m80IIxKRWlZwS1pi6zUTfDdMhYRg1IdBlEUKjqm/
         SDWP1N/BHA8azxa+YkUXBcYOWQA5gOUvQK3bMgBVLtXJv0ZXN56v2Batl7FlHh9VjI3R
         t42btMDPRoh35w70rdp2peepzIuYrb8CPF+ZMXIXHBGbiJN9MYK/XJbXQdlmK0jRPOij
         QGupniEVqLEYDERRZ+EgfOCpSi17R5x1nY7R67cWLxcXrQ2tjJ/ATORYUJJMlTiFBTaJ
         g68Bazj1d2JIboeNb5IdgEQ2sTNX3sTazo1JTMwfkPvMLbLf7+t3X60PjZbWahgcdAge
         cfEg==
X-Forwarded-Encrypted: i=1; AL+hErEap3Oq5TxfGEQ9U40bSm9jkXeD+Ufn1Wb3N3LFBlj/JnEtcyrcKfRBvzLbT0y004muKtDwiplVh/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LUXuxvnxCthD/eE/9fsQJrDBDcozeranUlMKbtHoSvg0/DCF0
	kiy5KLvq0ajvuFXZpODPyLO3QTKtSdaGDN354FuXT/2xmg1pYcbyLMmstGcKd5NJw9dm4TcEoxR
	6Mlkf2CQlKTam9LKc8MtEIUEb68a3nkPBsT78Rt78/B3/aR+sDdi8TxOXAoZH+g==
X-Gm-Gg: AZFdTZfXZzv9L8W7vdj4b1iwqdHblBn+DJ5RkXFArPDCCdj/4T8hkOOI//7qgdC7gOF
	jLq12ikOsim88Ybe6Qk8Au+82YK8Kz8Kp1Rq5PoiNpj1lgEy7CKWd9IZLL1xEyFS9rj648XlPuu
	4738fMoJpGENgtk97yohkVHHgcqV40ln7lJEi+KeDV4Sa6DAOH7tsmQFFp4bR9C2tKmS7Mjo9H5
	2pbRCiRGNvJMvIoQxfF1dmFep8xnvU2u9OjRzm3/Za982R9uJ/qtIt8o/tePjp+Z+5dFk9VgyHM
	3y1rmAXLYlI6fe5DEKitVXjwyKOgfL1jopR9PqFDZ3JygKW/1YBAeb5UOtakJkVBqShrvJAQQ27
	y/av3l2txHAFyBgzXJZtpZ2zdLzQRBdXNU7PtKnhin37+8Z7VZaGDHuYLBbo6gDNU7KwRKXm0vq
	t0LmFLVCNLRB8O2/dYhZpJ8a89XFMlt+wyOGJzaHz0B/g=
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39301915e9.5.1796809616739;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
X-Received: by 2002:a05:600c:314a:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bc0ed14a72mr39301495e9.5.1796809616252;
        Wed, 09 Dec 2026 01:46:56 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm18713655e9.13.2026.12.09.01.46.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
Message-ID: <b36ccb58-1fa7-4c06-813d-54aff955586b@redhat.com>
Date: Wed, 9 Dec 2026 10:46:54 +0100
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
Subject: Re: [PATCH net-next v3 5/5] selftests: net: add a scale test for LISP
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
 <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-5-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> Scenario: an xTR with the mappings of many remote sites on one LISP
> device.
> 1 nexthop per site, half of them with an IPv4 RLOC and half with an
> IPv6 one, and 4 routes per site, 2 IPv4 and 2 IPv6 EID prefixes.
> 
> Another xTR stands for all the sites.
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
This looks quite resources-intensive. Do you have any numbers handy
on the expected run-time? We should be careful when adding new
large items to the CI.

Thanks,

Paolo
