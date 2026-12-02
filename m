Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238296;
	b=iHonyrkWt+U8qV1ljmgixJT84jFi2yDS2G6iZHBOIL6GyYrb7R2tyxWv/Fg4uZxW9LlN
	 fVWYXDrRT/tQHFBc9cNPqB9NkxbgDrhX4KEKY1x3f2RBwA0dWEfh6eVMSpnVB5DRKMTtw
	 7K/9L5zyWpOzsG6EdcGlw0jDg1NMt0hTq3NmK5vkKoe+XZsd00+2cWilgCI3D/3C3md+i
	 TMCLDGhLqHarSc9twy/VKK0DusNnM8WMQHfTyAuKRCUsrJoy0OIFUyoTGrR+LCHCGsHi1
	 lzkTBqttmFeCvzIfsuxmXygunD0IXXstfKQch/ehMXJkeXT9TQBYMHgHFAfNASFyaIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
	b=IWPVaVFTMEXCJuu1rgTKsja7fGBXSrLaW1harATQ1IPJ2xVX38zl6RsvEt2bAhTA/eRV
	 5hoDSyzYWt4uKtuMpA5kzK14e6mYsoMDPPvmQoZ1RiNnmjUpIzoTrlz1UTN/tiYwDkGyf
	 x5f9bw1h6W/y15805GdhFDapgJYdCi7Fa5KYAF6cbtvGtyuxQ/m868yw1TEVFX88fIVl2
	 UaECEbq2mNEEsCMp5WhUHclwhE0xIZj4miD9MTfsymKRHjb9aH8saa7d3xSVz3c+XWAjT
	 cf9sahzbWzpJ6mjnMeNpyZ0SuveX1/jqE1yQ4VmWVD3KjebVJ55KokGxDQShoVDsv0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uANalgI/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE1B606A32D
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE1B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uANalgI/
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e18369c8so83137437b3.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238295; cv=none;
        d=google.com; s=arc-20260327;
        b=EzAczRdF8wx2bC+OMBlifj7ggTKZq/Db+aqDXMCI3g30CvMT5wYZde+Kh0PwqzG7S7
         NDsMgTmdsMcsGdCF4PadZ9d/JZEqdZjZh+LrRmpghamh+EqMqAAB02C3nO+xcUrIfKbv
         BT92fDZ73diRR1StpoGZosCBZveiP2ShPxlntI1WJHs8/EgkVkP4+1ExwAbekmds7mIv
         6aFgln68CrYBYFUj+ZEUFV+9Vq3UqWH5uhmZG5envnw+5zaK1mZQzv1eqzJkeu2S1UO9
         REP6XsnA7M9w9Ky8BTDxLf9L5v29dAl7SH2dxlS4xUci3A0a2BDZ7eftDZVY62ywGzUf
         5nXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        fh=X5XjhGykRqY/dXM/3E7P08Dw4ZyWRZ4ng7l0jaJHvmE=;
        b=ByiHCjTIRITSIQdO3piWNd7Duef2uIMtBOy85Q9zEKgiHq3kssKgbzIZYJ9Yav49mJ
         p9lqBZiMRkozrEVmomNmlMw7UKnRRntOQAm/rzSVQi/V12g2XZVD5eJ8WkZyYpfs+E0u
         C4dvuqzfn/UE8RLHsruB1qUOpIjXdhn371/RwS7dvlCCS0MtcmboqrgVoxP9l9SrAIBn
         aApF4mycn2qGyp6jq/1X3MFkavK8OgBXQ/uBmZBFyypo8jpo2dCbdlJIyoAHrahZSPtR
         YNoLlF+Iqsf9iOnEgGFZjy7rJXhqswVn3/wVK2ZQh/nefIdCEZATvPYeLSxdcuMJRPq/
         nEIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238295; x=1796843095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=uANalgI/TEIDnTel2E1aDYg+qbMIDH0UL2g2DrDMRZ1vda19O6PRSzIskT7EHU/0kJ
         9hSmD0Fuf4JUIDEidVtH1w4C/poMqKe+unlCPRPbu0fAPKjHWt1sNynMREGyY1raGSqK
         U+Fzkk4VzB8mZ5OIbHHK3AtCbXpQrLBw0/i8TL3mtff3k8MdyRATDWVnT2hF/HANCzzS
         k+C29oRnSM1GV7Kn816EQRtyoLCKAC6d0PcLhXRS4LLiGD87sxtS5gn4dbPJp7RO/16J
         ZQ3ixW79zFePW8T/rQQHiZH+OTBgDHgmd+6nFyj8xLJ306N3sb1cRTm/VF1Rp3NfcIWG
         AqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238295; x=1796843095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=Wr2Lt3mcum6cvj2BQLWyokvceYV6LG+WEDOS7mT5Zg0+bzq2N7IHiog/Oz4qbELsmX
         PT9RDq4v12siS0rRjvLW3IMJ5OmhG7Ln9XfEtoZ0yUMukBLE+nXxLlpQ1NlPRlSuYaZd
         /iJp5z6Rn5tWLsE6f+n7EKS9WKiw0EDaWjG17OfL64IKi99QlJBv4R+cMSt/l5Vb+8a7
         BBoYtToMrrSxypK2OtU9ra1aeDDiPxuuYRp8yGjXT/RSaYuznj7cpQnAbyrJeSWli78+
         qeWMlxmd9n2dEbkPiFZwdbbSpZoTJvKJ82Gw2giZx+A/xRknolualx/trr06/9a07vye
         FinA==
X-Forwarded-Encrypted: i=1; AL+hErFgOcbFdRLb0U40DmgrGcR6XqKsi6qWUxqcLRNe/mwjD0nrKC3cdJwEA/IaNVcZleZCkQrxed7xBNw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vvNgMxZzMf5IzG4T7OUSoFiUHfCvruNC4yO2q03FILVKZecks
	yfQ/SLwQzCb6OChgVfU4fkgvPCDjW6Nxn9YtUyGxeHcVLUwk/JOQ225Ju50cf0ndstiRGtRMaMm
	INtAQ6l+RgY0JKbUpxqhktJERnj7zA9o=
X-Gm-Gg: AZFdTZduDl62oAdOrfIpZJHlBizP1fJdCC61dWKo9cfW9X7m0shmkKCyTUPbbF5dXL1
	ZiKtReCkdcC5aSHY3bZCdRBwtWCdV4oNoiatipxh/cNkynSIZn2uLdBeVb43EfQmfts9jXY3il2
	6LLMee70eruMjaR7UreixtQoYGF+UmPZncalqVVDQEoMVGGPcLhdy9JfLYEe0wuQn4/y8OJBvxA
	CKtp9hDfiocT8fpU18PCx9eL+icBR/3QEu5oVJ7IllUhXkDNBqnmyRmWNaMzEr/jiVc5CFh6SEc
	ZSREh3iB+A6b0gfuWv7wmT4eT5/GanYJUdWtIoBybXHtBotDiACIXWfeqfCxMfSP0Pw6TLYx4r+
	PasdowWEMut6/gFeoWA72qWHWN5fQhEFkBL3mtQgZufY3JlYOSvZ9Hx3m9rdqD+Yss5Bz
X-Received: by 2002:a05:690c:4d02:b0:8b0:97f5:a858 with SMTP id
 00721157ae682-8b520500410mr154613327b3.59.1796238294862; Wed, 02 Dec 2026
 11:04:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-3-beae6b70d575@gmail.com> <20261202183602.0dc10175@kemnade.info>
In-Reply-To: <20261202183602.0dc10175@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Wed, 2 Dec 2026 20:04:42 +0100
X-Gm-Features: Aa3M54oFhRN4vJBWO5mSSbndhzE5eM4MU20w_8hgj-RbQPRxFXIH1pBjorecsCk
Message-ID: <CALcvxfE6KDQ1iRZyMjX1ww3O9DitiZD55jXfJuRv_h68pRECqA@mail.gmail.com>
Subject: Re: [PATCH 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:36=E2=80=AFPM Andreas Kemnade <andreas@kemnade.inf=
o> wrote:
> just in general: do have something cooking to use temperature you graphic=
s
> driver?

No, unfortunately not. On the Leaf the panel is driven from user space for
now, which reads the temperature through sysfs and picks the waveform.

The vendor kernel does it the repaper way: its display driver averages
two thermal zones, the battery and a thermistor near the eMMC.

Regards,
Michiel
