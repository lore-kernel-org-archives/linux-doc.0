Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023378;
	b=EUYp+lL+vzqKPQQp0bkUBmaezY3lagl4S7cUKpbeoyZQT1fmTedC0iASg6uPtyuEO9MN
	 I+yc6yz1VbB8XxX9r2bjgOnrzhz1JJR8ujAN2Qf8GGNA2QUH/y22fb+b9zlp/Lg4LpWXo
	 q9QSjUHikYOmcoiPeOfTPyX0nG7iab9iZl7XVRnZRA8myP0J62IUrovQ4vd0k0iH2AkMs
	 37oUuxTSuxRrwpATX03Du3vv6ikh6z3cGsmbowQ62aYYdKKT/X9r5Lh4rxPo9be8lVNq1
	 Hi33v3ptFpv4JcdpRAYRjsYWfalKl3Jj7RcRSwZv0u69+sAwlv+5UdudJ5JqA4HXe5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
	b=ZLOshU1C0H+EUsWFC/aG7yCZB7yfvvJn3T7kXM/5e5P66qbGNhk8vqlTIyltakY/aOmh
	 eIu3b4/J2Ayi2ipsJNWNqkRH7w1Av5KopJWGGc1+N/ryetgtb9cCtZ8JXX5lWqk/XvqfY
	 /HCnSlHlA7BSHnwC18r7eyv4ZKYBGPg3zmX6OrBYpbjazxXU+BbmazTMpidh+ZZBvEnhS
	 5PjIcJvl/ACNPzbSZiNRs8JvS1UHaaTviZKUN9rdGgXjyS8iKdNL90X8H++Weo4GxBnuQ
	 H/OfYx7MyBrblxKmefNkOYlB6hITtWMZ4Z7hF4BT1THDRN6uliNrfjsKNIc3h7VNe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7D7606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 07:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7D7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-14394530ec6so4837699c88.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 23:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023377; x=1796628177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=Wp7fqulETgnJvtJjW2bH6c5Tx1+QrQhKbYHAOJ7QTzyGRNV1S1f3NM3q3RT0XsrVSf
         R9ra6+Drj/AE6qa2siZWBfT+BZk4HdxTrcbDqRBtFeO1D3SkFP5h94khO5QKoKavBnId
         zKHslPHECsQUI+8gUN1/V2hFfMJiq8kAAQwfO52P/HPnf/mhNA+BqKcsDKS7yIojfPU9
         WkE1eHtUoTjyRzm3lTBySxorn/pslcJuv1nwdohY91w/o4zfuR4sLn/w74/4ly7t9Klr
         9/PFneI1C7t13rfINTgOt0BPb8bknEL7PVm2G22QjWpgCtwITvnKEU+ZrQgBr060W1dU
         Txkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023377; x=1796628177;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=gwSsMbW9PkA0RqHVSDccTJbzbJPWUTz+D0Dhdl+Zw4VJDconnp3bRTXRjRfP47dhE3
         uX5ZlTTdPQVdqcoHrXTyYxBhUSwP2J9QV718ZHAnVc7SrLfJmLmDKmascliZlxD1iAE+
         QL2ZSMxD+HlQd1vT/IhFgDcKw3ZiX4fAJBj8CEDccj8u5z9/f6O44wtJiT5ulphHTyKL
         J/wCxTUNEnFLpe80ljNOMCJFF1lxvRxgTCmccFHflf+c6Z8EX3kjsKl4ynHQ9eeQhARn
         4E3g2AuI8KHb8ndrqzAO+1QwWP5h+DDsRs1cQqKgGyGFwRnejD1+8biQQ7JvZNK/+HlN
         UC+g==
X-Forwarded-Encrypted: i=1; AL+hErGRV881YcRdhgDjXgfsdCwN6cW9Fb+b9zUUnxvhYxbsz8io8meWyV3ZmBoB3ujjQjOJBBcWukc5qSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M4awuSOfjmWQmsSHYEkmw0QZyELNYHNk1iUEtLKYUkFBWr0yx
	dWaEHxE4ZuQWTbVMuKPwywPUccrIEupSzOOB+Wlk0PSiq3zAyUOidF/z
X-Gm-Gg: AZFdTZczmKmOwQDVJpbZ5C/AJ4rpReHfWFLyx6y5pix9D+22EXRYkKxMHomhr+lRqBB
	Wpr6Bhc9aHkcwJh+jQPJTGolkhK08pyy0hr6iF9vF6OyCGZGts9cjBlIDa/9Wfp2IgQudjrxeCN
	pcNZ8XumqQEc3gJEq2ET1L2c6M2rW74TrBSDGDQpSj/0C5ddpZyIQSmEFKhfxR9qZbSt36R4Wdd
	Cb0749hSzgyDxon/j1eHFj5HDljkxQXcZ/O1wUa17FOqaGTMNTixZZ+mcS2cSom5CDI1eI3tydf
	vRgOLp/lJtLq+SHJ3uV8cM70yGjlmYHGoINiVHJy7hHJCMxj43TcUQziMcx1YqzotvmJ1Bsr0rr
	Wm9vmbdnq0P4BG7EhMTguNBl1KPtJfe9oWHRS92UUd1hvIfzUedMvo3JfB7hI3IGW0rcmPl1Qxw
	PZsEoNS3fcAdYwLVPqPYJMPO7yQ8TgvQC/bUvL9qQZVHGQDTc1r10JTL0q4UrrRL4dKfTAq/g9F
	ymh4DEPfYUv691zjOlk/gHrKQNby0rIDPkGZ7658VMexQxifaCxgp2i1Z9tVqxC9qAFOOHnFHDs
	Qodo/3OlGvdTRBC/OCc74tMK54RQrJTQ6JViXT9muC5eiiJc+b4YNGvS9WEg8BJhlsbeZa3sXCa
	JclaaNMXrBw==
X-Received: by 2002:a05:7022:ea8a:b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b5569050demr31002026c88.38.1796023377334;
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm67694270c88.11.2026.11.29.23.22.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Message-ID: <8993f1fe-df8a-4ea1-a49d-80bbb4e1bca8@gmail.com>
Date: Sun, 29 Nov 2026 23:22:54 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: Re: [PATCH v2] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Mingyou Chen <qby140326@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <0da43a8c-1755-49fe-b8e2-403489297f06@gmail.com>
 <fb4e0678-3028-463e-8a8c-1b680e40c4ee@gmail.com>
 <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Language: en-US
In-Reply-To: <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mingyou,

> You could refine the patch within the quirks system by adding new quirk
> items.

Thanks for the pointer! I've moved the HPT support to the quirks table
and prepared v3. I'll send it separately and keep you copied.

Thanks,
Bozhen
