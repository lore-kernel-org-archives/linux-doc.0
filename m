Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499499;
	b=Dwsn5LdDbIQIyHPU3yri1oC6K2AUsK5VziCsS3IbPSCozFwgNwFo2IdmsoZM/oqy3xrJ
	 xDh3AZwR6zJf/pR9blN21QZ3InIsI7rWsvF7XVvvdWjH/vg0RhuikAjbwzLV2bywExM1V
	 mW8o5JpFKJHqw3qFJBxkEBQOfZ2AppC2Phs9L4BxXweKoP5jI0sii9dIFZS9OxE3BRpaF
	 GAjun5G4weuVnvD8y2YyMcoydCJISj1ESEBs/tl1NNBWdPQyKTHFqr2TN5BEQ4gWGilpu
	 3hn31MeaYBAFGBA5NKX/VXuSdoOJwmxqTfB2Xl3h0t5a3B8Nk/9t3xA4O0Jv+aTSsnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
	b=kSZBj3vK5sKRsqBWDmm7wBCBqu+2KhSR/LH+t4SEERDpNjQGvApgpPVIaoIJCtXFFfCK
	 Tm8BDbYcXbEUFAOn2yMtwWUHlbLstbm18ih8boFy6dyMYTgtQPFilPjCEoTELzRMxhoA6
	 o1fvlhYqUXvE0Ugm+Nkw7LVgVJdvelMD3WwqUofWvjJzfurzSJCw2cyap2SxBzO7gytin
	 aFz8FLo6uwhB2G1RlfqnwdEoDMsHhS/vA7P2ZOGdCtEPFf68jUE/40OseKVZrCbd/AzNt
	 1ryzB73qIuzN9H9qRAmq6VvxMm9pllOnAbtoGQhhHuWQomYK8LzUfM6KvOWmrHjVfDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIIqGdmu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0141A606A31F
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0141A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIIqGdmu
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961bfe1a0so134564085a.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796499498; cv=none;
        d=google.com; s=arc-20260327;
        b=K7yNb1bIeEnj3Skpxe6eUfNJkYopCO9qCUHwbU27uz8ANiq1XGs/nCklVtk6GzmGUR
         G4e9W0dA3+WyWgJu5paTre09TuPlmL3hT0h/etMX+SaMG5d628W96sOUrI/u67T/gHm9
         9kFbSbM2qJTdNwIL0EMS9mnvn8+VNs5/LQJqI1KbdHf6Y5XpCBnnoHRmDGh51ub4PkAE
         HgLCnwmswKhJNW48JoV4zFxOaHyA5zQ1/it9uc7Z/ptI+TxkHqJ/W91SG7Bb3nmdY6yq
         z1Fuupa3IhLcg4EmB3DhK93ADEwUgdih2SXOoIDvk9Z7F7YDhm3d6SAh3tvg1BzfUY2P
         uieQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        fh=DKKBwc9EdrcgJIGbiisiOj9DmbIAJYtKRfTa0nSa4ms=;
        b=ciB+BKsW90E4Z4FU5vyOtEv9ZdQP6uza1KGa8r2yWh/fSFVmoXz0CHHU0hLxYb+68f
         V0BoSbK7tf68L/Y/Jq1TQG/+ukJiC5m/JQqX0IgB3bXwn8+0PKadE0lRgfsI3OjP9ESr
         Xdr1jb7FmzmTZCIlR7dODNi7evOybuoAmeTjmk9f5C29V2JRv2UOlNcLX+VrM1UaN5Uq
         dnz8Q6d6w2zT3bICA/CnHlVI9s+HgcI2Zdbp4ABPNYa8ekf57aTlO22f08cLFCxE9XDt
         /8NMFfoYpylo+iuBzZ7Mnnax8vUq7fOr8CaOLonRvsFcpCsOCZUEQlYGFB9CA3tmj+Fa
         ji1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499498; x=1797104298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        b=CIIqGdmulHnPTsA7zIMFgtEjAQusOUWpaLCDUZbPns3GQqU1wZJYl7IBpA+Kir1yhh
         v0BB01LH3cPvLGOQB1tMPkv3Vi+JWkXFoEnhxeB4Mv7Nnk+UTC6UITL4QxVZma4IxCds
         +tqU46KIFm1ZafoNtFO3AnQL26kHHJFjyg3zmY7YLT2IcWsHtpdPWmn17Zgdlvy2qx89
         cgz5lJHibb21tSrAVFTPkF+/AU5jmswMGUiGgX/DqnWRS0FEK1Hj9wnNIyqTDF+Ol8J/
         EGfI9PzbogWZWfNbmYiNm38oouR9wMYzFDZgz19nrKVL6LeE4dTGZwwgMZwntDyMLV4s
         ibnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499498; x=1797104298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB2s46sBQooqhZJiE/nV3/FPeuYgYbRdWk41ZE+z5oM=;
        b=HbL3cUYskd+jPiYg5T91GNCcmESRVA/rofixhSbZwbA4eIUBGcNnHmFqXwqfSUvPOv
         0QlQ42j13Z5NRjE1uepvM3zwkmY+tdthg2mOjalyUZvNP1idgTTG+O6GfqH+Gro7pggx
         hVhU+CxTvoQTE60qOzWQ50PKJyCKmT8//ZAJKYx7fw0A2DlB3V2AjvJhQt+pJTM5sLa3
         tk959w67yWeoxu79oGIksLueI4KYHrRpnoZ7v3/UPkXUjl6J7Xu4FDOipZSZrKomZuGq
         zGdzGKX/cgynh5ndFdd7C11ZYPFCoMlOfYC4HrN3zooKELs1g248M5EERTzMfq97crET
         Eifw==
X-Forwarded-Encrypted: i=1; AL+hErEf1NcZc0ukE3AbB2Dc91rXi34rqGo9S75BmIdzDF0909t+YLPy6k6SuLHJ7sAudWaXqxI+bfszZws=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbs45hG0UNVCRhjzJaYIWM6DqshtBRw7oib5whMTS5UF1/ltzy
	qUzH697b4Pypw19uYEiqcNvFT4x8NcIoy6rqG8hyKq5H3MsKglvhe0yYRB8fIQzyx0u9AlWcDt9
	JMldJ4NzQl86WjERzHtAuWjTKqLHp+zY=
X-Gm-Gg: AZFdTZfi8y+ulKOA4CN7fQ+WkVXjfoOaycOXag1vtY4T/vHcPmsPoh/orIYYmn7lefc
	NgmlKxifPa2/e+EbaGKVfblBzCxchP+qZLkCzuijfJMRFV0FicVmrSUpAme/wKYTaOwaR+IfMtT
	FHd+VmM48GyiGiy3YhNV9IlAxWjMMlBjlkYvo3DB/S8uLBGgxiEx9sAOqFJNcwXFPRa3qKV2Y+U
	/MyLtkBzv9wbClOiPp43b2HJwUj5BBNsAwlnsXac9xLZ3L/pzW29qIUZiVFzcjWxGB7Bbh8103l
	HAoET7h7jaw9klQfh3WDVjhxmqhQWxhBXUM953tnMrDOq9X/K88ym/z51wceH0CHcXBuonrhTyx
	WEZ+2oag1oQBuNjuNvu0YV/T9j8pReA0DvjiOGNLZcAGMzHCjAZpDRiMDg2RrVeY5z1cYSLVbXB
	RMerJDAaZ/yCCPLI3POSPpz6HFX/xeMczcdBvKPwQao+9sPKWZPCNfSFgz96moPG+cDFqYBx4Ft
	jfHSc/OiXptSseGAw7aBE+VyC1U/pivvgNQzsaByce85OL/9+hX3b3twg9m+uRYK99KnuGciZg=
X-Received: by 2002:a05:6214:2a4c:b0:921:2ef0:79f4 with SMTP id
 6a1803df08f44-921e267f30emr94868246d6.46.1796499497860; Sat, 05 Dec 2026
 11:38:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204210253.215808-1-srinivas.eeda@oracle.com>
 <2026120508-duh-stole-5364@gregkh> <2026120528-operation-hangout-e1fd@gregkh>
In-Reply-To: <2026120528-operation-hangout-e1fd@gregkh>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 16:38:06 -0300
X-Gm-Features: Aa3M54oEs9ahNqdkAPj5-vXeiJrES8MavVnIraV4wU8EpP6qIwljEzA5y8tBx-4
Message-ID: <CAMAsx6d_7etRorq8BQ3uRf7BegbSA0nxgcMNDONeN+-F6fu3fQ@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues: remove Konrad
 from the document
To: gregkh@linuxfoundation.org
Cc: srinivas.eeda@oracle.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, carlos.bilbao@kernel.org, alexs@kernel.org, 
	si.yanteng@linux.dev, dzm91@hust.edu.cn, chenyou910331@gmail.com, 
	wy@wyuan.org, todd.vierling@oracle.com, ndesaulniers@google.com, 
	will@kernel.org, workflows@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em sex., 4 de dez. de 2026 =C3=A0s 20:27, Greg KH
<gregkh@linuxfoundation.org> escreveu:
>
> From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>
> Konrad is no longer at Oracle, so remove him from the embargoed hardware
> document until someone else with kernel experience can be added from the
> company.
>

Hi
Thanks,

Acked-by: Daniel Pereira <danielmaraboo@gmail.com>
