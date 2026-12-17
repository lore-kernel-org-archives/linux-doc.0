Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797492876;
	b=AvkqiD7uSGi7JyQAO4RS2AGnev/ag+BqlcXN1cDVkwQh13FmN5ncekXbLuaJk9odVoR/
	 gM7R6SQy/2Ucmq5Zz2/2uzP+h8T7mC3BEtxFUrEROzSIMYPwH/xCdXFVEdhmjHsc5zeav
	 AxCgEc2MjX4ZsuWw0sxuynyctvGpc3vXKOwWL8Z7VB+HYdtawsPZNa/G+GazoKMn0m4Nq
	 UUF53PqaTddc72H6p9iwi/i5XCF6jZgtwqG80clSgWTgjrIWbzFrYlL78A3FRFhvLq/Oy
	 ioWwGwPkxMDhswv2Om9FDXYtLJGQ35v5ZQe+IDu+lqWfES7FOfXD/lOZJHSV2ZUS1sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
	b=qGKIE+XgudyuGR0zuR14lh5jvPSYAAPyV2N7x0gVS3/5fOCT4GfeUtpoVkSeCvsBhK/U
	 WSiblxKmxx1jwCpFhSVOCFK2aPoHC9kNFA+Z7wFRyVE5e0DYcPr1Sb7CAwCiXTirqA2SS
	 y8rbmbO5ES6mXLed4N/VCFzCM5BiljXcxYWQq/Im746UX59Xyu8bfnCLo/IUcUdclP90N
	 RaS3zsk1TxhH/UYyTcecQOMGWTTtED0d4AZw4ZErhcm8rdAVvo85urazOjvHQ1VcLxg3H
	 ZsFk9NfFF3xm/eVgAZ7TiIy7JYZWleOdappCtGr1NEzZurWrX08+lqOXrNifgexPKXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63;
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB62606A329
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 07:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b471f641e1so5079091fa.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 23:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492874; cv=none;
        d=google.com; s=arc-20260327;
        b=M8xJQjJ7paDSV3EsxRKjrVkX903CLuz7CfJWn7ZMqSNbKrPzBMMf7X6MWDyBs1VFER
         KR6EniVB1rdYoOKasARZt/8w6uOROpja0H9qGGANL2EH63h37zuCD0DAqePwRX3xvPUI
         RUDermr1no1pGd1DPb+VVR69Gf7gJU50C1pZldc/S5xnCLsmQJbSHL008jWUppcAqaHg
         yD0TCDfvjujWltzAoKTyD/oGSQdtbRSsU+qfQ9JX9sXMzalw7FQWAGkkmbbkr6YNKX17
         fYTQ/MEwx85X/mkwGdz4TyoBnttPGE1L6kYf6J80lwzEhgvAPU6XCeOUmvr289ClzxBp
         E6KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        fh=RLE96my3rcFyQ055AFR6sarvwMRvphH+z5mwGo1ZUC0=;
        b=crM/wnI6HDDNRtou6pdc+nELLTMnbqMBIYfLTuprpWdl9XipBHA7HX++2XZcGtTJN0
         fIMfqYXU2pu6BUaV1hM/GBRDc3h0nB72/XvyxGBKLA9ByZWe7w4CvATKgUOJNEqsDb93
         fFlrqvo1wc4UQ2Zzxod/S8KXekbadTGVZDes3CYOt3UK07Bagabwh77WUNQSXgDJj3mi
         MzuoK6vH/WLw7eTyt6iT1B7LJLHiZlEFveZ7N7rLJGC2EjSrFGSxR1lowHzkudSmbbO9
         II1o5OFc3xQ7TyLMmfwA2QaewdF/iQUPZHbVnOsseROw5Ap+b/5KdBcrgBrM9L/iMe/y
         q5+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492874; x=1798097674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=Yh3yzE63jAXN+Y4tOfh3oSvTgNj9fX9OOPyfENfiHueo2Bz7S35m8tT1kbpZcskjyj
         VKXLqcp7FDUKITePDj5mxZc7IYQs7qeWXa4FkTojbkSErqVEEjqzrg8cndd9eQtjGItj
         oo6VvYR9cLGDZzIxyHRowqpvqLoJ4qY8jcGf60gpbJIN/MGxT8damdABSoWFJ7bNALp9
         jj1uaVt4ilECzSArZKrs7rIxzY6dtBVEimRgVYNy55j7fJJvT8EAfd81VK0C1Yd1JTpb
         aeDFzYVzt5ab00/QciYlXvVXMkl9jUF7YpqTiupGhDTXTWf99R5OmMssHwZLEpUdo2bB
         iGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492874; x=1798097674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=S+NQEL1JORRLeh266z5u9MdpJicKn3pCyuc7jKE15BaeZyOi/yVsS4DTDsMGARWypW
         8Cz63cpHc19cng9yaiF3uGhc32ygnXGgWlyp9k4PsUmzeJg+C0zQeiM+08OeFLhjg9qL
         spuo9+KhUrXj2lhIXAV6UdQl60CzALXmQ01/LjB6uMLtPUdWXUP/nGA0Gz0lZOtQXHm+
         1HspkhmvG6HXVv/6gmIc1Wu5dkHzZCeH2E+kxvENb1QMTQuIFdMEIUmUMJFHyMWD7tVc
         OtO5/btzP8nFT5sXZ/dAxYu+ftBo2Ipf62nP71wO2EF3qvFqz7OJuCiDMovP2VEWv6wp
         JnJw==
X-Forwarded-Encrypted: i=1; AL+hErGes8fGaKf686j9TV5V61TheeYlnBCP1G2US1jnDESo9scUblGJgg6Ip7vjCdW97wefxMMaYDeHl60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiD5BK51366S9Pw8o7utQaI0qNtda0pYnizTnL7HnOF//DAq6W
	v5c/bezHZvqcAhtbMn9UVIcm984oOclz8ZHf6J+8/7JUvCyQ69eY23Cy3VY3ANqlLiAajzkJwtN
	kzBlgrsBNBPlEyNAKehCEGbFH/6iUTBA=
X-Gm-Gg: AZFdTZcU8L5xJGXR/SsHsO57ngT6G4RVm9dxwNxS2aBbkqL/s/iGoy1PPFo3r1Ghos7
	dDnUknTenEkIBdry0Ael0uNbj5jeNkq4Dt9M1Yd+YKfvUOUajTmN3ESwFpFBNqsdlSQOdejUlSo
	N4iyaP+c+1q4Kon0L2spTPOrfIoxYjf01dapg6f7MJaIWU8r/fIVUJjr7wYMSKMQjSi2xL05fKa
	pzfIAcC40IwoCHZWqqgEoM0mqOA2clA/CH3hTlFppV+a50R9gKmnw9nN/QTEulbrf6AqsRL0Vr4
	UQ+nS4Wg6cqkieaZqeS/k4RY2fFHUfk2nu+Xq/K1MMZTdKDt025+dCyDyaCijtg0C2AIVoQMtNH
	qtzjY2dpU7AWdRa+6zjkXVrQrrVHZWHV8/wuP1aG70jxXWT3KNghJjt36kxc=
X-Received: by 2002:a05:651c:a346:b0:3ab:3607:df9e with SMTP id
 38308e7fff4ca-3bba57f45e6mr2330021fa.13.1797492874032; Wed, 16 Dec 2026
 23:34:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net> <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
 <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
In-Reply-To: <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 15:34:22 +0800
X-Gm-Features: Aa3M54oBhAZeTyizntLbbM81HMY1pGkzcD8_RUr9776PHKjJ0lK8fKERX2HDOz8
Message-ID: <CACW=pY54Ve-iNwM47qrUTsjavTbmMWZBTjdBJmChTvo55F7wjw@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=E6=
=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=8811:58=E5=AF=AB=E9=81=93=EF=BC=9A

> >>> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> > Thank you very much for the feedback. I'll look into folding this into =
emc1403
> > instead of tmp401.
> > Also, I'm busy with other work at the moment, so it may take a while be=
fore
> > I can send out the next version. I'll review emc1403 and work on the po=
rt as
> > soon as I have some time. Thanks for your patience.
> >
>
> No problem; it is too late for v7.5 anyway. Sorry it took so long
> to provide feedback.
>
> Alternatively, please let me know if you want me to submit the patches
> (after all, the AI did the work already). In that case all you'd
> have to do is to review and test the code.

Thank you very much for offering to do this. That would be a big help.
Please feel free to submit the patches (including the dt-binding update).
At the moment, it looks like it may take about two or three weeks before
I can review and test them on the hardware.
Thank you again for your help and time.

>
> Thanks,
> Guenter
>
