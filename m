Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930957;
	b=CApYpGq3+YJMgcPSeSdxm1BM9AsMieLjaabtyilb/HiEyFbu1kQyv0GaJ1kARJP2N3sr
	 mBmU2tj7xPE3i+O7PwZU6/PLeTdtRmnQ4uQHQCYCahyQ9ZjxuL+C+dI8UJ8s+oCanMTMo
	 MxukN33QjtHec/XfuD1ASbOoJhhaGG4S4JoN8iflc6agdJWBSZA1DslhpdcavqH9uko+d
	 KAMmwLbQNrwEY9JFJCnPocZ7fIuQXIMBBgKFTD9WjaAED7pNef2gz+JELR6PPFtqj+Wtt
	 XinRWG8mhtcBfSc+CL5MEsf9+IfWQnZD4SW8kO0IT4vFC9/BWVF8vRPD2etpzqk/hgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
	b=yRoyYSxnLMzsWJMgsJO/CatIJa4dvAcJ5Dpnh2JZolwNgpkc9ImpJZtNPlg+gqn1xE8T
	 /kULuPYQf/cxPTnRbN5Q427AFJpLyXCSYwNo1kdltVzPAnKqQTS99WAu77JFCWJLMbIZx
	 xPhs3pDIw85BUiFgq+Zl0ml2m+i8zg5ZXP607SaQpQQ+zxe7BfoHQGbyWaFnEQqnmGFxp
	 FGR/thylE5Ap3Ebgfb1319pqR+iiHQpWe9hrMksYUjPvm+1LqldfzlwNWyJlIMKN/rnsa
	 WYLOx8TdFIHgPLvff3GtctMx+zholIh0QHijZJ57HGJXIP3Jckxp0phDveVyH5CwPLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A14606A31A
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 09:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86667bee548so643730a34.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797930956; x=1798535756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=ZKHDD9Wj5yndgh+YANg7hhECplYBEBNSw0HwhcPAegvRdDukOdqVHWYqsSdSObsj9i
         1+bqcjmy1IrwnXp0fX1/sABD4+qlft4nCnRH1BedERJEgsDzL3dfp8/QQR/bcduU83FI
         jCUCcptcSthYpxGBPlaMJeuFwJlP+0crv8PTtvuFixyK1YSl9xBRFgfqmwb32Sw68QxQ
         /kdojuwb3g3ZDHpdINWEIkN8rnsIK+9b+jN3ik0il8WbImhRUd5Sw5nB2MADb7xFVgQ0
         SPV9myzhzt1uChhrPRdXWdjRcaqaKivPBPVJhTUOemVi6UcTkSFU01N3hn808zoY9C6y
         lMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930956; x=1798535756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=M0pzvqdeXWm4CH3k3o79jqtIIkO4m07YpVHaeEKIMkja+Myr+WicdRnO4gKOp0Tlz1
         aZRwwR9OKBAk9snmMnwdiNxPC+E4cU9WzuNp6KNXYfeG+EnVseObUrzM53xq1a2ZoqUM
         NnkTie0O+CMWeoQub74d09D8sPGyaZZEJuxcmMsuNOsTR4FWioEOmoHzK5/+YmdnTHWk
         1ihZOqASCHzDR99fEm1G3nf9O8sjy2M6p0z3Rm/SPIGZnrtA5NwYGFHZCd4pmssV+IoD
         eI84HZHGdo2r+JEoPWiSdFbQkwtzzJJO0UWCm2oDhLzl3cP0Iz6YmC+AKLDnsxZMKMwM
         NRtg==
X-Forwarded-Encrypted: i=1; AL+hErHJMuaXf/CEoOhjZTTVzXZpzvyHy8g5BpTnH52ox9rWWyItSGlMqSslSnfa+fc4opy5EogSxlYqWpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/mvyY+Qs5M5TSfpp+uO700D9NYdEk7aS0LJ3S9GC+4yK4snal
	dYwKTAFCsLS3NkPJToBHzQbYBLgQ/XMQFOt4/MB5OWU40BdBTVOsQqy3kuxQjyGaADMOuoreuWL
	BO3NeV+88MYGvdquonw==
X-Received: from jabay34.prod.google.com ([2002:a05:6638:4122:b0:624:e10c:c439])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2f18:b0:54f:c850:fa53 with SMTP id 5614622812f47-5899d7afa7emr1285781b6e.17.1797930955918;
 Tue, 22 Dec 2026 01:15:55 -0800 (PST)
Date: Tue, 22 Dec 2026 09:15:51 +0000
In-Reply-To: <179772738464.3147.14700195299737192752@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-3-starchang@google.com> <179772738464.3147.14700195299737192752@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222091552.3736021-1-starchang@google.com>
Subject: Re: [PATCH net-next v9 2/2] selftests: net: Add arp_no_learn_l2_multicast
 test
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	starchang@google.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All three points are valid; v10 will address them
once net-next reopens for v7.6:

2/2 [Medium]: Agreed. v10 drops the arping dependency and uses a small
Python AF_PACKET helper instead, avoiding the iputils vs. Thomas Habets'
arping incompatibilities and checking send failures directly.

2/2 [Low]: v10 extends the selftest to cover L2 multicast frames
(PACKET_MULTICAST), conf/all (IN_DEV_ORCONF), IN_DEV_FORWARD + proxy_arp,
and pending INCOMPLETE entry resolution by broadcast vs. unicast
replies.

1/2 [Low]: v10 clarifies in Documentation/networking/ip-sysctl.rst that
the knob protects IPv4 (ARP) neighbour entries and does not cover IPv6
neighbour discovery (such as multicast Neighbor Solicitation with SLLAO).

pw-bot: cr
