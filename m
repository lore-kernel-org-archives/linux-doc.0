Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178365;
	b=sCJo/cgnYQfe3nP/g9CnW1sn5+ox3ZLAHx+ZEaf9arGp7VSmjD/9FDXUyIeKgd0EGwMp
	 u02GqTBA/lIdwDkHCikfni/rxQBJ3ji7HzRu0em48Ia5y3hDczqY7KUVD715ZyVzY2f/u
	 EtzN0Iq/rneV7d/yWZt8iNnpwFGxj6QuNm6EsTbhumxrVMnSZJaG8ukj8fgaCYQLqO1yo
	 bK/nNBWQENFMRhZaBnZMHuUPdv8W64GRPRts8O1waOsONN7A5DTrJLrDEhog/XNLqHtxC
	 tkRTQZjYl4dCVBn8XvNYRvzZTSbBRbrKsCEgJS3427klCT5Od2rMIOwCAmsOQmRABRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
	b=tAL4wtJ5s/xJ3ZHWmD9kKszcavjQmtBGe/5pwH2zXVHcOXS7yo37livKqKy7edMKDnKf
	 ioCnoL2w+NWPJjMtixSbB/daapLS5lLq1Xna1u/CA6VXzw4NDxccXaI4DqtfoIP0Wfmpz
	 IGIHGl3bJO8mDU3vFAXKQCDgx4TmgLzLZerUZcXCtkulFl6rkbneItFfRPKi07DSkhC1Q
	 iIpGnV3e70HXY5C5hryl1iHv/v1O/fbQmCGURy8SjPTmrPrVEdP5iG22PrvwDhVTGeQfC
	 B48RwrYr1DgGL+8fCk8b5/Lgiqu4sj3HNJlWcE1WTqS5LealN1S4zv0S0FEU3zWtiZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6654606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 16:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6654606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fc7e8596fso4510481cf.0
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178363; cv=none;
        d=google.com; s=arc-20260327;
        b=Di/iUz9Ls5UzitroLVzXVUmtz8aHcHXU9UY6wDRvrXst5/h5pKXz3FNGkAGTZxy2Rd
         lZp0oSa1YGTPlVeZpu6K76a90g8wQC1deFwASFbZU4ZpbbJg7fZDiekemxgn/Pr9FB7T
         zVaGJGn8pOTRlDDSRpDgYJ7Iqc/xxs7BGNBSGy6HYMTMGfCv172V1cElnTz7agtQPGdr
         RaaLaHXDADaWkeRW4xsKCcHru9lqaij5jS7bGEHmy2JGilY5mb9xox+0hO+ChlZknS4S
         Vd+QQKWMWcgrFeEqB5Z2dqINTs6IJqk3sSzpCdoe6dfTWIDCBc6pwv2e8+8mEIjPPUjF
         hPlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        fh=JE3u8qrzThsA2ONJMxylLh+JKHNY8tfl1lHMsEg3uxo=;
        b=F7I8YVQt30DrnDtiW3dUaQmBNdL4FNzBAu+iudHGAh37a1jIgfWjSOQfhefIsIwHRe
         4j+mms+UcaITn0g1RuHTQfL2Q0OZVy+T70nmrpzRsC5vhOiUpv5f5Qojl2hla4rooNiB
         hr1A7Zi5s9gtxk0GBc1SYxJCNrG1l8sd91+ntbpitQVuw2CrsyQ0Qh6iVgS7Q7hhQjD5
         bAmKojvApK1m7XEFdFilkzlFqTOg2xyM1JQXpfCSbIPKIUbpCj2VE68AyaMI3YB/AV1z
         QMuOmOAWp8Zhe+XGWqREI1YhONi6qAgLvld+RCHDdPFdk8CnsmBy19eTGylJTPovuEQa
         jaYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178363; x=1797783163; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=byp6jcQxQsJkRKTadYiUzudhUmWVkN45lTLBJomguhhTQjOWPbQhWwxQ9U5gLyHT4U
         bmThLuIQxzSSX1/BFbyhk7PYN2Uh1BQKrGjCBR2rZOR9RYs6AGwPTQsCjpj6Hzu1rYWF
         oEDfxsbjP+z91Wg5zfR6ZTyN20ESYbfis1apls5AjLEjNCHIplS2/pbAAML/4RHQamaP
         /FxP049JCXusTWQukFifJltSHO0sEpwFRpKccL6jjR3aAPd4NHtgwQt131PKSE2fxUQu
         mu1ROS03JojSl9QiQc+x3rRdFknuoA8GXY+cAriNA/n8t9xxYJ4fpzQqKuq7TsAvTyua
         nKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178363; x=1797783163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=K30ZtVIWOUGXCIsEMXY3RdeGlRN0nfxeQMbUM3xXERurZVHlCsYCrGTersBuX1a1VD
         S1zqIsfRyLHbc5uh9ZdC10nNvF9tyTeCXAEm7YIDVJiTlyF9iTSfIR5fuMnBcNGnQg/q
         PSz7OhrhWwBPK+LMuhUzq4CzW2T9Ae9qQ5cVl1t9qEUf+kCuZNGKA+UR3djxpySBUG6K
         ot2qO23lRLQLfSFnuwBagZ6dU+N5W97/9RyOIgcIPfPwl91uqRsdhHw1ObPK6D0jTlmt
         cB9Jthv0zyGQg1sVhiD/+tCDCatMT3UMSuuCX82bKrsI4auAPg0GtuW+um2arHEFamcC
         hA6w==
X-Forwarded-Encrypted: i=1; AL+hErEbkixStgKiNGAkIpzFJ76XiIMKck+ugEpIRZuDhoG0e2+qJKlcF/31SvyY+xmRQJdZpKHjiRy0XCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wg8rEYDPZaD+8N7/wwG5kRANXRg43WVW1BaCprvaQk2zJI5lq
	EXCBWNoN/+SHaC8neI0CCMfzE1ci9auJcZSodr+6ujhvn6w3EzBrXpSTfAC9396lYQlE9u4Oy7n
	+31lMWtUwU5vhEM0KKPg0rg5/CGyp2datbZhS0cg03+2pORQ=
X-Gm-Gg: AZFdTZcnd0dwXW1nQ9jpff7eb3A0j7BMG+VEpc+EZFSE6svZDxQo/eFVMQnxO1EjQoY
	E//DzsSD0SyPstNUV2hUK3igD5kJGmlYXlQd2BQ84U2jVec1s87EHoPN1Y9Iy6CzoIxuZv0Rqd7
	H8FvmKCkPJoyAej85qoEvkR0z2IB1ggBAtqnPNTkU4aAg5n3uGx/5x946rFA8WSw1yymkPokZjM
	IA6HScpfzeApDV8Di0tYcmyJ2JH4jAdQ8W1z46Q3AHuSfGArNPiAhY03LEUVVi0WSW/HLOMBRZU
	rBrUuXagiJiiHvy92bqMCVM5gCOf9rn8/gGVr2eNZvhkgEhIOHqj+QUmBaArs49Nt+sbhFRth5U
	a1BRBKh/ncYn+si0tzY4786o6uTABPYhmx25YtKCN8Gc65rkbBJ6A
X-Received: by 2002:a05:622a:514:b0:55d:3682:d238 with SMTP id
 d75a77b69052e-55eab5831admr66041761cf.16.1797178363434; Sun, 13 Dec 2026
 08:12:43 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com> <ax6a0ngjf6o-lwEd@qby-laptop>
In-Reply-To: <ax6a0ngjf6o-lwEd@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 00:12:33 +0800
X-Gm-Features: Aa3M54pzmMENvWTvhc1EeuhHQUCWp_av5S3r7SgbWBm_M9LJH6h7eVeve75BrBc
Message-ID: <CAA=we4_ZJHiLYqW6Jhdsxhq0KcA=aZ9JXFJAZXekO_GeK7rK8Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Yes, the kernel community doesn't accept anonymous or handle-based
> contributions -- the Signed-off-by tag needs to use a standard personal name.
>
> Also, please avoid top-posting on the mailing list.

Got it, thanks. I'll fix both in v2.
