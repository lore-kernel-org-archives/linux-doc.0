Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491080;
	b=w7ZPBJGn2IEPgCesBj0mUr7JMGNl8HZjV9c7fzrpLqAB0VAE8PmoeVQEJAqxo47NNfK7
	 bk96v06bxhMCnQA2mP2Fh7kz6YgDjAFUzn/OiGbbKkLrPoY8qtxN3oaFCqhkLrlIbtHrj
	 +T33rK6yUuKRK52u2st84ZWFwAOBtewT12BVHh+C14UvX4+GAgP+uZF0aVXCP2baG4Rdn
	 aIr6pXHu7Hbd6UUmb4p7/OZdQa4mLbWFY0hqsibFX4eRhJuo4dGeKO2PuS0hHuNH/8ipu
	 +fPtYa6hdWO6heMKGZYmxSbCUOAsAI4ZN0+w9QlC3JBH3YhA/Ye7EwefHERwSesZHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
	b=IrKdtIbviSeHWfTr8a8/aE2L6Fb3+TFeNKMDoKnFwvy/OQAQ3Z9GBWcdugDRDQaxMRs/
	 EKD/MskB6/DlzSpSpY4RqpOPFwhc7vSdC4/03AGvSox3qKMnk9h5H4CkztVZPIYv01QyY
	 5oqPlnF1NlhVGw6fmx6nDCobr2fj1GwRJIQ+cbRlbHNN57TZtkpMRIXeBCyqVvu9P+g5b
	 okhX4ybOLT7KBIM6cDhKrvBUNHFv7bjYdsHB3PQjg/rfnyQTLUgqotRajD9GFwqktK2+o
	 gMI1l9jUdsne6r8u9K1gE2Wg8MJz3CJNm5lHqsODviuveUmOX1mjdWqBY8ewM0A2kkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="04C07u/G";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA71606A330
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 17:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA71606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04C07u/G
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso15578275ad.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 09:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491079; x=1797095879; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=04C07u/G5iRGN0fxacUE/PlHV6FPOsOyeNpgDeyhdTZ/FYqfA+VMam6nF8dwRCOTry
         0a6gsNAwXhYK4kmw+jH0Vr1oW0gcqE7EodAFb43gPpeb/Peezn/Db3cyqsE1LNoo4Poa
         tEdEoBjioPWIQdfqPRXrz+aAa0bo/H38AwQeDm5B4bcdJejWlPKsMVl7US8p/Wic8neb
         F6lY6KrS81X09nf4sKzVQIPxHwdCbH0fg9qzFgFlRAS5Woqv5BrZZiEcf4Tv6APR2SWK
         Hmn4aec6F5TSWXJmXVjkf2UwWj63a1zLIq01zjyTb4tfrD6fFoXx48rzTsiLAk1kfpfE
         BxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491079; x=1797095879;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsKQsaTOo4ovzfxWXsgAOTg8i2L++t4ZOhM+1sxyVwY=;
        b=15EaR551m3/6ZL3PKm66j4qsMrpzmjXkijsDIwtMidSDNdPWel9GhOsGngYG/hq9YL
         1Xt7ygCs94F3jjlT9gYswqzQI50rARpL8ltPX3VlMyWAglmzcU4Ra0ErIjGIbUPJnkml
         RhyPYen+GVNmjWQ49ddPK1FcCX/DnrEpV+AMTjDbE6CURZzbQtIDx8v4Y2XgvJoy89mc
         uzShjiUtqqcgzY1AsG7faGQ93dV0F1VuLbZGpT9BFFK3cp3vZiNW+6U330bwhWlVstnO
         1FWJXMioTtnW01klubF3/tONBKk9EeZdCBUXA2qp4BVMsDs8oE4rMHaxyngQkS38JD/F
         vA1w==
X-Forwarded-Encrypted: i=1; AL+hErFBBqzV/uUkr0XCFJYYwzAsDF1xYTDZ2wCxQBwxmFTnld+seK7wbI1JI+vzgz3eQIbrxvOzF2luIHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJUOrbtEa9MF98GmmsNs/PFcj1mnZGjqYEQbA54p6SvQHkECuC
	/f6vTHKG2vd25+ddOXczWzEFRnn5/RW34BRaCN2Ck0e87loRnUB8W9/M
X-Gm-Gg: AZFdTZdxD+KJcf63njro94jiYoPzs2wppcP7osoZGJYN15k8uuQ63Nn9J1nRd28DVBT
	/s17suJ3E8/KnIFlKzhjyWww8Ggpux8+eKPKbZz5TepZjBY480OsSmnUZg2uwcu63nVFjtqgB/j
	31zPVeztl5exS1B+cZKl0afWIieapzU18vEz+4CRK1B20mAJlqv+LoLBR+lbba5hocdma09GiIX
	Rjt0hc1S/QRet4H+d2sAMM9PtjJeidU+++kq/ULEsRO5rm9Q11NqHsSC0MdBQnTaeaf29VM2FDi
	JmrIOOi2oJFPK6am+A9FLC3qLcxnQc/MAawjt72o0Cr6l2FpdMsHyS855FWJCatAQtE0mN8K9tz
	/kA+d6A5/3oCIHU/v929RVEs7t25c6X0WG4O7Sacivr/+p+iXXaS+7EmCP+hd8ax2wPCmBWNvlm
	kbgd+nCo3JW914I9gdEeBMv4UTXCtldFt6aruVZ2gzNY7TdIlR+lzT5RB0fwPosjKW5lQvTXux/
	3j83Nmdp7N0XsxzDDMi5Os/CBW+SK5OH6JpsG3X+TvDG8i6k0XszfK/Pdg0A91pvTtOpYh0XPKh
	SyyACpN7oZvAxIT7d2U1mVYhJuHmJ7seTiPa4DwQQn7XokSE/hi4V3XI5250nq0xLizicteuX36
	mc+F73dEqdz16LLOzHj+dULkjkRKJ7lIkUpzFVFfRu8J7chlSvd5WVJS/xQ6HbLMsBO05TUz3Hk
	Jw8CfLay8=
X-Received: by 2002:a17:903:2a8b:b0:2df:aed3:2ac0 with SMTP id d9443c01a7336-2f1ba135b59mr59004255ad.10.1796491079296;
        Sat, 05 Dec 2026 09:17:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm28940535ad.43.2026.12.05.09.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:58 -0800 (PST)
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
Subject: Re: [PATCH 3/4] mm/damon/sysfs: support LRU-activeness based DAMON
 filter setup
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087825.104719.3685824866672489095.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-4-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:09 -0800 SJ Park wrote:

> Users can set up the new type of filter using the existing DAMON filter
> setup interface with the new keyword.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
