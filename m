Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796951233;
	b=S9nFHNkujGIrz+Pvpr/WI3cx/V+M7KS9ufSLUBAyGsHA/lIbdQ6C/bKC7kHHhukR463W
	 0/y8+DbfA6cTkf70GcoWdbpUA8majfbUQ4cNPkPLDLdCvdyEacYMiOW15nidSGRaUZYgy
	 +7kl66I8ug74s50elCoCmWijiej7+IF2JjS3SuvBx4YUCYc+t07YetcmCXrWB+0KYqYJx
	 sxLQM5Aj8S2Mct5J0w/oEpAXD0Dw0yVy3LzYg+Zmi906km7jES89nEGXTgO4lv2vSgQC7
	 4VTe4u340zBT09/dA76ctfU5uEQgRLbHqIOK+swxGKbWfHHGYayEC2j8/06tuFOnLAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
	b=HAgp1zK0gSqvmDwGMMPJDWmTisRPwVA86ykM3PHVSOUI/qTfF5KuaDnFB/IEFV+ejQ7s
	 C4UL5e3lwIMRRtV0IbT5mkeq2CEiNGp+2jOOPqUNi2V8KFHBdVnx3Il2PARd/oVGAmtJw
	 nGTkaKc0S9cGzEDe93gzeBCWVGVjwwwNo761l/npPyHdOzjRD5AQZkeYpK2eMwRRSZGGK
	 P2gbYYYdc17CkHbGX38x1dhDd178lsL1lzu4HjJ/95izCQh4C08mBQd1H/CIKXCnh9y+Z
	 rdmic3y61vKW6EjNe0wIrDHNdMAiiBoOSurl4JqCBV1ibf/SH8usOQHdml1DVcs6Bmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D6B606A325
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so235947e87.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:07:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796951231; cv=none;
        d=google.com; s=arc-20260327;
        b=l6T15Yd/SW9+6MTPOVjJHZNN7WpcYTggcoza6OrgdhceAG1d88WCiUmt88MYZp5sL8
         UaUYV8bc7HdS3Eh6S6MwB+9G6szmfqsAVhwXehn03PmkxXlLCz3AUbHuTie+xI8S2S4p
         m1NfHwdNRJxx1JqiVZjRCrNWXM7+uK2XgwfrdakhWkmqWT6lzQUbK8mROzi15kJpTHQW
         do+1M9V6kZxI+KcVegNzDCpyvkVEegdGfyLPxKRM3kDuwGudLR/rl3Gu8f4Z/rn0uFKP
         JEChpfnLHBBuP+Y85lnUYrRqwbk3CDeyll3hizX48iDt7CkDWQ97Avj3ILPMR1JxUnSs
         l67A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        fh=xX4bgRmz78wg98HWXeN9eWFKSWWI3CvBDHwa0NFW270=;
        b=hRw5Bz1KVRqOI3eTDYrPh1gwqd3KhJAzAsHxwSx2kyxPb4fsNB/ANoVsqtNHeKQ7Td
         dyqzl9JkuxymHuRtqHDNarIgA9gzB96QuA8wB29b3s1dene4V6DrVXXEKXPb8MiZAAiX
         DaZvsfy/u3G1ehCPZ40BxzsgFibMoe4zOIHObLR62tiCGckbzVvFkBDj5RwJiqsVB4sT
         ytcr4eNLr91DWEzyxs5Gnm+M0lfdH91xZ/Rxgbp7k0PJdlkzoNSxJrKwsLOzbG8Dab2f
         bm7EDOgrVK5w2WXS9aQqtPOCaw1aitsL3GCqtRfe8WfPDNPFm2uFnKAn3geyvliiQFqq
         DnYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951231; x=1797556031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=HhAsaZpnKtNmLc72K2eWPH6so4QSx7o9XC0o4GAIwEKS3BVJ5tdNXhfmNzg9hWPAJf
         GFDxlWIxozKKpcV+nNAIfbdfvQ+JX1qTVxgc52+tj6FQA3Mrw6u4NWU7SFylW23UFyRY
         S3Ak+158eUMewKRfATdpRjgdP39fhXuaa5/YrU1pGbGpL2UbOID4Qfk1uVPJbhmJze0Q
         vVwT+4xH94Msg+bepH7LZo1ZJmZedHy51gm2EXnTpM7bVuv7lL64MOA0VMgHGfdt1PzI
         CKjnCWP2OihZM2RlQYdWZXcxXYpp067xqs6L4uX3QQDRk48MBdPzw/fVSw2UvPPSOqkK
         ptlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951231; x=1797556031;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=wz89EofnuaMoxC8aHEU7oMoGYv1zocCdfso3ceSrR7w6ObFfTYatYftJPoh9Zkd6nY
         4nU+8/S/EGuk0v87ohHE67FcvuA1y2/pEVNu7d1lo+oDWirF6CSw82AROBJzrToi9Bva
         A3+NawMr5b5hX8O5WYtf4yA8WqvuMnCEQdvFQgrymJ88djEOl+lNXao+KhzkrVff5Q0/
         YcnOZrHd5MIej9B37s9eiwhXSIASclgFM+59V6VaEYCX9M7mkkCLtD1Meq2hWnhvf6My
         NQn/ibAR/CE6MBMatr4mQg1VGugeJ8t1yWpxnkK+q4qHRaEYo3L2PxsWKXuc1cMzmzXN
         aZDQ==
X-Forwarded-Encrypted: i=1; AL+hErH2vuvgqb2S4uZj3SuKmjWXHjso6ddfbhDNQeQo9hpwwb48TPsWBowk+D0HiuYWHUSfYPdq2q+mbYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF0IB7dDmzo3Noqek0zna0NyU+6gKxv4kI7nbYJHYiggOsAkEr
	MCbEt9c7h3XPb1dkudc2ruCQdMzgW6IhkSs17BWfWjSzipUrMWGgjjVj30HUkYKkdlR26naJEGX
	mGWY3vlWbhu18ern4ChgN4tbJgyZ5ihE=
X-Gm-Gg: AZFdTZc1Oq14b1WygsQgsLb663IXlX0Y2/YguINSsMrjgxXoGaVeEI5tM1wySGCEjNZ
	STBf3sLofHqLlAoLwbhQiaQwfyDP779rtTowHQjAACPP+lrUMoc74pR4aDRpGfR/zWmpuNes7uG
	kIla/S8h//r/6cJL8GyLs91KJatr8pF0C1515RGRlUBDKk1fv2/TczOB7TEpp4OO60UdCV4wTu2
	+kEuQ0V+foKs7DvKaj2+4bt4ZgU4D0XvW+urPK+9+/Cl7d49MOKNaNh1cUlaXbJOEpK3gDJDwI6
	nRQVPOgjjHa6Rj0vixv8P+DmqCtwLuYCaeCJ6qjiXu1rWvMSCBMoQwyR4fQYQPU2HKSLdh2Twbs
	lRAqJCzGU90iUvJ/BvgH+JqD19Ne5bIyzgLO+lw==
X-Received: by 2002:a05:6512:128e:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c5054e5f91mr217533e87.17.1796951230757; Thu, 10 Dec 2026
 17:07:10 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-2-syhuang3@nuvoton.com>
 <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
In-Reply-To: <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Fri, 11 Dec 2026 09:06:59 +0800
X-Gm-Features: Aa3M54pKUkbx4OnzCEqge24IB_ZPckNePaOiU7wT_8XJDIJr8TOU7ij2W-dzXTw
Message-ID: <CACW=pY5WmvB7j4H2S=WvYVgPSUaYSX5VgKL5Nws+0p+CpZMoog@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Krzysztof Kozlowski <krzk@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:29=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> On Thu, Dec 03, 2026 at 04:46:34PM +0800, hsyemail2@gmail.com wrote:
> >  required:
> >    - compatible
> >    - reg
> > @@ -105,3 +118,13 @@ examples:
> >          ti,beta-compensation =3D <0x7>;
> >        };
> >      };
> > +  - |
> > +    i2c {
> > +      #address-cells =3D <1>;
> > +      #size-cells =3D <0>;
> > +
> > +      sensor@4d {
> > +        compatible =3D "nuvoton,nct7719w";
>
> No need for new example. Also, Sashiko comments were not answered so
> dropping from DT patchwork.
>

Sorry for not responding to the Sashiko feedback earlier.

As the driver direction is still under discussion, it has not yet been deci=
ded
whether this chip should be supported by a new driver or added to the
existing tmp401 driver (tmp401.c). Since this decision may affect the DT
binding, I held off on addressing the Sashiko feedback until the driver
direction is clarified.

I understand that I should have responded to the DT review in the
meantime. I will follow up on the feedback once the driver direction is set=
tled.

Thank you for your understanding.

> Best regards,
> Krzysztof
>
