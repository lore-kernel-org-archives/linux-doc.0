Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217617;
	b=gG4ZAgcsDJfotkN/2/pLE/bN2UBXjlV4haXk5h4Oi9iIQ44XglBI7I1S+C/OzQ+V+Vso
	 p30AYHKfRMDIk3og2qIqli5Eth6/b1p9cqD4BHGDKmbqZ+avFMPyEfrQDY9Wth573daB4
	 KUaM2i0GvbdUVvkTAeL89g2AotRdrEAw7QsP8mH1ygDoMzR7PdHMInj8dsnfab8/YhY8+
	 wjWyWpw6L7mWOOJ/dRk8KCOcbF8ewkRMuOrOh7QxKNxyZ+K5qh/MVoosAkg/su3ITHBaS
	 fwiI5luqIn/sGmKAvRZPrDlrTqNsWKwqb0DBQdGqPmuS1sidIwU2AkBDTss4y2VW2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
	b=Wuvbj6pwAl7sAxMF//ETS+AbDdY4nusC+VL/yuDgbL7RJeE8AXhX3ad0Gdfl1/Uw4m1c
	 b3y6r8SIHeKctggTcn0NBxdGJ8YADgFpbVQxuLOBAXV+qDaofv9ShS2UNZC4waRImiHeo
	 SY+/y38KghaYfuVzXQMa7NMhK+KZRW8eEiOGUyoNxF9JHk2jJhdsnyo4FTVREJkd3YT3B
	 XGI5IDC+XNcJ+AR9OFUDEJzS4zGAMw9ZpkJecGJejEC5s4pKjBI+ajUUc8dp1ees+ztMx
	 9olqCFpUCV65QgrONk7TwB4Gk6vL+cpdn1qdZj8OZVLEYT/hD6ljjtjfHUkqErO3xaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2135F606A329
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 13:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2135F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b50788d48eso17499477b3.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 05:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217616; x=1796822416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=nMTwJ7lUwJPBKx6uTxOwAMU877UEq+tbiLB/OtqXsizkRwbGYcq//wOknUWkPMis31
         ci0237wKhbH+0HiseglH4WpSAuiV3Hhwk3b/r+6iSsRtUOdWua+3IfAAHbUlmY6w8viC
         feGs2/7hw6LNXC/CYnj6PkYS3CrA2y5pWvNV2T9SMEHzOj8W+IkbUytADRyt7fM5wiT/
         DsKDY6FWJEwzcKc7R70xCKSG5W2EKZhUmSxZWatT7oJcVxlrRS5MFyRclL5fj6HqoGOM
         eFBJWlEaLP2ckVbQH5T2z455qJM2eERyo+8MUALXpd+nnto8pMWxpLpAwLodJB+5g8kp
         JnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217616; x=1796822416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=DOBlTgCb46bfMm07iH9irqFARW/41S7PVLSwvFOK1au+6kEInL/+/1Hq1dnp7Cay3L
         2IE1b3nyEOVO2CFU5c8db88HLJEvYECHCfAx3AikYmR2DHtN1fGp5PQDiHMs6+meCFMQ
         f+usOV489IUJ+3xzVuLibfNy5/lNks/zvOlraw8IVevRAh5HbuULfQ3I3HzeLMtuS8U1
         e5EagwCB7YKd6KEkEoIHbYOjcy7HspNuAHCsCmhctFeq5Pi8G+PkV99XhiJuQTWbGTf/
         IcpLxB7efeYaVN0QK4C93SKFATtTIxteWNNNjJDYfd6QJXu/HIZ73lRBMhju04F+NipL
         g0kg==
X-Forwarded-Encrypted: i=1; AL+hErHptpZJwtZmZRJm7CPffoIsUYJ8HxNZC5v5PK29bXYk0l3qTz9Fr261+S0sTty/QRnOVtszdGuBYVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x4a6A+DI64ZRvLoaDLyPuxYtRZXSxaoyoH4urfUgFXwjkCX2r
	++PUcmM6/YHxLsZC44STcBTSYG4OWWhuLhpCSlGtFN4XjTchJNpDX73i
X-Gm-Gg: AZFdTZfaejqKJexALSGsofMeT0dyQqFvy9OvSr+8TNu3wpSBJgW0jw8BH0NkbJ1DZmr
	4z3aROXiULwtEO008FWtbjSbQxWuq32VLDCCkOpV+4sZAt5yGtxJtKniOR8R7iIveMX9QaVDyJn
	VLlpU1cONxA2aPFEdVtKKbhoOWgOP4/f6/hxh1s1XPAFjqGDgrTxe00FZVTlfXVEx3w+INP6Ttn
	ExSz5ps4fK39nvkqbcFqxBRBkmwYBnWcV5M+MS+wo3I+EEQda9eElrs5j6s7oa+6LyYLPeP6rns
	mjYBkJJKvHwK0cVPiUtLfxmVDj/y6EKsOgIuaC+6TqepZ+WLQNkbnEloiQ0mXWShoNb5zIQ6MNk
	2XKpmFSikFGo6iW1eSSQ4yI/7/Y3y190fWZwtoEi1x2Y8JjJwQ1L9GaEUZsd5yOm/ZqmlFhZ5E/
	wRnR0p+mRfunwi0TAEl/aQEG6qe1dLryFrkKPhHOvOq6ZRRWExCzv+Egq9mw+4TXsoFRhT8owQD
	pTe1akAWfUIFD/gUxMchEzPiDLowH4YuFY2e+kifwIoGprZzS2QoiZuQPmUY4m0t0i6rcqJLYln
	f5pJnEr184iLMImsQGU+UEUYIjS5apd1uA==
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b5204f1269mr157262797b3.56.1796217616215;
        Wed, 02 Dec 2026 05:20:16 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5c4a41536sm32504217b3.43.2026.12.02.05.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:20:15 -0800 (PST)
Message-ID: <1476db26-db6b-4c2a-9c50-22081a6b3e70@gmail.com>
Date: Wed, 2 Dec 2026 08:20:14 -0500
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
 <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 07:58, Hannes Reinecke wrote:
> True; but I'd rather defer the naming change to a different
> patchset. Lumping it together with this one will get too
> confusing.

I meant only the two new attributes from 07/14. The existing
attributes keep their names. A later patchset can only add
kxchap_key next to dhchap_key, because a released sysfs name
cannot be removed. But if you prefer to keep dhchap_key, I can
live with that. It's just a name... ;-)

Martin
