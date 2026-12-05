Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491045;
	b=eMtxsB4hFXp8tvlhcvmMTm6q7o9ZpUgUYWkaTtJBPOlm2zvxa4kjR74ghGpToPvxa49H
	 CuqEPnayLvk0CHmmei0zORwZOLP85YRfsqI7LrmVQf555fSxM6IWzIdbe4Pn06hF/1w8S
	 gsEAtl/fEJsiGfjwoKNM0+YmXh++HXZGuuk+zwAbpiEpoe+QeewNoFDSmfT0x6APDRYuz
	 D6mjYwQQCmSUUrAHBhn93Mrs9sHTYE0CI2pCMsYOmLy+YMG8UTxQtTcUOZVRx4R3EERVw
	 7MJsoG0j0xpC4cQoRV0uiNzt4i5OAzwrxf1LpIaW4o6U5XryJ4hqzYZ6RZ/zpfm6M6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
	b=IxC4cMx7SsxTQMjZggoqWqTVqVsLhvBHmABlwJ7alYubBdZfGv5jri2Rd2j0kXJklZMn
	 HMwZ5uVBzp7wH/fOOijoVpmBwI0qvLahEeBWVkcWeKWWJXEIOypvU3aGpVz9ui7texMa7
	 K0V/XH2SxWIHd69+Rl1xwfxY8kF+T761AkWCARBmxkZqBJG5tew4SbvEeFRaQHqhqDAhV
	 fedp4HdmD4w9/uKjo8WfEVtzaxRai9WRQJQxJG14NvyQXZzL6G44mVeajwbCnSHyP9/1f
	 kiSZ/piSuQlL8tRl7BuQpbpG5xOx9alpLm4cDO6xVCnsCw9syRaPkUfB3CeOA/C7WoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tmUo1O/s";
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F197A606A330
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 17:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F197A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmUo1O/s
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so513751a91.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491044; x=1797095844; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=tmUo1O/s8YUOGgPTbEvz4rBBxH2ybxHB5eXafVyii9YlcCXVAvL3PbddzmslihdRWV
         8Dhgkq+wYwmi3S6fUF808VRbpKHRbGeOxSRAK9hVcREtyFO9LdMXuQeof1xHMJvWKiJg
         JA/5bJWEdsm7ARcGxJnIqhUhj1lq7jtbGk66FMWD+pHdI66N/q1J7y4jL/qrau/eMObG
         Tnk4Ns+EAPWYSCDXM5hStB9iAKf/7YZ3YIH9e69ayJ8lyLGRgsZuNCnDCV8Z+v16kgfW
         yjjEfqN1VRuQ3G2h2LuLMTFvLSF+9y2rAg2pTMpFbQNYxze2oYoVx/dfS5SeGSH7H0xc
         9dqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491044; x=1797095844;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4mtX29v9nr9v6v2eho2JaPE1PM4tGFQQnwzKVPnzt4=;
        b=OsecA/tTkCjVJAx8bWXKEZKvQT70RFZvalMkmt9loMcQLOyTp8FPsMxvxJKPslI3DI
         G6rmka3ZbabjrCZe3JU1u/TIMW3QX1mxgBtdZ19grFcoE5q6yUzLidv2wPBU21k3sOSh
         VN5cBrbNx62CfrDL+NRBaGa490BB0OSifPyGdHaOA7xv9z6tO87T6QRaNgnzMvAzjA8F
         ZIyt6civNe7ui23ks6b07S38vpW+uNVaPdZXdqymFYcPtFvT9ON0fiIAtRePIJCyQhzY
         uPsbCjLC/Q6cCfSOiqW/q7mpeo67U+wtr9Trmvz1j7iz0UnTzgdSLbOiVfwODDwZbQbi
         Cp+Q==
X-Forwarded-Encrypted: i=1; AL+hErHk1Ru6B0jVti2rFzlz7aZCUYIT03mLtCPV0hv0fa9wZMIcSgECP9kbOQ7+8oXG50qlyrNstdMI0nE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyquoj3qYnvWWM1UPAq2Tr1HNt9+lE00pvVT5JlfqP749uSoQ7
	asGO4BmXESqYWTS7O9ZqXOnox6DLxoKQcdMP/ktqJ6CF6b/WQ3Df06au
X-Gm-Gg: AZFdTZf1lOc8QInBECl8pbE40vULsTFOyZY6iXkNUHlFC4lIVLOkWoWgJdVZ2hd7u8D
	A6WP1FUMpKQcUti/i1FJkTNKg8TJYy8VJFCLEliaSt1OjdF3/ee6silBgRvxs+IRtEhph5AHtjC
	wG/vWkE9uFxeM9u37iTd0HtlQ9ULZmVxZfVJ5NtjEubnzxbB4zwTlKOWllPG9oT+xDvjIsx6D0n
	m+9abOc9A5r3HnyogKE7/K9pmMPWUhlceMNuqJ5vvEuqjsQJisnryD/OZxu/QyZCnkUoQdsNTR6
	4OPp5eyYsuuSlN4YdwoYyM+7CbRN/Z+wYl+OqzXPLs51+Z0A7+TCU09kYhoF+2ETdYlGTiuP+Tc
	6ZzOJHO4peX6xd0yZV5vcRjhQZXA+D+KkocifBXRP6wLbVrqY3WzQPBPHEmbe2qy9xX8xUPJNgm
	PABVm1T+rCozHvEWYoYUq2ODIOTgW+zIagkaQMKMGDaaDWb10mFaJiT00BHOY+QEYfTg2KhzZma
	Lx34X4A1eJCDHL3VkLNrkaYi97xuGBaz0Tql9dd4ueLF8DL8saiABzqlGeMzESUh+lOEH57JKz+
	ZHPpVnHoNl/Xx1Nzxb6/hLHjY5NU4S/G/3PMZyBf9G/COEXEkO2vgb9t8KpG1ZvsqQWkTxbf2MW
	+IAaTPIZWe3mahKXy6IIoZMTXIw+eGm3kBCrcdkjxxt20in/dzVxVrmIq/3m9dQ==
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr4981781a91.40.1796491044132;
        Sat, 05 Dec 2026 09:17:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm9309464a91.16.2026.12.05.09.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087800.104713.8569677960283294637.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-2-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:07 -0800 SJ Park wrote:

> It has no additional arguments and therefore no additional change in
> the core layer is needed.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
