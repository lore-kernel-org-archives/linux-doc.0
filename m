Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168496;
	b=shYxHyUX97a0Gbg9ecz20sf23pJkShBZh8FuP0qtLVHlMoWb9FcvWGAMuvUcAgik/VSR
	 ygSMd4HDJcOYVUgxJo43/kKh1JsLXsfc3+didVJDlEiPsSfQoF/T0Ghu1ipfK2DSSeYjt
	 TnAZwUDi8++3+3TN0Fa+bKW4WXwIN8dnLZCEHcGaFg72X3H5O1xJ5BdSUnLlq54udLVIG
	 oJPnOOK1RmwqsWcxJ3H0ZuOuMUAFWoWGFbTESNddRGYaqyNegidFckYSic/CDwRKuSe0R
	 wRcFtMtbsXq2aSFmgDo4EBomBShd+mxMlcJczPoicZmeSQis2xIX/Sa6DHn//H3dJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
	b=mFPqnJ8+my+DjFeVYgxoHvHsk1c8XUUOCjHyw0T5yaWl09gmOT6mhVSsm1rS1LSawhm3
	 npQLL96yyIGrLYZlew8LRI/n7AeznaFc1xaZMVG9DnV5k6BXlVakUK2KTriEDDqMNawlT
	 SDPCHmVZwPjWLRuvKJi4btlgEkO328MaMh+F8zEt76koVuz6IvyOrY0zxxZLwPIE1T6kV
	 EGbo2jJnEDqcvguB4rWxkw0ZtElx/Rlmg5ADQRiReuGvnB0Q4XucZLmTnh1p7FbU/J5wm
	 4MnMr3otyR2cBZSztb03GvwjEGPDRU+QmaWeCd1k3BfSmQIAnqWuQ3gPHyw23Yr1kCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNcyWTQ;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBC9606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 23:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNcyWTQ
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5363316fa0cso129219751cf.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 15:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796168495; x=1796773295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
        b=OVNcyWTQm2ZbOhg8UeILPt4Mz1yu9+Ba3OHoAzG1K11XDy88vQJlIbiiIYTNHdwwX6
         44UF5d/zbeInoewAEFEPqi8G933TZB9jVg1VjB1RVsp9oFp6v5R/e3sGSTYpb81ltnfm
         g2OR9RH1cHgl5zgDOP7Hi0anudotqZQkWf848T8Kz3k33ehxJIhU9jWB01VH9yVSGuWj
         38kgOUx4LUyNdHcVKkiCCsdYo6XQeXmDTCHOq4Kb2oNDi/Ol9agCJ6iAZuj2U/hdNUw6
         kz5sFopcZPOUoj1GgzKUEqV+ySNrFpKgLMO3a7+ticLKtihk2BW9qhf2O76k+irryy/q
         jmIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168495; x=1796773295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
        b=YBRXSf//Hol5saUyR0GN0YZbwBXO+/XHDzEIRugg9EHhS+uE84l6UZBV2+uqq7HRSt
         qRJ2WDNQl2Iydq1FW3d5irZm5UsDJSMAO5w+IKILx1IopdfrnpNcHHstE++mkFfnUTlv
         UM/gc6v8d8DGM6jRUPENDuhK8FIDxZFjQ6CiloISqScstcTkJLnBELzRbPl+obPChHbb
         OCU3KjG6WaH8ZjVYvtl+Gg2vdBr74ElIehiTR+lINlmfDcbFUgvuurJnDacsC/0/qz6n
         ZRdvvMnm3me4YkIsllfjjt9wQWTaOMwXckUFCfPeUYJtfHdwa7bR1fsFztB5LgF4Z72R
         k44w==
X-Forwarded-Encrypted: i=1; AL+hErEUiw4xssyrU3XdyFq83/7kGgr9FzKSu6S64gXSA0g0AppyMrq465n/2Ekuz8t/eEyt+BVJ9BTNNx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jPzD0PXlBcv1d8eiRWL8D9AE9UEkqIGTK80VnEg5XQ35AVuPV
	LNAotwa4pmHj8l+bhnsfkV6q10pEdo9KxBSxI6r8zc7MHmLWqAbC0t4=
X-Gm-Gg: AZFdTZeqUExr9+VFzUB0kjvWJd3eX6qFeMnbM1na19hvdxycvZNsPpH4ptqqO2+Tl+/
	LSdt/8gvmqaPvj1oQtxet6uJr7FrjApQWqYBqPMO74RdjhZhpQSsGtFzy5VOwDfyuH+mBeMzba/
	HIpbSWS+2uB4u324cTRwTtKGxsyRcUcOVK5J7rNTkYXNGnxNPfeW7ooe5f7l8x64Bo9R52RR+8b
	f7JJaOd3W02cI35Zux35Uq/0cLbueBiecnXLYzbbdfmHQyEUNBHcAvu+aE8blBwVzIzYQCMU6YZ
	nmQgYMj6yVvktSXUaby8ZXfsxor0zlFdvycU24LHpkPfzY2QecClpFDfp4HPX4a7daLHPYjSouv
	lcX7ZlJIpNA7GhaLI8/BXLyqmSIOCA/fsa6Dt6xs9frqqCWlilaHNU/uezU3QpaWATpOI+AS/Kg
	jGJFvOZVGoOymUai/24mg+sByTMChqtQlGB5MRMfTdb6aDYiYrI8njTdh5AS/c4JD0CP7bZp06l
	IihvViMscvR6zw+loo808AfUv02Oz8y2LB5TtrlfwizXOsXPRRbUkVy973InSvjuuwfiVDLreNt
	qwcf
X-Received: by 2002:a05:622a:412:b0:537:a19d:41e5 with SMTP id d75a77b69052e-55d76a5b313mr724774191cf.50.1796168494765;
        Tue, 01 Dec 2026 15:41:34 -0800 (PST)
Received: from gmail.com ([2a0d:5600:24:6::13])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788ae02fsm317270951cf.29.2026.12.01.15.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:41:34 -0800 (PST)
Date: Tue, 1 Dec 2026 18:41:30 -0500
From: Kyle Meyer <kylemeyer0000@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790
 PG-ITX/TB4
Message-ID: <aw9bKpMUvr4lqr_S@gmail.com>
References: <aw8mrCT3wFLjeKFc@gmail.com>
 <73c92edf-8237-4daf-bc5f-ab714725d1c5@roeck-us.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <73c92edf-8237-4daf-bc5f-ab714725d1c5@roeck-us.net>

On Tue, Dec 01, 2026 at 03:27:04PM -0800, Guenter Roeck wrote:
> On Tue, Dec 01, 2026 at 01:57:32PM -0600, Kyle Meyer wrote:
> > ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.
> > 
> > Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>
> > ---
> >  Documentation/hwmon/nct6683.rst | 1 +
> >  drivers/hwmon/nct6683.c         | 3 +++
> >  2 files changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
> > index c47b0709c5e7..afbdeb3ac33a 100644
> > --- a/Documentation/hwmon/nct6683.rst
> > +++ b/Documentation/hwmon/nct6683.rst
> > @@ -66,6 +66,7 @@ ASRock X570			NCT6683D EC firmware version 1.0 build 06/28/19
> >  ASRock X670E			NCT6686D EC firmware version 1.0 build 05/19/22
> >  ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
> >  ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
> > +ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
> >  MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
> >  MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
> >  MSI B650			NCT6687D EC firmware version 0.0 build 09/27/22
> > diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
> > index 3e8c4db0ce1f..1f3ae44e6f97 100644
> > --- a/drivers/hwmon/nct6683.c
> > +++ b/drivers/hwmon/nct6683.c
> > @@ -184,6 +184,7 @@ superio_exit(int ioreg)
> >  #define NCT6683_CUSTOMER_ID_ASROCK5	0x1621
> >  #define NCT6683_CUSTOMER_ID_ASROCK6	0x1633
> >  #define NCT6683_CUSTOMER_ID_ASROCK7	0x163d
> > +#define NCT6683_CUSTOMER_ID_ASROCK8	0x161f
> 
> NCT6683_CUSTOMER_ID_ASROCK8 and NCT6683_CUSTOMER_ID_ASROCK9 are already queued
> in hwmon-next. Modified to NCT6683_CUSTOMER_ID_ASROCK10 and applied.

Thank you!

> >  #define NCT6683_REG_BUILD_YEAR		0x604
> >  #define NCT6683_REG_BUILD_MONTH		0x605
> > @@ -1250,6 +1251,8 @@ static int nct6683_probe(struct platform_device *pdev)
> >  		break;
> >  	case NCT6683_CUSTOMER_ID_ASROCK7:
> >  		break;
> > +	case NCT6683_CUSTOMER_ID_ASROCK8:
> > +		break;
> >  	default:
> >  		if (!force)
> >  			return -ENODEV;
