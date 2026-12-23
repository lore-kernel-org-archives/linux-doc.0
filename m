Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987156;
	b=p8aYlJ2emUJvBDQLn5J2uYeEPjzPCvE8bAUpZXpVV5gCYU+Qw8cgoYaQYr+iLBy9G2fL
	 0qA7dRoRD8iQrdH6fv3JA3qtdRuMs56aOZ3QMP3I/iZ/Ur2Bgeli0hDqgj7Igw98tY8Pr
	 1eA6At+dklOtdZ6nBNwgrxEaX2POf+VJ+86rKWOJSLh5kL0RsK0kCmNZAR8uTa8a+CDSp
	 q9DcjOuBfQMrwLewu4WDT811hPq8GBuh05S0O6UN2s9zafreMNcWCOJuuB9wo1YndZ/FJ
	 rZ1kOrLAMZyF0aJr3lWAZBPvln9il6y1UR52PucuNO/E6H6e51gHmyMsrIBbGoD4cRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
	b=EMMLccyuu4hGcI+4iN5Cvh2QMnPc87OpiIKuHA6qEaJ3wZ9M5tRuTZWHcfPXgfWPC7od
	 /zd0MlwhlPcudN7tjlHBbUqLi4ppAABJsBgd4CSRdvq6ajsWvqkhhd1FjAMUOZqbciHzC
	 I7iii5xwJCAh+JQyu2d19BqOCtc8XVN4B44jwgMnMY3A14MzFV8NsnWL933KiLGr50iJy
	 hwMVb7tSxhkqPo1fHrkFwvWsP0NsOFbvrZrXBTyVrFK9efCJBNqsiViZGzWBd9iOX1iPe
	 tyWiwiMQ/a0ABt4blKARm6IzV2dyupKrJHMsRgtUZ8utqIGCMW2NsSCX0giQf2azvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjxuqAMe;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6224C606A334
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6224C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjxuqAMe
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so2917389c88.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 16:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987155; x=1798591955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
        b=zjxuqAMevUTPO55SmiIH7sr5SZ+jXGXAlg9Yw5e/NWCSJAeTEiKcW1rxpFrIGU+pYJ
         jtLmRsRgdlqh9S5Ck4PIDZoxfo8Zv2z/jsTfkVKgMb5SbkQ4U6l90T+tqCMqNsEp2Jxy
         5q/n6Tl5L9LRgOks3GoFld4AYJVAVEdHx2bJLeh6/YoQ8b00BdkgaOhJ/xv/UcjyHUcK
         wO63M0LPBl/NDjv9aDS7wbYe6C0msNS/XFIQhmk7eN2YU5A9BDwaszCSAbc/SygO6qGf
         o7GL276u4vZ10EfFmF9lWlHoDvm6iyZRpxPXlg0fbEmM4CuBNQtbww4D0ad/n3N7PGsO
         i13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987155; x=1798591955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
        b=mJ4l5yzo0+VAvFiaMoQZX3K9yIrqkjT7VP6T3C6EGgikZsrWES1KBB8mPy79unzKMC
         njsWhUnSJlbVNpfJ1D2cLf6JRl+hty7Rxb4VdG+CnRVXG0NWdC7jDGyT3uLDAQkWbV1o
         AqrVO0UJ+hTJow6Xwq2BIurzecDDDpF58z121kd67XNNuO06eO5mwScH09isc3oUWSqq
         QWrWvygf7fPzXLpYK23O59U9QbF1PB9ZO3/oht9Q+fjb950wbunsOlj4HdWvl+V67zUi
         J9cO/ubiHHmgApQYaDhTIix1iNLuIvayltHkqhscCbmUZ2njT+qDVK5YB3kjAcwhYadS
         hUmA==
X-Forwarded-Encrypted: i=1; AL+hErEso2OCFKVlw+LERZlsVC5C9MhRf9Ga9AMOUioz31V4Li45DE8rbG05a76XqqvX6FLfUsTniCwrq/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwe7ZsbsvrMNHss3wOzgMbK5dgr+vNiiAAjYb7NcMaCs13Lb+a
	N2m0shfZnoiaRha+9IVM1KlKwMHBTbk98xPb33CWcGHsH6pSeKUwp+nG
X-Gm-Gg: AZFdTZeUXzgml3wT/IwHDqwjRZ+qsCMLddRl4WypVd8OqroB283JipU2U9uuP7wCfzZ
	C4/HfVNPV+Lrw1P7tmeRrdhEiLFWV92cTdv47HaZ9P9ZZqjmZ/yQ8r6RLAC1NajxjOBNRDhWGxZ
	1KvTH4KUFXQwj4iQI3sVezloNjIaVhIW51GYmnIG7yGgJDmv2zkLVL4998JoxeE6uIVQ0bdgiXi
	XbwSNq/MpxUDE92x4A5qvrliYjOdAFI9uieGQh/KPL2ul8czNQ//KkJnJkR2z05UtbiCF8NFwx0
	RlEFW67UF1PUk4tQ5h+POW36SXSQ8A6K62xdSCmTX2H7X3riTMxHJ9Y/Jr9riMnlEHhoCOqZe0R
	OakDT2pgtXWMwHyrCvdPWeL3Yadp6aTFSz3yE1+VzBFv1TaKLJuptsrhPeMfgaUrGm9mnStIc2Y
	DBcCEdzhgiqorvRXh44HP9Je8hFU4P5iJPWcJ5kJDzvmcfknUW0Q1gVKnWNGQ8Kb3ZUP02xMWb2
	X12B4jfXbuli7vwSwMnKY+qkpntTOWuYQWitZ9V6eYHQiT5zLTGGFbw80nmEkKfd9pcqrrxlg9U
	Vpsbmbru85aw7mmUd0ZMENnmBiaDRLyo0Dor13ubk+fuG2Q60mTb4mAJ69ryftE24P5DA1+jL17
	ZGSK4DMzaefP2O6B1ya3LA8oOTfuic0o3lDoKaD5G0e2RQu44Ug==
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c9b7db2855mr3935215c88.15.1797987155349;
        Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:5c70:4857:2193:507e? ([2600:8800:1aa1:b100:5c70:4857:2193:507e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm39367145c88.10.2026.12.22.16.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Message-ID: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
Date: Tue, 22 Dec 2026 17:52:34 -0700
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
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Aditya,

I retested v3 on drm-misc-next faad4f9ccddb with the same IGT runs as
before, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v3 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v3 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

My Tested-by stands for v3.

Thanks,
Sidharth
