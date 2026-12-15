Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322541;
	b=krOO1pP6/tzDKl/NcineqAgbmjXsX0YGP8HFj1hBzCbvIdIis6SNAIxiJ97lP1n9FUnO
	 e+hwkdGARu1EEaa8W+Li5Gq44cCMYb1eIHhUchnuXK9+MV2h/4aaRExTU4C6A38Gmbiw5
	 fsiNDwOcHapa3UWCXLWGa/kFidN1102s9v613Ant50utyAkw8NzdOsbPZOjhajPTXxwNO
	 ekAAmLjzlMS7WzDspQLnQSAvS40uVETasSt8z12uYrE0bBgxn9bLW+hqnYo5luWAH3wzL
	 X4UWTOBPL2WWTbOpqRuPTcYVH2vnwwPEEkEYBgDtTBAyDqMUGJI/P+jGhPVEsiV0ydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322541;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
	b=dEjHrCS2FNMDe2JnMolmQvTfKDrhbZh25jgMVGpjTKa8qZNwQaXUhJVeWvDoYAhu4l3M
	 VvrAOxm3AWb8C1VviG/fryHzYF/8OCizcbUinDweD6p1FGPSgwrdKtQIArOw5M/2a7U1e
	 cDO8keGrA0QrIxh9RoPAiyfhZJO2ifM4jYFpi41/Yd0rDDREc+a2xyOEqPaazj/HpenR5
	 eoftBkbq9Vywv9/56/As0ljCzH16oW19m2GaJ6dR7sfjOpjXZfuSavBMKCU3ceiEoOjxo
	 ON1x59jrALQeITSwgCaUUUdXEpA3bPZtdDnLM5dOft7VUHoZOtgaJGtTwL++Bk1baRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gatfPMvJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RxBdM7ZZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF7C606A321
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 08:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gatfPMvJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RxBdM7ZZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
	b=gatfPMvJHazESd2I6I1jhHnF04A2IPda3AKiZw2wUHiiHc96Silp7HmPzPWe9hN++ZOQa5
	jECMD1/Fispbj46PRZkSnHgHQ9Phkxy5ijdxqEk9UU6hEhqJ6nwL4M9O20Wes/qCJUuHrS
	D6M5cm77SKY4rtLJz9K2DhW/zoVDz/E=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-TZ35R2hBPnOKAGRCwT_cTQ-1; Tue, 15 Dec 2026 08:15:37 +0000
X-MC-Unique: TZ35R2hBPnOKAGRCwT_cTQ-1
X-Mimecast-MFC-AGG-ID: TZ35R2hBPnOKAGRCwT_cTQ_1797322536
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e9a85bf034so67801f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 00:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797322536; x=1797927336; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
        b=RxBdM7ZZg+e4ZOw4Ii3vDB6/awJs3PKHwugTXZc+GCUWsp7DzCLYsUeTPjCOtwMeut
         XOurcCagsWI4BDSiPYwMk2CXLKCRLgYwersDRPTwzG7mYOrGjOxFCscycHUq/cnuV6Px
         6vaWsH09rF+xobeOesodOSHch3d08GePQNwKMU+0ynkUUuvZ4QbKjPDHjbWSiR5e2UIg
         xOw9NghWz2plVSoj5EAKulBrKg721iTLHeU8csooVXN4Pi/B4MaIjwH7QNrt8Id8Hc7c
         HvsTIuKwSMddezItulCm67u8R++arqOIwDe/cU55Bgpx3f3L5M5e/TBay8pdOvDHzsXg
         8LLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322536; x=1797927336;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
        b=Ybq9rgPrjqcgwFOzMKElodmVLbF48BfjgAc6ikqLBajcVd9Wgv9nQL2MbWhD17gyYA
         Muv59BFDFjYi+tmTvFicEDeugGbFApDQTYBCZaTs5Nzn9Udw7AgM7rfJudun1DME3rwH
         jk7vV3su97YqKAnsyGXJOq4Lvq7PJ/yGMNy3TrTkT7057peersAuDSwgoOvrTX3Te/+X
         6hOvhIPFADkjB/kBVktPK9rCCncJtYuRglzGSMoHHPq11Y2BFWoN1dqeTqX+WQhV95Hg
         nd6ddei39M+Nnx9i0O/WFRoDkEWyZYKXRqu1kwCpQuKEVXx0deZudHaoLdLvj5vP0mCy
         HXtw==
X-Forwarded-Encrypted: i=1; AL+hErHtTWtZtcRntN5VQcZ5pzcpbbKLkWfBzyRw1Qt3PL6hKStyUPH+Ajg+58gZIt1HTh8yy3GVNpLLU5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3EYItcdqdg2vm5PHRDhMIGz8deriMMNIx+KnOxi+wFbgzce9y
	GQ37oD33cJVAVinthzD5E+BjqCOJzljOf1S/O5uc2S3RwnUaMDXSOmpd1PhevpKKfsQF8bgz9E5
	LinelqA9EHs1/5vviXh8qvlNxRRxb63xDzEWjlokvD/7Rm5MToeHv0dHXEN9fiA==
X-Gm-Gg: AZFdTZd4udztuHtjv60YrpVWBofx4fuQahreRqrDfQTQQKbQu0J2XxmYn5gAX3qzO0Y
	sbHx7CCyPpzIpYjxemCdWP03oQ4qbqXHt0A1lC3bqmRJjyzELFhvfoXunNyJtbUzc9xs1Vz1sbW
	Bw+Ndsj1nnsRsKHlp4hcWqgf9q8+OtusYeSogzGRlWJdOCARQ0a4P1bGcet/SrjizE7BUV1Wfy9
	oaw9XqdxWORhKiCSujzxP28Dl0/yRDuQhU/1oF8/3k07C2u5qPPYJC5TIlwHJ7pKz0tjtSebIcA
	TK7Zq8uWtcpGYfGlvUMK1hkDjKE5UQlTGdSKLjoJLOFyDgpuIxXtQOWsTun+cVKWx5H5aMwBykE
	6bWfu0fLqUkJkEm58nKyySm2bzEthHPgXuHX4J2Gdl+h8S+aq4CC+5TIPkCnGMysyxWj2zaqyAb
	yC
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr17026941f8f.51.1797322536006;
        Tue, 15 Dec 2026 00:15:36 -0800 (PST)
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr17026897f8f.51.1797322535603;
        Tue, 15 Dec 2026 00:15:35 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm2005226f8f.2.2026.12.15.00.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:15:35 -0800 (PST)
Message-ID: <f7415563f887bc57524b35f6ed1cbe34a0e5267d.camel@redhat.com>
Subject: Re: [PATCH 2/6] rv: Update monitors through a quiesce helper
From: Gabriele Monaco <gmonaco@redhat.com>
To: "liwei (GF)" <liwei391@huawei.com>, Wei Li <liwei1412@hotmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Tue, 15 Dec 2026 09:15:33 +0100
In-Reply-To: <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
References: 
	<CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB7009AD3DA7BC39C8D5419B1EB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <adf958e52bab320a5568ae5786435979d9a904a1.camel@redhat.com>
	 <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Wei,

On Wed, 2026-12-09 at 15:50 +0800, liwei (GF) wrote:
> Hi Gabriele,
>=20
> It's not so much about avoiding exporting the enable/disable functions. T=
he
> idea was
> to abstract this as a monitor update method, which in principle isn't lim=
ited
> to the
> reactor updating =E2=80=94 I think that's a more generic and elegant desi=
gn in the
> kernel. I'd
> greatly appreciate hearing your thoughts on this approach.
>=20

I see, I'm not quite sure we need a generic monitor update method though.
This pattern is used for APIs that have various external users (e.g. tracin=
g,
kthreads).
RV core does not, monitors are the users and aren't really supposed to upda=
te
themselves.

Using void * adds generality but loses type checking, I don't think it's wo=
rth
it here, at least not for generality's sake alone.

Or do you have other users of this update pattern in mind?

Thanks,
Gabriele
