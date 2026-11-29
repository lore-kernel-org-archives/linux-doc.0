Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940445;
	b=dHtWd9FiIKG97qMnlMosLCjJk5tf2QgKCnoXDaJGNkCYi5yZmnSTwlDQcto+Carua1hq
	 SIvIQuyBh+6oYS7nvZJRHd3/SX+DErpSB4TTJxPJcN3sq6R0oIjTwEVy7rUZpCeAQD0CI
	 NukqSffFiEm22OPPUN+PwNhcFODEBpcd5Mnu55z3xRXA+19H61fNaIhDKXtJBgkVAmxjT
	 RmxNZV49DIHX5xlmyyFxQaXlrv4wPpwOUctbmAj8UciaLKsOI4+3e/xa/hnaMITQmOIKc
	 0JPmUT1KlAXs8tWELO/l0Gu3tbA+ZW7pMbwTI5/8aDGF+frdCk/VBio7cFVvcmld7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
	b=ZCxGjCFtBT46Nk3hv6D4V5tZp4FEF/3PqbPlz7lpeu497hPWQK+sicwUbQVBQ34yNHts
	 aEd62F8x7MFNEcaI7ANaVsy4cVk/e/l5ncJQapTz6C4ehyvs9vUy7lym8zRchvf2BWCpN
	 IHuM/UWB46+1mfUyHfKhNjBn90o5WBcgEPLjzrlzSq7AwKeJZvo3T8UB2NzPh4gUJyxFV
	 Leg3B5pQ8yljxsFoUoFqsgeoxGaO2HR09ZZ7L0ghNXMghR27aR4bmSGyXbQIgcCjMvW3Z
	 63c0xpqr3dQliNJbk/XG6dPit/hPwswbFUTvuxSEY6H0XIaVv1iXzfgWWNqjgBeSlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CA3606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 08:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CA3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VAkh+Sz6
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6178426a91.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 00:20:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940444; x=1796545244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=OvyHe/ne5mpZJYUklvmdcIyWP2vUtupv28eoBV2WI7f2xeTfKXyPG8L9cokhx45O9f
         XI3h+EsgB5MKoakEzP40gHyaCwNEUND2QuIhgekkh7/JgFVywxabsgCdric8JfBJTvBW
         xduWOIn2jpKCyMyVDbCl09iIdWabrz2rJBLhJ6/gLzdP1bpS1XjDnOlSPgdT8NDbYtgs
         pOeJRk0UnFe42NrdUE7pbbhdm6kmYap4k6i6MOF8nn7S6yLpSIzEZ4ZO422x+dzN0JQH
         yM/pDZ3zQax9HjXgtTkgF1MQDm91xBkhZ895UP9YIlCvS7UTfe6rsZeNramqEu/vlT91
         E95A==
X-Forwarded-Encrypted: i=1; AL+hErGkEQogJmYi+cYpz8jMbT1138FFUAr6PRrK1E8B6CxfTnXNnWtol/1p0tDLMJkVNshNZvV7qWpUyNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q4VRR7J/3nv6UIDBhUmE2jRxYKiMpNZbW/4V+TJUKyhijFglC
	FW9audpHZuG1JbkkPjf5aYjnq/ooSd/9Un/0SkAc5LDAlqG/Wx4WTifKbufg+3Pja0W0x2j6CIp
	k5OP9fEBtV3BoBhT+ThO6Dl5ykYKqBfuVjOf8ObexBpv4neXJwXH2fORKgvq0KB5MG6v7HCgIB9
	LJBB17Y8z/oksGG8rTn0ldfIqoqg6hg9olAAqtEcO+EplcRyf+QNV1RAff5NZEjdhDhbMLerqII
	ZlGpjf2ybNO816pwg==
X-Gm-Gg: AZFdTZdzE/RnS1Z639rhH3QTgL8pcHTrjdAfr7gKArbajc3RlPN/Xb1b8pG7u6jFFEe
	ovgyWLYE2razuXgZZMBXQOTNLZSLBcHKrrCYk/egeCzo9TWJnKpYUKbZSDV4HCiEfs85fqW14nW
	XwcoqNXYESnbo1AZsM+fxYG4P1D8c0Od7HEb24cp9uXdudpYg8Up1Nc83lAUVqCI0ZkBNdP1qmn
	HBmoKV7YQ3Fkxg3mGZXzla77nlyOXEdr5qFrsDoHx/aSw197r7UIyZP/BzOuOoClKjs8rMDRKzE
	NHnHRQuX+sToZAIW4Dzvv8jS8puPrR1ePpXPk/PUgD7oleirrIu+ChLERtmc3uz2h9xMrOT95/K
	ToeccamRWrwzt/K5fNasVv5U4Dk4S8O0LxsOUExKNxUeEErOOhBEubx8RPfPiroCr2Og9qq3GHH
	hT1HZqt1TJd4+IKQG3PWXgej9sKZGr8uUO9ItNJDSB
X-Received: by 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr27782774a91.23.1795940443603;
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac86baasm19186241a91.1.2026.11.29.00.20.43
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 00:20:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so17740293b3a.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 00:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795940442; x=1796545242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHojPb8UUJUC4ajGmMqtqKB5iVuWqvS6DCfGjbztIds=;
        b=VAkh+Sz6a0WuiTUDMGdQ7EL/KJXhN56BIRwzlhKDCByWaVR2twIP9BSDpltqJKSgP8
         fi0PoiIhD7F4oTbmjXsKwtfgS+quDEgBeL1CXkfeW7loJwfpPQJMGr0TcHjzcCej6zBE
         mGkV2IFq5Wo/yI8V0iD37ZxBAGouhnBodcans=
X-Forwarded-Encrypted: i=1; AL+hErGrASE4Wj/eaVeMxXjCHd+DDLyYB+WSuaJ2CrVCE8/Y/2GsNeJblj/Qrk0DLkNu37pZPwBQi0Kc66I=@vger.kernel.org
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr28577356b3a.42.1795940441922;
        Sun, 29 Nov 2026 00:20:41 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id
 d2e1a72fcca58-8c87c8602cemr28577340b3a.42.1795940441499; Sun, 29 Nov 2026
 00:20:41 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn> <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
In-Reply-To: <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
From: Stefan Chulski <stefan.chulski@broadcom.com>
Date: Sun, 29 Nov 2026 10:20:29 +0200
X-Gm-Features: Aa3M54qXMnqx8hJ9rNw-Gdd7yCZuMXyMqbvFHhBvYar6VTC1CitLzXKF1Vnz8qU
Message-ID: <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: Huiwen He <hehuiwen@kylinos.cn>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>, 
	Gil Benamar <gil.benamar@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, Nov 17, 2026 at 4:57=E2=80=AFPM Stefan Chulski
<stefan.chulski@broadcom.com> wrote:
>
> On Tue, Nov 17, 2026 at 4:40=E2=80=AFPM Huiwen He <hehuiwen@kylinos.cn> w=
rote:
> >
> > Hi Namjae, Stefan,
> >
> > Simply routing WRITE requests to an unbound workqueue is not sufficient=
,
> > as I've observed performance regressions across a number of workloads.
> > I've since developed a more complete approach and will post it soon.
> >
> > Thanks,
> > Huiwen
>
> Sounds good, please cc me on the new patchset when you post it.
> I originally tried to keep my changes as simple as possible, but I
> look forward to seeing your approach.
>
> Regards,
> Stefan

Hi Huiwen,

Any update on this?

Regards, Stefan.
