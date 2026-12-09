Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796094;
	b=xSN3tpkmJRBEqIHH1AUOq3vwqtENyQKs9U31mc/dxE6ZwaSq/3hvDN6/JvBPt/vE/qpC
	 f5KzOBrnPku67HBCjnxAbo/YRXEPQRDowFDEOchH621zmIxBeUmBS5sOPW8sh0B1ch4Ke
	 6cNnssBelYdiwvLwz6VPrGF/X8Um7yfxvKKJ+ertRPHCTMPhROBPbkDQaEKZB/7Ii/ULm
	 /RU6lX5dsKTsL91Pi4Zx2GQZvcgav+Fpp7bV6UufS3M1UjQeT2I4saQVlp79haMHtICi+
	 X2QEzl8UqaEvMRIvbt9Gn5b8KI1r5mEPm8OwJAmuzP1fgBUrvcK+HOqDChnOTPv+GJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NmfZ+9aI7TvPZLG+67t5u76erAClDlM8VHfqfT5afPk=;
	b=Clc0kvz6QgPPOEA2UxghQApz6c0OwVBrEGEL1Qsctr2nM8I6/BMCLQpGKcxt+FHZXGO8
	 DCHR6jSHYuJs8A6mXMqKHThoVWguSYPHogCM6A5v2G11oV+4828zNFYCZSmPh6J0IxGBu
	 7MORH4wEf2js7NC0CWTkbnLTFkFQvZ35eIYQO7eogUdx24e3Vn2oAZAkyd1Tmg76ti9hg
	 AOA8IJLXxFkGltxxV4EcZ1hvGXl52oSdPuaL5YIsiiZ4Mx2g2fi8n48XzblvEkkdDHmZM
	 2hfwJStAZd502Pwqn2hMp166lGsfnAFCNWTQQ6OedkxWBjEKA7e8nuXuSJsBHzsgbmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trHDouHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA0A606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trHDouHQ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so664102a12.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:01:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796796092; cv=none;
        d=google.com; s=arc-20260327;
        b=sX1mIttbc8aROhtaJPTGsfPvh7Xle6wCBqQtpMrF5/eYsQwXj10+4G5MNU+zN48t1+
         wx333rwb2khLJ3kBrUmD3xR/0mVL6jvs2bglvde+XIixBWfaKdwSNmBWpFi1uxhEcJPZ
         bxNPNPc4LTJagFSabsoa4p8kHLHPoUj/M/GDRNHP40WUIv1yq+gdMd9z4wTlDar7zBHy
         ijbVSVCzdAGgWiQgo8NodXW0UbYlgUqH0ngVtsrZsjqmtPoTknN4K1i62R1CqBmXzaSi
         JlUtxtTgYq1Uk7qDR9cQsqsxwdBBCcvshoOZpJrOJJ7dX59oqzZ0YcCtBnA+Es722DHp
         /vpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NmfZ+9aI7TvPZLG+67t5u76erAClDlM8VHfqfT5afPk=;
        fh=iO4BfqulENTXHAN2ta0rFE1TA3IVpEdNZjzvG0v2pvM=;
        b=Kddfe1ZiQtS1xxP5IgsEY5hoqWkezFtkw6IJdrujzbogsBTcQ2ZNLo5ao41Eg5VUe8
         KJt37EqSxOy5s5WLzdQo1lQMXXTNOHV04tZc+FgfmkpAR9sXl+gcyy0Orj8a6LhjVP3N
         dMuhpBaRDbXcd8F31xRaAoMfcMyy73ScIvrnfVuNua6jV90ZqBaBUmDjuSapTTEqX4lM
         an/HKf/aU5IJTM0iWRYXBzOVfquVXfCuaD6QhgsXCr6MomneBMx9+ewlzDujNyYRpFU1
         eclQ+GvxE+hkdXKSgzi7D+8SvsiRorL8MIrFtihtA/8gm94dGj7qLlV2Wxrxf6L5Ef9a
         lFvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796796092; x=1797400892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NmfZ+9aI7TvPZLG+67t5u76erAClDlM8VHfqfT5afPk=;
        b=trHDouHQZRouPzM9yk5N0cHtr+mgvH+lmazA5uA+BWYM983BlZ+SF9gUaDY6qFrykl
         4t6d3NOgdqlJf9AY61+4ZmVUDYS7mZN2XOdXVwG4+ybM/6lFTua/xWwgEPAyHtRg9id4
         BtC081iBDzmBWEXEm5NftFbd0UZHNNmQxq10UWbpcfuSZu/W4maKu45XmvCrXKa9qKX3
         63xf3x0PPKbSxrVL8qjza2bXG6tMRQ1QLWBTnecVvmS5PJBOu2A1oG36DWIcYqPaCVvJ
         WfgiReI3Oh1uoKBsIgPpVXXSHBjYhD4DuQCHBAAFEvVnYUJ8UoxUa/7bE+I4JBXkWisq
         OfPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796796092; x=1797400892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmfZ+9aI7TvPZLG+67t5u76erAClDlM8VHfqfT5afPk=;
        b=zN1FdsaOo08avm43rwcQYaZ9REpkvIK6TU8RRJ7LdQ0KHyyqlIW1VOG7UtlAQ2Fuux
         0SYQJpT5RqwuV+KoLzFtNB+DSCZBlAh3CZRMf+yf0Ck3dTGC4xXjyrUVyAT9K1Nc6pyk
         oVvdFFWWqU7fsMgyccajbSIF3GPuxIfDdyYwNbUasR0mgwYvULSCn+ejtklVsDOU9N9t
         XAm2lVkng2bp6za4P20YPPFUphpScYTC0PJ7OSkM3XBjLZMUWu0KhO5hureIxx+WgGKw
         /ypu8GC4ul/IyjYCE/wRHc42Pc9T6NyAaTIu6y7gwrcdlMtFhLNvV6ufilqMaZNWo5L3
         hfOw==
X-Gm-Message-State: AB4q+uGoh9qn+1juzlY3SCoURIyj72iay6tkFwOUhLTHiyYu+v4j8UC1
	5Kt4sAV/lp0xDMScj8Idlbf0knAbrZ3F2fPXfl3+DG1Ynt6OwLfAqRYt4M2cg7d9bc5R+mftFJ7
	yBsG36exGCNPpmfGL4j7P75bvcaYqvNP3rknXZFM=
X-Gm-Gg: AZFdTZcdmzBMI5TRwted+e207QjWLFKvqslY7wv/gmx/VgSRv0ovExh5YTZyGdvVOVw
	YCT9COb9RPAsa9WS4kElpUF1gom4q67RMJt474rwVO/dMMebk7ySbvDJ2zaEG9lPcSB1gQgQMPj
	2GrygzxVGSFZZpJrzL100PopbLtyff57y0cMKr9Ic9hRc33S7HHzmRBxnxOaIDP7oOfkqBJHDYn
	4Qb8NOANaRaytbv2FPFPV8TB7HIQo36zqVMh3SoyfNxcmO2aOXte2oEeX8BHqHNaE+MxXnzSU8/
	uH2rr93+o5WwMiaIMBOurdxnE6ai+oBBI7Mnn3IHyOZEughWMU6NRPkBlB4q7dv+3SZYYtNCwQb
	/VBPffMWGTE4PtMYDyKkklQcrAMecPpA+b+4/hfZh9sabylD+NxVdfp0svdBUmjr6Mw==
X-Received: by 2002:a05:6402:4148:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6be65e2ae04mr876958a12.7.1796796092304; Tue, 08 Dec 2026
 22:01:32 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
 <axjCZ2BdEo1AnEBz@wyuan.org>
In-Reply-To: <axjCZ2BdEo1AnEBz@wyuan.org>
From: =?UTF-8?Q?Alphan_=C3=96zcan?= <alphanozcan@gmail.com>
Date: Wed, 9 Dec 2026 09:01:21 +0300
X-Gm-Features: Aa3M54qoknEd-tAKJYksh2gYegB0I9jkDkT5nrOvyyWq553at8pY9dVnWiNEXx8
Message-ID: <CAO3e+BhB1OhWvt1=WMrRnSjVCm7PCT6w80AeNZViFp3V_Y0FQA@mail.gmail.com>
Subject: Re: Proposal: Turkish translation of kernel documentation
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Thank you for pointing this out and for the reference. I am adding the
documentation maintainers and reviewers to the discussion.

I am interested in starting a small Turkish (tr_TR) translation series
for the kernel documentation, beginning with the translation index and
a few introductory documents. Before preparing patches, I would like
to check whether there is an existing effort to coordinate with and
whether such an initial series would be welcome.

I plan to preserve technical identifiers and reStructuredText markup
and review the translations against the English originals. I would
appreciate any guidance on the preferred starting documents and
maintenance expectations.

Thanks,
Alphan =C3=96zcan


On Wed, 9 Dec 2026 10:52:23 +0800, Weijie Yuan <wy@wyuan.org> wrote:
> On Tue, Dec 08, 2026 at 12:22:26PM -0800, alphanozcan@gmail.com wrote:
> > Hello,
> >
> > I would like to explore starting a Turkish (tr_TR) translation of the
> > Linux kernel documentation.
> >
> > The current translation index does not list Turkish. My proposed
> > starting point is a small series covering the translation index and a
> > few introductory documents, rather than translating an entire
> > subsystem at once.
> >
> > I would keep the English source authoritative, preserve
> > reStructuredText markup and technical identifiers, and review the
> > Turkish text against the original. I intend to use AI-assisted
> > drafting where helpful, with human review before submitting any patch.
> >
> > Before starting, is there an existing Turkish translation effort I
> > should coordinate with? Would a small initial series be welcome, and
> > are there any preferred documents or maintenance expectations I should
> > consider?
>
> Hi,
>
> Seems that you didn't cc maintainers and reviewers of linux-doc, so..
>
> Maybe you could refer to the similar thread below for more info.
>
> https://lore.kernel.org/linux-doc/P8MJBJV--F-9@tutamail.com/T/#t
>
> Thanks.
