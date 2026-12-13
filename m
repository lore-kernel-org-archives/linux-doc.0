Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167076;
	b=uLEhrk8P6W8K+t7+fTwpnwH2XO5uUcxcjW3VaIB2gE47wJ0SI/X1v9KwdHjD8da9PBCB
	 t+Z2lnJlvcWgkgAX88jsUPPBh4w3bDwLnnnuPmWX68AIni4MoyiYEG8R8jheqi3ofC4yP
	 rHXKJWgUlnb2DTdOdE5m4E6UjFdE6eP3tMiAf0VglBHAJt/m6GOQYfrHALIgRHDNg0TL9
	 pW+3uCu1U5aHINzo6yebxsXljdYf9gdpqNFsc2Oi1jxOfXX3pySB5GtdtnS6P75y7j/Eh
	 JOx4El3Bs9Q79lPG4KBVI3gJ4Ut95l4smUugohOiP/VrajoVaany/boeeBEANqtKZ9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
	b=OThPi1Ad8wWhzIvOgygKfgP9KFVMkouqkYI3bb8SzVIFte1c7ixV1yyWhEO+OdY2TM84
	 LA+vwlsTJS7XPX9AvsVuLtau/JZ4+lZbJ2GcfCNZ2DS09w8hp9o8h+3Mj3yr0cKVolkHT
	 gBhgcVSg403U/mIG7VXHhv11M9j2ypf4bw3sxvTaGf3gD3dCuKXbfYxgjW7OPxn85+y9d
	 F7IioWN3J07AKQu0UWHj2HS50OXPduGFUAILArDjyc0wXCK0OdS3ZHAYm1UtfzGDGL312
	 vAeuZ0NHimLxDfOEgx8kMz6ao3SBSht3UAowVI8lyALMoU/BGaDL8mHoTQpGA45+nZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JctzkFdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F476606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JctzkFdq
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db1ef651e3so1497161137.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 05:04:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797167075; cv=none;
        d=google.com; s=arc-20260327;
        b=qsWVoHfIFe3XoV5Un1UBeuDaYkSI08xlKyfg1pmRL/pLY9yNJ/6KLdtAsn6Ala+9Bo
         iYov7iLl5q37TjkfjPc5iWD1O5coFVZ5BUsasy7KGe08GTe3oc66wdBRIkeY7Jt9F+0w
         bDC9YKpi6qQw5RYBzXrFJmWLGTXuCpLv9atY6UUI1buB7Jdej7XzPxbz6OV0pMGrrX7s
         Jz//pIGVVr9T4QzyWr46QGWKg/yDDqScjgshsCDVqWk6LsHdgeXVqWY29byUCYCmMumo
         fdAppDAUUDqFASEjLpMCmPZ3xrDJtMMcO85Rr8BExVRga4jBhYGs0nMxWXfM9nfcxrwX
         qsww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        fh=iIzzmedarE/5Bxtbcyz9bjGJiHsbPzXvxP47EsZW3Eo=;
        b=VN+1ZIqraU+HZSgIBpX7xrwjzZiMCi4o99fSWDnD7CqonHAXNQy1iLsHz1Uokz1hn4
         cbS6e7I55o2Ldxnp9QHZVrThCBaBcPlPmy74lTAL8921e4bL6iMK4RJdbm/758exu3IH
         2YZOZTmN89xBc89yHLke3+w7TQdYLAX9zSJh7u9ms23JBm+kypbYYkdCL4eoy4YJ7m2p
         MxSFBUCkZAIUR20lt7vWKuJewlSHP/6zTNd2RESNPcsILHkHHoymXc7XZ8Gr70iQDWur
         zWsJoGpmx4EFh8YSunLm6R9YmgN0BiMcZkFn7h2BJGv0G29QLcx9jWQznv0RFLNocfuT
         ukIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797167075; x=1797771875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        b=JctzkFdqmxHEPqkAFVjBndSPstOg5f9nEmhKgWTC0A6FuUBFSwdbDF10NTNYUF1IFy
         KouH67oUv2eJw0IxNTXB+WT8s9dx8w9v9Nj3NnQh1eVaKDbX4y7baMK2Gru0lqNJEVj+
         rkq4sRn7TI/aVE/r3sSMGPODr3rcKNrbmAxf4kJYo/5+AoDVvJnLPnT0ke3zFwVqZVjC
         +WnKzcZX6JdrpxNhkoEFTuF9Yvmq8sxVUYZC31s64d0P/VCIUNhBeiABetbnBf+SvoLa
         V0Ld7dp3mCPJOuoVLFyeVJoP2jyptEZrGVH7Jrio3ZGhkIQ6mxViWRsIXJrjxXVOnvAk
         Em6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167075; x=1797771875;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVIzk6kDACFCownTX1AsvmwIUIIAnsNV7RLMudvcUpQ=;
        b=B6SNDpBs9SySEnX6UwMbjEyzuUc36eEh792F5XLap/nxqglF9a+OMZcfNtIgGppNfI
         7FYlbzEEx0kIH8JXGRl8dtOEXJb90SPa3+elFDyf3EmURBprVoYqeq+Qf39weTJ5pUAJ
         77p8LOJfD37RYeNQ+3t5Wq/AzEz42wUSMRzoQY7AZPTasGrpSTXTlILyFp/6qXQb3mb6
         CO7AXcb5nKx6Emind/ecnosrUyc52nCGU8z+NN2IgpZE9qjTVJ/2rtiojb7OhyR6dJjy
         AoBQcIXgN8U6NOFzF1bXi9i0IG9HRImmqPfsNTeHEBpq2lkBWFueA/Mmn7j1SK8nD7lD
         jAXQ==
X-Forwarded-Encrypted: i=1; AL+hErG5tsA20J83AsJkIyW9ZxTygLdhVyJZzqu8sFwKJfRtIjSyyOj+JTPXeOAaFLbaOEync0V4hKzbu5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+bsq4Od/YaqOyad0++e0v+iqiKW4yzhFSc17ZrD5GB7WmYZNd
	2OVLwsp29qto/OxJOOrKgtKfXET6n18EELWlu62+ZQxK5g9u6TccPV4x+viRx6VCDMUtj7Wfw1q
	bBzMPSPdQC8SXo11uZHevCCL1l0S4dtw=
X-Gm-Gg: AZFdTZf4Q0i0Ys1nDw4iKGG4FXBmR/5J9MJytPLsTsAAdW8wR3nqEyPPwGA4VEWO/8T
	AlQ1SdxeXXNj5RBH7oP08UaflF2LbB49rJyTANBg+Y1FpW6aJu3RQRmfaTfuY9Efxn3QCEjhyhf
	1ps8XpxgmD1O2kqpWCRarWm1kQyFrHvwagNRmGW9Hfvjw+RhOGxQ76HZwJNksnf0CO69tOPFdgS
	moeS2DB0vMlxBmZIqxCnkVhe3xWzroPjhiSzjOk62zgSEeaBGDlvwFtDNVAyXt2sNE1Z5kOFYP/
	fPg+78HPbsYCMbETr4PJzJZ0ukGOQLhON3JmR3SlSkYx3SYytlTowPT6vqOBsTJWUHDtjv4NiQm
	G2mfFxG666w+78OAWy6e/eDhq6vMACIzhtiCJyn1l3oBH1hMEp3uuU0rWKXMvcyru4ydMJsK0Bx
	6y7dO4mX1CfbZWh46uzMumuO4Go0JXOQJqzErgUGj1jq28urkDcLnzSThh9Iga7bHtfxyWL0jMV
	JBpRkMdwTEsjIBhZZ1tDCENo5z6dnesVDuQYkOZEHLTnJVMwg5vJAD952XqDwGPYMi2MRyLTsY=
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7db8e1906a5mr1971476137.26.1797167075045; Sun, 13 Dec 2026
 05:04:35 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020041340.447727-4-lucasadramalho@gmail.com> <20261212001439.932415-1-ic.gabrielribeiro@gmail.com>
In-Reply-To: <20261212001439.932415-1-ic.gabrielribeiro@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 13 Dec 2026 10:04:23 -0300
X-Gm-Features: Aa3M54pdQTSePm2_CsloH90jlCDUcwjJkx6XrIcLSmdOST52sJ2IrVTTTty01hA
Message-ID: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
Subject: Re: [PATCH v3] docs: translations: pt_BR: translate stable-kernel-rules.rst
To: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Lucas Adryell Ramalho <lucasadramalho@gmail.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em sex., 11 de dez. de 2026 =C3=A0s 21:15, Gabriel Ribeiro
<ic.gabrielribeiro@gmail.com> escreveu:

Hi Gabriel,

Lucas told me he would be traveling and could not continue this
translation, so thanks for picking it up. Since v1 and v2 are his work,
please keep him as the author and add yourself as co-developer, like
this:

  From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>

  Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
  Co-developed-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
  Signed-off-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>

Also, I could not apply this patch to docs-next:

> @@ -65,6 +65,7 @@ Estas s=C3=A3o as regras pelas quais tentamos viver na =
comunidade do kernel
>     Declara=C3=A7=C3=A3o de Aplica=C3=A7=C3=A3o do Kernel Linux <kernel-e=
nforcement-statement>
>     Declara=C3=A7=C3=A3o sobre Drivers do Kernel <kernel-driver-statement=
>
>     A interface de drivers do kernel Linux <stable-api-nonsense>
> +   Tudo o que voc=C3=AA sempre quis saber sobre as vers=C3=B5es est=C3=
=A1veis do Linux <stable-kernel-rules>

The pt_BR process index in docs-next now lists plain filenames only, so
this hunk no longer applies. Please fetch the current docs-next from
Jon's tree.

rebase onto it, add just "stable-kernel-rules" after
"stable-api-nonsense", and send v4 with --base.

Thanks,
Daniel
