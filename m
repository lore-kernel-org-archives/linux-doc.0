Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370307;
	b=b7Jy4fEYam+GJm/6yl5mzxAJkBG8nnURVzDhcZG5MLzLDtZFVXaJQzAu31L/9bW88Dvr
	 O+Z0A5XII1wcbHBJ8dPLZZ2l3OIl0Px2jmj9rNFudZAZfWCR2EHXtlwdrBBH/dbPUnpEk
	 nYxPGuFhsnyqFQKXiW/wWHrDuXCQluppw4SBL5tPlLTG2ftJDabHUr1Y2ygKNHWggj6dw
	 kRz5Ja+tmqBaLqEd/vQGCQzrtZ2clrZqWZX36M2JCSeNxrD/B37X1wrJgGZO02o+UWY/t
	 KdIrb0cnolpSLjNm8ZZqbJ7WzF+KvQhugFKu5heOmV3CTCeBskBx2eTztH/13jFgfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+VS68AL8n6ZUlEuoJwZ+eVKG6qY4FibCUaQCvAc2Q8Q=;
	b=w9f73QsUA2xC1Y/VHVFJ85yPQf6w2tg+Jl4VcWO+MfFrrvojfz6M929W6awAVxatlrR6
	 DlfJBus2mGkliEjshW9N06AUaSF+ee5NN2DLYpjL2ulbE8B4jGvhk3Qsy3vl1pyJNK+4Z
	 VFIdA1/QzQRnc4kgacapE82acnO4mzq/VcxTM0h+QC1nvh5cC76gT+hfZKsVSxZ5WRC+5
	 x8FiScD8N5aIRJOYuGXLrWZBCqCqSgz6caYfKkHToFTIIPMfrdUzVkcuQsWWy6RTIozhe
	 ZHoktXQbXumpliniHZLDYMZm7om6ana9wx8u7/aODSORYQ+2UJDBsmfLYt218L3TMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgSzLrj2;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEB3606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 07:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEB3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgSzLrj2
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso285429a12.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 23:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370306; x=1796975106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VS68AL8n6ZUlEuoJwZ+eVKG6qY4FibCUaQCvAc2Q8Q=;
        b=FgSzLrj2XTSJ/6emm42hjJUnz3RocP5GeUniO6cAqdrCEFDaBWNYq0NlHWdkojGAYh
         Kbs0tXiLTwkKoLLaPFBNlQWhvH6rJ1wcNcXG2bcE8CRVllHpeoLPD4bjcAFKomykTdfK
         ZRm4rGVJ2VJdCotwUuiNwEfqjE+5BCtXUdX6ohSPKbgjIyy013E7mGyHbMl6ZPP+xR4k
         a63D5FZtLLD7y9VlWqk1fWv4sk0kwUwCVOGI4H2yWsXeD95RFLkuNX8gyXBh/UpGgDBu
         TuKLmD0WLyml4DOWR9hvXWdZyvQo48Z0IK+2cqgZAJr6tbdKY8iFjaD+CAeTy9nOlaQQ
         15VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370306; x=1796975106;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VS68AL8n6ZUlEuoJwZ+eVKG6qY4FibCUaQCvAc2Q8Q=;
        b=RbbSZt8Gn3bmwpUEc8C1zekWzdrbjI4/EgmVyk84FWIiZcyiWIBFBxcVqrWXeUYJeN
         WJLmCOW2pBrQqeoZYC1dulL7ZbmtSlOzp2YpV7GT7dnUkEVMsvz5VG/sLhYR6URs6GSp
         Elh1gXAp8WE4cNOGvgN8i+kW7sep0EkrG1/fD/SlUPm/gKkwIgZac1f0EANm/t3vnA7p
         EWnOopDPl5DHzGHJ7hXhrvzdaBLRRf4SFLpYgVL6FV0etJUixuASxGCStWNuS2dtuSds
         hkRgGbsMXoWVdgJ89R7runyqKmxNgirajseb1dfEOOBTu5uVDV9IsUzas3hhFzCFeMkk
         4wSw==
X-Forwarded-Encrypted: i=1; AL+hErHrJXQ4L320jZfcBmFJ+PTPPOjNQCCiUe9Ojv2TkcNAZO/x/m/QYrQY5r1RBD1uomUMuU2IWmO2Xw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JgNhTVZFGzFZjtgOWXG8jse6JNWpa2gEulCTC9l7fqX13WKx5
	+fzOBvu0JViqdJLjO/W3qY6mqwAtHR7JwVgDLYxh3JK8Xx5MfTHmgoTD
X-Gm-Gg: AZFdTZdIB+JJUxYnZeKD/ZGqYbV+uze7IF+ZVe5cfUYJUeZ1TTzUtn7AecrCCxRnge6
	QiJvrGzs2ukgnZsl6mjyiDTtPp4WV0Se0RhcZRrEgThmG3bQVeLuKaOJ9DkH0kzC5UE3DwOdyi9
	b3nvgVu/EjzFyXFONjfpOUBrRoO54KboMf9C2ousA/dZH9zT//uhSfuLmgTTTnd/9Mgd1xwdMg5
	MQErWHHAiL97cdq6CUvEshThB/PIyly/KmqMnjcXIzQ7dpEtADnbg8ofSck588l3eIzWIvHmL+G
	WfvjMC4PX42ZWE/xdZcWxVRvkDcr6Tb261zpBmJqQTIuYeSgEiLM0NO9oiWMr4FLlMydhwX7Srl
	Bu1jxsgXlh7tjJ0uyQuilpPuqn/yext0mDBakljxK22LmNtERJS3Asvp6ifNpDdbdWZy6quTkn+
	+s0nJCgI3SNjflZdJV9M7ELefoAF04bL2IyvTDUnzMpl9pseceFILt4TZ1UJ7miV2TvEbwAqQFY
	fg626TDUvgWLGUytIVL+XcQu+OKNqgJb1iywTulCMBk9iRlf+2eRSJsbLUORdbcqNq3xQ/xA7xM
	Wgp7PUKEZ0Wd32iN7IqaKhDAEuCw3flJ2veKE3+97TZWYo7u/Q==
X-Received: by 2002:a17:90b:3c43:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b5e06986cfmr938874a91.51.1796370305874;
        Thu, 03 Dec 2026 23:45:05 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de29f8easm1213000a91.1.2026.12.03.23.45.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:45:05 -0800 (PST)
Message-ID: <aa3ddacc-8951-4583-8cdb-8b8f3c13ecfb@gmail.com>
Date: Fri, 4 Dec 2026 15:44:59 +0800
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
Subject: Re: [PATCH v3 4/4] docs/zh_CN: Add botching-up-ioctls translation
To: YikunWei <YikunWei@126.com>, alexs@kernel.org
Cc: si.yanteng@linux.dev, dzm91@hust.edu.cn, wy@wyuan.org,
 linux-doc@vger.kernel.org
References: <20261130103148.3774-1-YikunWei@126.com>
 <20261130103148.3774-5-YikunWei@126.com>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261130103148.3774-5-YikunWei@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026/11/30 18:31, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate Documentation/process/botching-up-ioctls.rst into Chinese.
> 
> Update translations/zh_CN/process/index.rst to reference the new
> translation and drop the item from the TODOLIST.
> 
> Signed-off-by: Yikun Wei <YikunWei@126.com>
> ---
>   .../zh_CN/process/botching-up-ioctls.rst      | 186 ++++++++++++++++++
>   .../translations/zh_CN/process/index.rst      |   2 +-
>   2 files changed, 187 insertions(+), 1 deletion(-)
>   create mode 100644 Documentation/translations/zh_CN/process/botching-up-ioctls.rst
> 
> diff --git a/Documentation/translations/zh_CN/process/botching-up-ioctls.rst b/Documentation/translations/zh_CN/process/botching-up-ioctls.rst
> new file mode 100644
> index 000000000000..d6d1a53663bf
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/process/botching-up-ioctls.rst
> @@ -0,0 +1,186 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/process/botching-up-ioctls.rst
> +
> +:翻译:
> +
> + Yikun Wei <YikunWei@126.com>

Hi Yikun,

we don't need this anymore.

> +
> +.. _cn_botching_up_ioctls:
> +
> +=================================
> +（如何避免）搞砸 ioctl
> +======================

take care the semantics of rst format, '=' and other sign has right number.
I didn't review all others, but please recheck all of them.

Thanks
Alex
