Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862034;
	b=E0Y+w+zQ3Cf57XhgQO7yOD61ee2nmNsI6vIOfczKZXDdnvRCvltiOW4Bh4oUkQPVbVPH
	 e3I7WBbYhkUYSLaa4g/JMebyyPoD5ajX6uO9PkBaD0rYT1qWgtnLZ78a342Qp2EMcN/Er
	 CZibUcZlnUVeQLYt/hMwsE27kkeksVEXLteZYQ3hUfsGb8/C4605IWwj41SoLiiLPDbMS
	 jb4tvrzlLga/9dqrNKqcl/Zwstce3J7BRWeyCVzL4kVv37qkLjeu5psWruPB6bWYIjq2f
	 UDqFKPvPUMw+PVRjN5XsI0UGm0etgqAZDUBJK6U8DWN2m9VKdP/CWBR0TFQJhfYIjnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PLD5Jzhd8z3czxa3T3Chu+aNEdvRVOGQZlJD2t5F8mg=;
	b=e4o2LVG74huInQYtVI47/Q7I87/OFXhfZxRgbU012/uSaCHHJLJX/LprKtDzthxOIFvZ
	 DexPtEMwZenUjhtCR00nEZdEZ3eOToaXp5w+7j88O5nJcqcxSPbwtByl3ZGNQ1PI0K817
	 q5KFSfnquEzea1UE0VEb1X46njnatQVZ94RWIdDQEMutT8B48fAqd31ck1cDcwZaYzKYB
	 S7J0qamwd2HsrCJkALRtmMsIPTf2JzN334Cy/Utz6OU221llZ7m/0UhDWP9z57tf1u7C3
	 kfXsh1/7Vg8zBdEyYugScJfJA1IHY/Y1tzDoCbqVkN5C0tL3r/Mn2vYXoFmQBZgDS4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gdwj5/Yl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FF7606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdwj5/Yl
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c553eed3da8so189512866b.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 16:20:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862032; cv=none;
        d=google.com; s=arc-20260327;
        b=llTjfIckIzBHUorj1YKhhKoo069fRO39Tzo39q4XtmU4iH2O5Nyg7iB4FDz3l27D2U
         0hVrMWT2A/3iYljO7CXlABbu0OOd71xP/8w4wBOdC8Mno6NroqLqnqfKwQmDCrwivbSX
         /ymsZbUNI5XyqKqQJgQLFmJF9AcxZ4u0etT3yYmnghlsEdMWOUMMMbCa31az4pg4ieX0
         GcplR3bJEmlGdc52W9BqLy8zWG32ZZTnbMIv0qvUw7yLRXZkOGf1RyxYapNW8fxFvzBz
         hiZjjxbuA5mJo1PaDv2iKugz8G9IHIkX+fumRbiGMnCnXgcyfUt8eOqWiDogmoZy+Dmt
         xYDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=PLD5Jzhd8z3czxa3T3Chu+aNEdvRVOGQZlJD2t5F8mg=;
        fh=ZbonjbzJJsFV/lWPP+WlMJ1nkxs7eEVT2jwfomzjfAY=;
        b=S32nEb45LDI4vn4dMLq/BFXLxg+FusLh+ijSn5AWvpE87STXksYeBXSJHvQxqUcsI/
         93pp39HR/zpySVy9otXXo4HDH+t3tGodVDTvb5f7GHb16gfnM0809NDVCMOTixdS5vmd
         hC+QsaBllaY8vYXRu6S1+B0hqhdmMKSrxIpoFJWB4hawcJRK6wrOAHdUAN9LijDpyI9U
         TPLN8+KUAyjRhx/ks0au1xQI2y4GK9HaDd4YrUpsdA4xDTrsARODGjlzo5GD791YacPD
         rpoQ3j8J8U7skRqqtbIvdpu/gbz+Lcp+wi35jl8AwbNChDNr/7hIl9e+HJrILxDnxmT1
         Fsrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862032; x=1797466832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLD5Jzhd8z3czxa3T3Chu+aNEdvRVOGQZlJD2t5F8mg=;
        b=Gdwj5/YlSWy06PzMm8O/+zhtiMQIsAi1q2+AsD906rLhkOD6BNkVaBgTStna+zdEuK
         WW5Ak24z5ntMwzFEafTqMey/aqvcfrGSc88H/HdXkg+UyvMPJbWirvMd+liz0GOecso9
         YtAF0X5TD/32x6LDWri0fDPPpXfiPXTWc5sTnXz80mvnTmm5nE87wHVXgV4/8aFnJtaP
         /19VZjuQqvXlJnPhRfUAl6h04LgH9WigQqkrThOzeXAFq9e4sZuXttn/J6IpYXdYJAw6
         CZRKfiGpIGU6I8951SIbpigEEcZNdbJ0JDWyfLPrClZyskBY0ZYjvUMSBtOLCGVu8Tyn
         /bww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862032; x=1797466832;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PLD5Jzhd8z3czxa3T3Chu+aNEdvRVOGQZlJD2t5F8mg=;
        b=Z5hGrBo4u29u+SF6cvS6FDNLeYiRx18XYTpZ32CSSN33dzq0JTv2C16mG60p7PjTIO
         OoAvXUDas0WwIwyqNte13i8jIL62HZ2ICNe54PIchGqlPY8YISG7iQ7+X4XSMken5pSr
         woXmeh0/0m1/stAhBE9joBSyoCBGoWNCkqBxonPmlF4b4qou87rqy43aQ/ltphwpVAbb
         dk4/hchwYT5X0n/5kh+Bn8clLXJfn4CRY7amUE05PmL2XC7VbJqT+bMXUl+J7abypsp+
         Wt/SdW01lsELJY1MDiAgotCnv12GA+xqJf7/GPjV0eFiwKkhYKqoS8VepK966rJandcA
         3RZg==
X-Gm-Message-State: AB4q+uHVUhfeKqbmeJk/gvcxBa60oKrztAC0JvY7qQBrWFOUHYCs0y8n
	9ubK6dExD0O97MbhJ0RwcoZupouJcbff52EGFVnzfuZWWvG5ngGHxD91W8Mkz4yhAC3yVYl4483
	J/dfOZqtoSsB8f/u3pnfddAdZySF/ksOsxg==
X-Gm-Gg: AZFdTZeS3S/QMsOSUpusm8RWUiHbJP9m0ByzexukFNf3Ncmw+kKiTiVco31ocgc7FTh
	0Pats1FFmI812duXy8VHWQaA4ukxkEvSE6JUV1o725eiWzWeWf/5Q8hiJRJ+O7V0WaiJDHTHuoX
	yfVWSa1e3PY745ayOzkc3kgwJpciGOmOoj8/B3DNgHnk4Pb7dCidw6OcZZDOXTRIuhG/JhtWgmj
	oxPZ2aaTKquXols988IsKFBxfGnkYmV+lThEgDBkX+ZDV0gTguV8G4hfCP2RejHxGGL3UsYR2uW
	J+9XzwCrqb2LPQlxCjim+l3Ozp2ujIxpGWy0+cUJZaa6Za3ITUv4jloAzgol84p5+d/Bm9mmLNo
	x0UaFwqpvCQfGJV5bK6j9zR2lvBdsEsp08G0=
X-Received: by 2002:a17:907:2d2c:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c55966f0c34mr298978766b.45.1796862032370; Wed, 09 Dec 2026
 16:20:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 19:20:31 -0500
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: spathjonas@gmail.com
Date: Wed, 9 Dec 2026 19:20:31 -0500
X-Gm-Features: Aa3M54oBuEKk45kFTIP4CJqyuZm8aV2iKUoGcHBWrOqbdhWdiiP3U2Xv_bkTYOk
Message-ID: <CAA4DDzcEYcSKFGgBv8zUBe1PG08Db-0Z7wepyepzcN1=+E3LgQ@mail.gmail.com>
Subject: Wrong source directory in the kernel README
To: linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I noticed a mismatch in the =E2=80=9CInstalling the kernel source=E2=80=9D =
section of
`Documentation/admin-guide/README.rst`:
https://docs.kernel.org/next/admin-guide/README.html#installing-the-kernel-=
source

The instructions show how to unpack a `linux-6.x.tar.xz` release
archive, but the cleanup example later says to run `cd linux` before
`make mrproper`. A release archive such as `linux-6.18.tar.xz`
extracts to `linux-6.18/`, so `cd linux` does not take the reader into
the extracted source tree.

Could the example use `cd linux-6.x` and clarify that `6.x` should
match the version they unpacked?

Thanks,
Jonas Spath
