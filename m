Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471386;
	b=0RFLBOiqTprNIQ34NKQEfjJZZB+njn4zp8wrc7AU6EFvC09WSObCb1E47tCylhDLmoh4
	 qb3p6gjZIgOtHVBAxK07II1uz1i1Ls9K7fste+uWmLvIc6UwmKZiunqGHvUf4w9hQXU1e
	 jAefOW9ovOiMU8LNTV39+sV440J3A/CluJscuBSyg4tYsf43tecTQOddqGw4s4uLVtCDO
	 frPexVsHRrA/MmNdfoWEJNujWkfKrMZBDnHE0HkzQv0SzNwYeEtd22fUs3mmXE94S+FA6
	 BOaHNApc1fBWGhVUzoSqyUctRx6Kzudop53sO/HoD50dm1fOoSTm1ZRYEImlg7GuXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
	b=IdC0F89/hyK+vlGEsAYey17zY4duyZ9FoD/98ICzEEESAM3eY8MM556yFXGSWWZY4nj4
	 INRcXPl66iOyeX2BPTboL7tJLNXjxVM7bcZfQjCOAhvJtNk4bs6spwMBkPUIsdICN/ukH
	 SlL4fpFQr4gnpAKNXB/GVicOZU5+9ogbhvsjZ1hVx/a84BFfgRVPYBhZZf83KzOpwps3d
	 E8h/bixtUtpQ/S/GVzy5CZRhoZ4s815nHFzXEOgvMBAsZ1iT9L2U58cu9cdoMe9wOnnPO
	 RSePS97KHVHbb2wkFQvqO6h78d7IOE2R+wNhNQBoL9DkFHZbn0ZlFLCW1CrTYLawD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgYRzdQz;
	arc=none smtp.remote-ip=209.85.222.71
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF300606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 01:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF300606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgYRzdQz
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18b54d56bso9168241.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471385; x=1798076185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
        b=SgYRzdQzJdXCaBoFAusEOsjCC1pMQ53SmeAigbuRWvxC+xz1JEd8rXAjZ3h+ikH5tX
         AeLhIE+dwmJA3OFRnpaTnTC1MgHvc7C8dczJ4ZD2JxeVRSDrz8H+bfV/zWKyd836BWFj
         r0Nwj5JcnWXmEINtu3bwyXkfB3+Fen07QSVcu2Uh0D+mmL75BUpl+cUaUWuBW+Z1hov2
         51iJSIH5pktyE/omTcDBPaco70tAFkpQt4qfRQSv83ZDm5mX/sXmORgPpv55mvCwy6PP
         Jvu61dws9ktARlmj0XjeSriElfEkiuMMsM7mqhXGZLdlFietWgV+Yi74v1g38aNo85xE
         LamA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471385; x=1798076185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
        b=jvoFDtd4Ci2m7ChjtGZCbXElP4F/M/i1rm8zBc4oDWsJ4fx445Pvc5RithSkLeDVk+
         EGEtseNA3PJjm7/JxdTZhv30mWaLn3+HhyhRikGc1/LU2NRW0efUyfoyddLu0kkLQwHg
         MSjd97CD1aqdyr/ofvDtRYMg7fHMKCc0b6/9hSonF4j+CsHatJbUShq0KVKTQFzjlODy
         12v1jte6PIR7cxG+uDgw+fdhLnK+x4j2BN+rBS+794fQ9exYDUy20CpEWEmO67I/rsG5
         1fyyvYm0Mm6FLc4xWF673hMEVcR+sgJ6fosoZU0hv59Hj/lHz+MtKdpTShUpS+RFz1bG
         B5Uw==
X-Forwarded-Encrypted: i=1; AL+hErEJvOEfnNxJkdrc7/NbYXYJfWPEFUbK3NNlMRmDkzh52I0A9eh/dFYYQ+hw5+AidpsCJYsOwfNWU00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFABriJHHAeepMOAhC4kD88JyLafbocVZvXj63nhAJvqVNP8d+w
	2wSW7iC9EEyjYCr/n/LHUJeh1WuZapO8cX6XDMEuk2wel96cMhBzZPMOranDx37s5KLdRFYYwiz
	j8hNJW6kXuQ==
X-Received: from vsbmq23-n2.prod.google.com ([2002:a05:6102:8657:20b0:7d6:40a0:bca9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:2b89:b0:7db:13da:e31c
 with SMTP id ada2fe7eead31-7dd6c356ee3mr66060137.35.1797471384637; Wed, 16
 Dec 2026 17:36:24 -0800 (PST)
Date: Wed, 16 Dec 2026 20:36:23 -0500
In-Reply-To: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217013623.622920-1-willemb@google.com>
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
From: Willem de Bruijn <willemb@google.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, 
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 12:50:15 +0900, Carson White wrote:
> The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
> class_num_events and pd_dll_power_type, which have no corresponding
> substate enums in the UAPI header. It also omits mr_mps_valid, so
> the generated documentation lacks the detected underload and open
> connection values.
>
> List the eight substate enums in header order and remove the repeated
> introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.
>
> Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
> with the directive. Running kernel-doc -Werror on the updated list
> produced all eight enums, up from seven. Codex assisted with the
> comparison, the edit and the commit message.
>
> Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with
> class, power and extended state")
> Signed-off-by: carson white <carsonwhite060@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
