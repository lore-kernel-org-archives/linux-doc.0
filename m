Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848456;
	b=VDQBQqlMWhDT2MqTw+ltUZhS2SjqEQxUn09E1/FxAoWkRF1brqbnviH5sAPjPdMn94XT
	 Qr9YzheVpUh5FFG8Qhlqv0zgKSmfUWqrWsHmWbBU2jSlzK/3u5QJEUdVRdyS76irM7ApK
	 khY3+qdMVJzCQ+w2LAGTr66SQ/dr+5KuNJw424+X3Q/q77YSVSqW3ne+5v7268QxeWdGY
	 9TOmWmcjjjW6rpqqhc3f/L5lKrb46y+0zXOQp6nQiE5Lu8tDkF+Z7d+1soryJ09NohqTk
	 WWxkyq+5VdcLbI87GQmeWOeo0aoH+KJorX87/2FUI5vC9K+AC6xpj9+g2za5/qIPAmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
	b=EOHX/BwuS0vxITQGI73Q74mFoZMa2Vx1p9O9a1ew+xvXLaB+EypTXXbGfODcTmxN9EXS
	 CCVVHOiRRHLGdtSSgNTcHVYutcWus7/aqqsjyQ99CNkj9No9lvdxz7Ke/tBZQuOaH1e5D
	 dkSx4begWRjYeAUjLry03uZuTukHLBsgPlB3sQiHFy4L/0fpfiZJUbgg6MBbLUK4LU1aY
	 DGaDLobi+2O+8YFpPIet0qaB1mUXOaORBHxA98pbjjhKcZ2V663ryd8z6lJK0lXBXdIX3
	 wLfgV71TdRLIc0LXWZenn4kbUtn675zdqI/KZuuPWtGNj8poZZ2YYv/JKHD0zRzS6Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D256606A31A
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 20:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D256606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04b676219so9596085ad.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 12:34:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848455; cv=none;
        d=google.com; s=arc-20260327;
        b=oGQLGs44gSVowjqbuOiucpxh6wpZJEzYlZTv/1OTFD7GFcWqUMV4G1I4ASMHcvhS7A
         t20MueeXDMZK1WJYBzgkO/MRy7HuqNL2SfPkd40VlH9Q6TA4vyEp29vwHaElOq0XiGef
         V7BpNCn0rLDAr9M2xmN8j9paHTFJ0IKxMBXiDtQrfgv8hva0hcKLhvkrLnrtTqKGhjGI
         XgsQQcT21GKH1g+yWBBirriXBdBe0DqsUpXT1fA6zc3F7XAkKltNMElUb2Wo4txd5sPs
         W3wfZ/U5YSfCFs56K2JTwQt3Iz5IMsneXVkwg/5jicN02pKRV/9t36Klh40TCgMhGkAQ
         Uang==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        fh=Lso29NtGGerhGGlP8DtEzjGU0OdDio/o/5UhwBGb4KU=;
        b=QpIhLJfPgZiuP59L8j7miRgX5JZWe7zLkjqBCV+Ukfc8BPP0VmZhuwkKgbOm4eHnhZ
         wRUJ5M0kM7c1F4+e07EiG+x319kmgkCGtgrLIrJKyqnluH/GqBtteGtoWfMXl09eKKL/
         2xtRGVI2n3FRhabgh61RwwH1B3y/8eHUf2vmvmtdnJJP8ms5j54FFFCmec6xZOFCHrKy
         qm/xHtsk2vtGDgjwP1+RZUY4qI9/jya44DLnElJ84TW8UP/vwd6H/E2aujBBMd/feVri
         jNJjn6yQ/ejN8suErZ551fajQO5HAC6ozSHaQ8Wfl3aYDOxuAcPdhNwTAyHo7grPr0nj
         mVYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796848455; x=1797453255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=HYrsiXDT5PsmAcMVKyavBPrs9w8UHAsokqlHeD5LVRvZr66o2JQWD3VhRYLh7emBii
         dDiQX+LlDBqXlM3wOM/4oRinAtiiG1n1TUWDhgU4+BHSqqBtH51xRe+T7A1yxgiz2Tev
         GFF1BTJQtJyMFPvGPPy6BQT9CSJh1jLW9j3kWFtPVkZYwJ0DXCmgkayN5VFYMb/StRVG
         FJPk70tCrXJmc6v4wtVo3SxLlDDfvc5xgrsYO+c+JdvtwKnKo/w7OKzYUPfCH54owVGx
         VtmqqXPmCRvd1J5oEEGfhV8nNiVo9zkEZ1sncFFY+wfYyMXEU4j8TvnSsnIjoy3RwGgK
         oFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848455; x=1797453255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=mU383GgsnlkgC6wU5D5kxPc1pbzCHFWVY6FuASEmZgmZhLxhjxcMavFXWVPSXDHv6U
         NZMHO2thxdcd8P0I5jbjD3sErMb+0+XpIoSvHx7gpPglsQ5j3QN51bYXEcjLJxuqrakx
         7V/bJc2+GsPvJg7yyggyexZCZPNJM92qO3bR6+X8ceDRuBuPXGVe1B1LKMGnO6KVXLJf
         nnqM0Sr2xjaPEBt32tBnJCGfd+Bc/YbwkooF3cmV4+gODNUaGSABjVa7RRApY+5F9JAg
         t7PS5TDRTbnMTY5wUNXQVb+Vux/+QI4KHfCtR5bqTsHddWVlI+W25c78/AETGKKwvX3S
         rOfg==
X-Forwarded-Encrypted: i=1; AL+hErGYAWIp/QzQ2jzcvoIcHku0ICYv1fdKx9mRxQ8zTYcJ3gC7XplCa1TE1fmWq34NEzwvw8fHVng67Xk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBoKVzcwtDXac6E2WNDoyNEm5pkVweo7CctHs1+0WgIwSdpKLV
	JBYjHa3GCWjKRTLQibTXf6w//j4UFEj98fiiHLExr0EYQl0Rc46okMN4ubq4ILx+d4/sk1QMbmQ
	3Dd0/vknJSjdVqpFvXkVnSWZiIgFcHIjanl6ZVSvR
X-Gm-Gg: AZFdTZdhTRtssm2q8mwHl+7DNq/i5c/mIvy743SA2lV9UhitAhaLy2QP7CmQNCsahnn
	CavKN3zBD9TwCnMoAZYsQpmYQyZCp+aIcsFWUuEKKENd2kXoSQlaytvIt0tJlPuGPYKhcOacUae
	JMWYgFDnYCQiKrMHpTAL4Mjaf+KEQ6l78n2HtyYXFq+AHb6i+umYUnrdW39Aqr+vyCiuxFQV4mt
	tHXZfY4p8/2E+68S7FTD19FKhlTrbNNNqCCGWJasjdN9FZTTpK5IW3CRJH5sOJErWsMls3ZpvaZ
	nA1sbyV7B2IWhPwIaJmAFCc5q9ou9UWWbnNtGAuraIzPMVdenyGUaxjQcQDRaaiILW55PJQY444
	6kxV90VO0ymgik5Qb7l8ZB/KrFyUwZCDeZSbFkHWO5HBQ+BBrS+ZAFf6fFmo0QgYLeEO9SIr/kw
	aTcaCMh9Ar/Mi7JQ==
X-Received: by 2002:a17:903:3c2e:b0:2e9:3dd2:a90c with SMTP id
 d9443c01a7336-2f42c559738mr37434825ad.20.1796848454912; Wed, 09 Dec 2026
 12:34:14 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023171508.3460300-1-acrate@waldn.net> <20261029151432.27642-1-acrate@waldn.net>
In-Reply-To: <20261029151432.27642-1-acrate@waldn.net>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:34:02 -0500
X-Gm-Features: Aa3M54ogR_FM9BkrIBFQAhiqB2eH6j5hw0c1pFD86PTFmGHXSL-1K9wYQySinlc
Message-ID: <CAHC9VhSgTqS64i4s32Na3UnOXt7SKRM6xgBiOMLWgW6Q83qY2A@mail.gmail.com>
Subject: Re: [RFC PATCH v2] loadpin: allow untoggleable enforcement on
 filesystems which don't appear to be read-only
To: Amelia Crate <acrate@waldn.net>
Cc: Kees Cook <kees@kernel.org>, linux-security-module@vger.kernel.org, 
	James Morris <jmorris@namei.org>, "Serge E . Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 11:14=E2=80=AFAM Amelia Crate <acrate@waldn.net> wr=
ote:
>
> Some filesystems, such as composefs created from layers which are entirel=
y
> read-only, can't be easily detected as a read-only file system. In additi=
on to
> filesystems which are read-only without having a backing read-only block =
device
> I believe this is also useful for cases where immutability of the filesys=
tem is
> enforced by the hypervisor or the host, such as 9p shares or virtiofs.
>
> It is still desirable to enforce LoadPin and disallow toggling enforcemen=
t in these cases.
> This patch gives system administrators a way to disallow toggling LoadPin=
 enforcement even
> when the immutability of a filesystem is unclear.
>
> Signed-off-by: Amelia Crate <acrate@waldn.net>
> Assisted-by: Codex:gpt-6
> ---
> Changes in v2:
> - Move new kernel parameters to LoadPin.rst
>   This is where the existing kernel parameters already were, if its prefe=
rred to move everything
>   to kernel-parameters.txt I can do that instead.
> - Make loadpin.force_enforce select loadpin.enforce
>   These are the semantics suggested by Sashiko, I considered this origina=
lly but wasn't sure which design
>   would be preferred.
>
> v1: https://lore.kernel.org/linux-security-module/20261023171508.3460300-=
1-acrate@waldn.net/
>
>  Documentation/admin-guide/LSM/LoadPin.rst |  8 +++++++-
>  security/loadpin/loadpin.c                | 22 +++++++++++++++++++++-
>  2 files changed, 28 insertions(+), 2 deletions(-)

Since one has to modify the kernel's command line to do this, why not
just disable the Loadpin LSM for that boot using the existing "lsm=3D"
kernel command line parameter?

--=20
paul-moore.com
