Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797473133;
	b=Diafuh6OPyO9Aaqhg4lvlf0RK2RPir+dLEdVLDWdy/SKXfxNgQfKzcfEwzYst0kMyl8+
	 nlbVY5rZNDnFUMnxoCvsEFbkDKgfMRXStTDSs/ovRP1SBFoLeI4bDXXFSdzWOwA/pzRKT
	 RJ2LFYFDZ4Qr1dKr4S5BoZncBP/N7Nsw015QyTbgz10kieAuklZVgpmkcswAPodgTDtt0
	 uMz6redlb9rd+1fLk0PQi6c7wGBwrS+RV0yCFxY1dV98qRIGJ4NouaE92guLRJJCMtqLu
	 rlMrgUfnNzDtAdziIx59Xi8/e4wwhHPu+74AvOsQTdmB7LA0iyIJ3YTOn0foqa64POw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KNkLIwmLUkd56fPSPHyE4boUC62qWBXAN3D7AoiW8v8=;
	b=xZSGLakuQiFGj8v39ake/lW5bGrlQ/JC1NrTEy2nkt6k+geYfy5fy7OvvzoD7uP5Hf1X
	 Zd/DK11R6rnW2B3BxI06QRMyJQvMTC/rOzXtQTROMEadQUR9WAreKNTzT4kkOVfTQongd
	 t56e+2CpXt9KVx42Z6zhzoiuVmfSPVAUp8pvhKNwRv/iVF2iSxGet2n000HxCWhCTadB/
	 PjKaOi1ncSLexufNCA6J6UKVvuIaTYmuCQ3+54SfkZiE4SZMlM8HtdAK5inQsFV8TOsXo
	 FuAD7dK4rqF950idlFTVYwS7ztSU8h7qCzv9aqHyc/mNCXRkKLvC0FvX77Zr/YJP/IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puenvAnp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34123606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 02:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puenvAnp
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9243d1d479dso1176796d6.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 18:05:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797473132; cv=none;
        d=google.com; s=arc-20260327;
        b=SU7io9g6OxR0CmUys8O1oOSQ6I5GeuyBUtG0HCvwObFa1wxjlNhdfxf56Z4Vd2FBc+
         +btU3ZxBOWvcq9U2FUWK+NoaL30qlxk4eKEYByXB+mowSgqn+YVWA5bELAC6rPYgOsWp
         WOgoetQCJZMilTKiip82DfjnUsEPvWT6pYUiiobML5yiKtSdD0v6auuDfZndsr4WDGtq
         D90JRcDeC5rXitBJ4ApFYg0pIBgZMggQJOjUyMJBgJFknjQ6iomhZmtp4moyy5mf6VrE
         OGww0jMW7f+6Ts4ejcdExfTfWMNsiEwvW7c771zh8WlxJgaqJdpJUrJTwc3L3it/Eo7H
         8gyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KNkLIwmLUkd56fPSPHyE4boUC62qWBXAN3D7AoiW8v8=;
        fh=uIG3z8Iqh+TUU9WMAzs5H++yIIgy3hStDHk6A62toK0=;
        b=H65U3G56V8b3zWTSOEmcyMoX7N/N9HO9e86mOgO1/bAHRtIQTq0mT6WUGzbg3hol5S
         vxKSo0g7hmwAfm4H1MdkfvOorkuWFC7ltC/Sq2BQc4wCKpYYBr8d/cVtlUiL8lOlmDF4
         uTnNvSmPy5A1ebJaMYb2tYtUHtIPIG4nUqZHSQdI7NKGtzX+xYYB8LvikYlLxnYIiXd5
         bbsc5BSBJC0uc9cvLH+Ycl8bga5NyrSWZ5fvAYJLzLTE2pSKw/2HDCKyCx/MF80cpkq2
         oJTDQNTO4Gvr0+XKqeMnttr1145wrCfM91V2yLQayoADtrOvAFRZODOxYfvukvFTshbs
         b+fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473132; x=1798077932; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNkLIwmLUkd56fPSPHyE4boUC62qWBXAN3D7AoiW8v8=;
        b=puenvAnpdzUz+Iund93XBW+N3rFjcn1reO/MeS94hGNoU/Cw6jsnHgOzlt42kYjeVM
         amrvDuVuIe7zbR2eiHKXeXtCZcCfLe/a77Vvx32KX8lLEhBDSeUS8ByAxPWdhuFMV2vl
         pGsCJcCvu8kSedR10HngfmscpRRKfT2dwz2lWQbLK5QOBn6bhylwmbClXcOl0pFLddpF
         8B8UKd3TCzrvbCEWynzA+AlDTc3KONRRxDh5vJeBsOWi8TJPmOeWyv2O+xRn68QqAiW7
         nJ0bzHjfcyUhg16s2mGS2ye5xuriAbXbb9uC9RMg14mZY9E3YmFKiUQm30qjFNI0tnc/
         laRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473132; x=1798077932;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KNkLIwmLUkd56fPSPHyE4boUC62qWBXAN3D7AoiW8v8=;
        b=D7Q4nicclyvLPd6Ddaz3EB9UuCYtelWAvbY3t3hNFG5m59fqX2lRQcR4r5oIOFf2Z5
         l1p69NxFpEgGkYk7OeGmmcT+/pdXqo8YCD4+z0j5yC67uWc6COzUhmu/tmtQXsHea+RY
         wz9AXp5d6sH7pdgQCDifQITBS50720B9vZ5787pKSF0hWO3ebzB8UFX1dGUXENj2no7a
         FbnRnZVv5q1uNIzPd3Puq2XNicm/Zlrb4Dmq/ieIYk63at/ANaNMSfx3BOZe3rPVLItV
         q7v9FYk0+DDmvKnWOJirkiCstX5QvBgvLj/LLcfOpgRbsOBN/OFcwfEKUoPkn8azzqTS
         jfNQ==
X-Gm-Message-State: AB4q+uG67x8zGloLH+vF2YjcpCCpTFRe4kBvW8ryRHhMbhd7w6OMTLa+
	Q6L5CB6F/omRWunvm1JPl0SrzmuemaOKPZx+eKTt9lKRNewp7smVSskdeMF24blXggR4jfMfiUE
	X7irOwaTiATicYSjQkFQjD3hvSWRdAZw=
X-Gm-Gg: AZFdTZevSJ63nsC51mfwGgaz9r5lcHZz8pg/KejHWabDM+GDuMiYbk23jzgg1u7biQb
	A1X8uoV1qQto7h25H8OwzaOiywb+0gxcIvh2qZ+nVhIgZciVhvlCjPDSZJtAJEyATGXaVHzlHIe
	KrEpQXXucQYsZReExyZq4WB+j3ZYnIl8KdQwMUXoG0HCuE3kWU4wheMpRwNowHm5VvTEhPde9sk
	Drs3KJTjDWfjjBLXYqL5bLcxBV9ADMU52mkRu0EpD1l0WU48DhyLQ9nUCnyfqisKC11bbzPfYWb
	Q0u8hHjjIOzhiZzcMT/9gWIkv1vrLgnhbf/aIEUU3um8YQerM+aSaGEzG/qKyCzVKpdQHxJ+HWo
	DtbIgaffwhJMwsS/U1DuuVRCnA2cZOMcbz/QW9CRa56m6sa6AsLFBt97Su0BC7MUPAxBGh+fDmG
	pCE30aoPwO8Myb3hJ73G5x/VlHEJATm5XUFmrkE0Im4gX9xJ8IzLzfEJNkxZ4TmBupTsZJDuekw
	tS9ZRMRxBDYpEZD6z3VSoK+SmRjqnhyl23qqFthDPOyLGljLYiDH3ZYoB68/+8R8+lqP1yrv2A=
X-Received: by 2002:a05:6214:495:b0:91e:a545:691b with SMTP id
 6a1803df08f44-924534d69fdmr7339126d6.56.1797473132029; Wed, 16 Dec 2026
 18:05:32 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217020113.75906-1-daniel.pereira@linux.dev>
In-Reply-To: <20261217020113.75906-1-daniel.pereira@linux.dev>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Wed, 16 Dec 2026 23:05:20 -0300
X-Gm-Features: Aa3M54paHCsCusv5tpM5-pe2MfnqwI6uOkfQTskMdsIdwRpcd9pKlDakqRZU9_s
Message-ID: <CAMAsx6exdzieLtmF_6hmr0JpO_z8yJu9stKuYEugCwM-y0K1Mg@mail.gmail.com>
Subject: Re: [PATCH 0/2] MAINTAINERS, docs: pt_BR: switch to my linux.dev address
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org, daniel.pereira@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 11:01 PM, Daniel Pereira <daniel.pereira@linux.dev> wrote:
>
> Hi Jon,
>
> Gmail keeps mangling my replies, so I got a linux.dev account and will
> use it for kernel work from now on.
>
> Thanks,
> Daniel
>
> Daniel Pereira (2):
>   MAINTAINERS: update Daniel Pereira's email address
>   docs: translations: pt_BR: update the maintainer's email address
>
>  .mailmap                                   | 1 +
>  Documentation/translations/pt_BR/index.rst | 2 +-
>  MAINTAINERS                                | 2 +-
>  3 files changed, 3 insertions(+), 2 deletions(-)
>
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
> --
> 2.56.1
>
>

Confirming from my old address that this is me.

Acked-by: Daniel Pereira <danielmaraboo@gmail.com>
