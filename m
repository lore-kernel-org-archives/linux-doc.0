Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=DjFVCjRJTMI5af+7xHdCwL9vSfROASBx3sCpj17Tm4wnQNKfHv4EaNNJ6eCF73v8YAJJ
	 rkUBvYG7eKQ0v7Zsui3TA2RwJ2/G+ZAAgKS/QQMU+bhY39wgagbg4RkbAgvr/QmXmCm9P
	 D8OnhF7OzcqRiGVs873pfkSdP8kLEe+hnuKs7P/HhVKXwEFeBtAcoqd3K9VdQT9NI44bN
	 BBB3sPuTYhu07mXSv6SEQbP+d3zdQNtWu2mji511yT26MdoL32BZGGqrmPRhgLP4E9nBk
	 a/fieoZFzO6X3tGYGKexKlNYnSDMDWcjKNkTGOZAABZTfLb10rfvsx0G+rGBzLitILw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=T8u6SGsPQzM5OZXvySwsqsODvcJrzyUOH36CpKaWu/gOWvbYyOGfIUiZ9+Vr9e0lpojn
	 7rCcTPK7nhM6EA1qSIutGlqMHbahNba5zal4YRUrWyDBbGwjOU7Tsn1KLsX9cpyTLj0xt
	 sR1kxAm3VR1rhSRy7/uxI2pjRgQV90OvQ6xZBg7WLEIbh/awZ+nMdcFKH1b08olRb66eI
	 UFP1m6xTr3l9znVxCe8CgvutJhRfxz1Z+QRdAyUhIwdYKIjmP7DQmdQ1fKgJRSxlPXe49
	 UeZGjnjgn3ryJNGZ8SJz5T3c6moYrEdd9h28Wlw90nMoRvTl3j2HRFIrCWEwC0y8GiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D264606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D264606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3100205a12.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=DOFdzXTHXhsXzf4XK58xVfiFfeqpu/CPoZbPmzdI+h/doy7rU7G8KII5Bdh2BdbX9S
         AU1nYd062bGoDY43KOPnwC8hK4ma3uvC2+CU6ZQ7StPW2B2ngno57C3/FIVKFfWp06x7
         SYIHfdbI4y+bqeHTyQl12U+1MpwT86UlHukCkLRGaE+ed9bXr8bn+ShQO3rSI7hcW5Yz
         IYocwXhIJ4kYQSVulZsxE5V6j0gVyc0vcrPYj3ddQ+AaMYe79h2DnNOj8Iz44AKdAM0I
         0rd1oepaCuSXu0RKmloJOAAXVRoxsFRb9UFFKP3PZfukINHElRhJw65DHEg8EbBZN7AZ
         dUPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=hVQ0nNjg/kOfLg7JXN37Dhh3QRPTSNhcjY6fv/u7OpY=;
        b=cxZNwhFfObjG+3a2cIUQH05n7SzHCNhysEj/Xc3uN7mD8CTMTzUeIJ3qS3fp2ioZue
         ioFzHrBuESbHukb4xOsaNOaXSd/A7k4d8uJNQyC79NrPAmZeNtHTM+e3DuRl/oXQUSAj
         DvIsoVZKYaKWmswPFPMYpWrd4LOA0VwyUzxv/f40kbmZ8R77IDvULFsb2n2akyKOXnYr
         Rce/ubRTJleKYhJQp5f7HzZn/F0aIQIUt27kgw+CFsmav0Sgkjlkn5+pWBTW4EmhWseb
         GFTKGacb+Qyx9DfHuWTgQ++IYkZRCXgRcg2+oADJOI9e9kKG9YoqKrZAPVIZXjjaWq4B
         sqdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=wL8cvXV4lTytSyRTwvb6zLjMlbnsj1C3WZl2OqF9lFIpEfQq4upe5bQYOjG8XbLOuJ
         xOGsTVqt42Oes8IVJB3m2k7sG6ADzpfgxgmmjH3KhtdDRVgvCtssOcKbOY0BqpG9ZRpc
         seZjyCo7V/pWlgiVKU7VDc7H1vkLLaTiNBp8TY2O2XnnihVIsLNx2/WYqdi1wVi+rrNb
         K0VgYmjgZcBphkM3uu4Fq3Vq9qFZRAFyXTmS+hnvDajYVUBQNDLyfN/ld2BWRMKOgPoj
         DFSTjDdBvR7mo2nU6PR61vuuDNxmBOctBA1SnzCTdI70EDJukDRgV/VGo3tzMmAsBrI2
         j0iA==
X-Forwarded-Encrypted: i=1; AL+hErH8wqnXURoffhl9iRmUQKWpXg0/1rPfzXRE1rQpJsAbuVpFxljNIJkszCky0q+HDaX8UG2C7jFK5gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn4XC1OZ3as08GHk0RHsiOKwa7Vh654/VPmo6O79cxTwkXuK5J
	eQBj1wvZjyYylWW7syjYFkeb7P/K+yQyuNFSgWD7TsU7zfY6iP34/YzE8Yd8tD4dfGWcqsaBcBy
	xaJFvvgMDSc3k9hMllHtz1PUqe2Rh9DsZWLZk7acV
X-Gm-Gg: AZFdTZfWgpcvoUnQB5NMj0XpTYNwGOHPooddAprFmYgoNfp7Jt0O1s00AbiLs5pxUcK
	5sQ3xXEX/ObUBlFU7WeQ7cZ3y6UGDyxbg3TbZIdGuc4gs3DB4OMSHHbVwBQH95eWJNeoEy80KJI
	ax4r/qR5RVrPADlJaofW64Q+Sbkyo8REY3RtYU5EXIfUF3uTWFI+88Ixnv+pUcq1Gpv5bO9mC8Y
	t721bssENNCBmhGETkxrAY0P6hkdt9WZdxdSmPOK6MqugkyjtpOj7qZi8lgJvResYbEBYuN1wot
	b/Rq0FW4mZ2LeT0UR78H7If91QkZ1LKt3qRGkZJ01IPtLhHeWJ1gLE4DEq8HMGeAtLVPinfTeQv
	61I1o4ORIL0mFsYqlJWuD8bNbdjQ9I7pM+AgBkn+T8ePrzX7RwS62koejuGdklE4ZOo7aeAwyg4
	gOfAv79rqliAOu56Sr
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
