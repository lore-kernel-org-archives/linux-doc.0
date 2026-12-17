Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489060;
	b=hP00F6t4i9KmJMi83V6zupCir4+QbY2gdcFGGYib+eP4elKIaOtGcckvruoQfs5c35Aw
	 XJXsmwZn/jw/hkTQs2d6RUOWQ0xZEJwvR+qO5O5lipkd3arAZ3b4fxlX2PDEj8S5j6phl
	 rsCo172CfTiVbDG+xlqsIqomhp6QsSKGd+eCwdBrjPqJEEwFBgH9Z9ETXZ/1Rh9tmZDOm
	 uSwIEMLcCr3iE+VGWyapX0JY0fUTrxkkyBzv09Z0Ns8hAcYw+tmILi67pS8Vm0ua0Rmq9
	 772BXI5otG6Qde1aoBTgGkKuTLAbodev8CET0ncYQaXHpO9TtOp6u9t2/g8V6UR6Mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
	b=G8pgZne9/kt9nmNTCcHm2gJjzXgKT+7Iiw7fhSCHxXR3d/pJP+d8ynkpDeQ8M4VzeeFT
	 yzrhpzq8ZC+aG9/6scatTpsDLEeE+t19Y99oeQQJXd8xZi0BqWQSmlS2tyLddfnZK4/W/
	 /LAKPP5BARgfQOowdrRpZFVGk+X6xImoahbPTm99kUWb9auBs9cYR2zfvuxIfPX57Sjd6
	 fVWFxPBEKRsofzO+BEgM29H7zBFhfg7vjKaR9gVOGqzw0olnHdxWtHzOmcCwK3jFIAOMH
	 I4GZjJliaxXMsIK5Kd+qjL1nb42B16NpKKq5wIJL4YRUvTq1YV/2bOwBn2iLfJoMv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB15606A32A
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB15606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso532641b3a.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 22:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489058; x=1798093858; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=Kpx3KxLJjcKGxDCGXwcWBNMGe0/ufTk8C6jQuHHPBEXn/xpjPDrN5A+movZ15PTaz9
         Kz8el3vO1D2QAEh1LWQ2TwyYpLgOgJDchpTcKrFHSMwknhdJQdUQ0QQyJYQcLmnOuNY6
         qZpiGXg+Cv3QnSI7P5cbCzPFlomKNSoMPHI5UStV1BfWar/T+Y598m4Z8igZKBBitX0G
         MKE0NFQVgajzOaVm+3YXdPYPS1KA5kpu3Dt94c6xWxzXa/V3hxEhsTydKpXqbYnj4OZ1
         iH9BmjmXJT9x83DdExkcFKsq3YYFXrSdkPJHR18+aMpjUipNGX5sqAlxekcCVvjltBC8
         56GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489058; x=1798093858;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=LAPw9HJ9ZxHTMSkMBZ8ZGLW8uTrghoRuvdQGXxuPWIJBLz3s8oygEsPV7ZzgOUb/yh
         xZR9IdihioHdmWrb5+zRxutuYhl4fnbW3rYF4AapLmk1XuwhIqfh3UWOGxN7dOzpja+g
         RZ250aTGbC+UTSjbaOoJwLLcUfapZ2Rp89hNqXafLi62Tumn96Giuw8iSq99EZQfH/uG
         uaNM8xwm2cjEZcPyG5QP2OVLXnWUp0GXm6FwzL1mGu6k2dae1UHabZpYn/JMyxFGRJtL
         e4QdQ6KHBSDmaSfws+nMx2nYR/loKq4b8x1QE+H1Ge1JswtqoKnUsefiaGca+jWOolfU
         TE4A==
X-Forwarded-Encrypted: i=1; AL+hErHW4HDxCHpt/ZYSlOcA0h2KU6BdEJc2h9SPiebXcPdJHDlTs3xe0V2ggAa7/fGUdTdswdfiVsus8e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uETqCN9RhnBj43QyamszUkJOK6XysYTjg8dSCiRcaYTMRS2Dq0p
	zR/y0dlZ9HYwgkCgfp6k2dVWfktm8W2R0ew+eihKo2fi0Uv/yW7V5cRu+MNLQYUTajcLFE9XHF5
	j7H1QjVLBII66aqeT0A==
X-Received: from pffj4-n1.prod.google.com ([2002:a05:6a00:c2c4:10b0:8b6:29f9:ce4c])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4198:b0:8e0:e442:687a with SMTP id d2e1a72fcca58-8f212b9f2b0mr623789b3a.38.1797489058115;
 Wed, 16 Dec 2026 22:30:58 -0800 (PST)
Date: Thu, 17 Dec 2026 06:30:55 +0000
In-Reply-To: <179731075149.3136.8756434883537302489@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211021618.3608436-2-starchang@google.com> <179731075149.3136.8756434883537302489@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063055.1117134-1-starchang@google.com>
Subject: Re: [PATCH net-next v8 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	corbet@lwn.net, rdunlap@infradead.org, skhan@linuxfoundation.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All four points are valid; v9 addresses them:

1/2 [Medium]: Agreed. The drop accounting did not cover requests for
local and proxied addresses, and it ignored NUD_PERMANENT/NUD_NOARP.
Learning is suppressed on every path, so v9 consumes these packets and
no longer reports SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST for them; the
commit message is updated accordingly.

1/2 [Low]: v9 adds arp-no-learn-l2-multicast to the ipv4-devconf enum in
Documentation/netlink/specs/rt-link.yaml.

2/2 [Medium]: v9 clears conf/{all,default} arp_no_learn_l2_multicast,
drop_gratuitous_arp, arp_ignore and arp_filter in both namespaces
before creating the veth pair, so the results do not depend on the
host settings.

2/2 [Low]: No longer applies, since the drop reason is gone.

pw-bot: cr
