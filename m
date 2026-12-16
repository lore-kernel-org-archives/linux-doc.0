Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384781;
	b=hFavF9UmYEaQIKAFRb9SRGwJn2Q2eYsnCdJR1XmPaKBzwmsiH5goyuTLnqhWpskaNNwz
	 i/bpGW9sCps9N2Qb2Cs2mOaMOAd9qA5ly0xFr7MrERmPwS8Uc0tL+1TdOcPJtGEKo4qTa
	 M6P7BKFxDI43xHDuc9GpTvDDlpyz1t3sOuM6qJMA1nhB6bVU1sE26WgPgEt5JIiyEGZzH
	 fFF4b/qnMpfAqXqy02Da5jxwLvWjflZ80E/JYgPqi80EHrOjb6g1eu4VRss+8JQvs8HV9
	 TjVzHcO/4TYF/tzjH5N3Gk7iS4hhcMohJlOnePfCXOFwr4+b3DV87sKG6y3O/Ti29UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
	b=fdCpujZ+ewdexX8c1rG29BE5yJUlFkP5BEy6p04gnEwU59uqDWbcw7a5LN4P23ElM0NJ
	 Uvp77NncvUSBhPAn9UzqF9Iq6lXrtyQ9iKXf8MtE+aNpnEu9Ggr+jFo+8lcROnE54VLp4
	 vTYMkWEQtE+u3sGTn1uml7tfuT1J9SRwW2s8ReyN5pF3dmhFagAwBO3xxfyeT4e1VXVJR
	 uEoxUilD7V44gxXxkPtl2s/KfO4RXrtrwtGIBIqGk9me4OEaSauMkeQED/gLI7Tfi/Att
	 1JqgWShHhokPEsRLlBL2PsYIbp3wdsQMrDVxQDr14g9OiLVwSyCnVY5aPQPlhOVwDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dTArA/lP";
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF32606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dTArA/lP
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f23c7782so27648626d6.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 17:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797384780; x=1797989580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
        b=dTArA/lPqU83Bje+Fv+HciQ4kUBWSZQBN51JR15INJtwoaGRMOzMFdd5k2KlwA0fWA
         CLR2MzuQiX8NRlhEMCoHIBP++5qx2TRPNUmQRMcsHp4Tc5oXiw3BZzNNt5fTfbLwSRmd
         DWvXzNCTSBqqUca8n96BD+OuSlx8nPA4QWDMEFtD2aUr55+q3tMsnjoPgx+xyqb1wV2p
         27WmIwqdQ44ry8mJ52Vc7PjItmrIxNAEBAB0Ye0ZE6hgw4i9e5HYsLcT05B1geCna9pk
         V+LNF28zyQDtnuiCTZPAw/yXWBqwRaLZaGmXO+HNvWmRHH+oWYpminXhOqsz36M9Nzvz
         wKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384780; x=1797989580;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmgKJglN/b5SMUqJwTAwKRR49GSzaEJAJfQBXKxTYa4=;
        b=21EjNMUa0j15Nh+HDcgxCpnes3hqjgDBzzt5He/JoRsY5mH50YwrJbwMSkNQQsZ3Zc
         2nY4/wh7d5IVC4Z0AuYZb43StnoKthriFmKlHcU3603V8KLjzMCPfjEDI2VTNFu6CSMj
         GRCZ4+EAJZt/mIrb5U4KIv/ALqUzBB2OS4saj0mCknTPnmdJVdjgNZJOIjvRKLWhXr1j
         xWTqW4NgpzgxetO5mKWfggAdZBi+XDjr+1xBM9ZPwcqIfuIteNp5TlCJphixndKFz13Y
         z5uiETZJ345e+xxW+H7ozwrch9Yp6G/EyMOD8aSxR5xdV7NPFovgJt3WYKyxpQnLHDWV
         RI/A==
X-Forwarded-Encrypted: i=1; AL+hErEHg1bXUkCvZnoaoyHereHd+Rl7CU1fq99EC9MMsHgC8o697pqVBoUeJH9VLYgHSRHwMrlhuNsd9Xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1cf7r/Ylecq4+N48YzDEFpF8T7q2605L0ybkGc+04hVc7P4pC
	7tZvDboCcrQS/F41s5V1i7V5tDNinD6mPtzxXrC4yDSrVLCaXpxt2PK0Pdj51HHfaPcwM9Gbimg
	uoXK75/7sHw==
X-Received: from qvbgw1.prod.google.com ([2002:a05:6214:f01:b0:921:3237:5413])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:402:b0:923:b12d:5b93
 with SMTP id 6a1803df08f44-924368af928mr19102866d6.53.1797384779544; Tue, 15
 Dec 2026 17:32:59 -0800 (PST)
Date: Tue, 15 Dec 2026 20:32:58 -0500
In-Reply-To: <20261215095452.3030986-5-poros@redhat.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com>
Message-ID: <willemb.29c24fa1ebc7f@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Petr Oros <poros@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jani Nikula <jani.nikula@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Ivan Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Petr Oros wrote:
> On Mon, 14 Dec 2026 19:55:52 -0500, Willem de Bruijn wrote:
> > Please address or rebut Sashiko's unanswered findings, in
> > particular the High-severity built-in device collision in
> > dpll_device_get() (patch 1/14), the THIS_MODULE dpll_priv type confusio=
n
> > (patch 7/14), and the configfs cleanup races in patches 2/14 and 13/14.
>=20
> They are answered now, each in reply to its review mail.
>=20
> The findings on patches 1 and 7 are one, two built-in drivers with the
> same clock id share a dpll_device. I ran it and it does happen. It
> comes from the key of the DPLL core though, and a clock id set by
> userspace is in the tree already, zl3073x has a devlink parameter for
> it. It needs root writing the clock id of another device on purpose. I
> would leave the series as it is.

The only concern with this is that until now this requires two hardware
devices, while this series opens it up to pure software. And with that
no doubt to syzkaller reports.

LLM analysis:
  Because dpllsim lets userspace pick any clock_id in configfs with zero
  hardware=E2=80=94and Petr's follow-up adds a second built-in-capable driv=
er
  (netdevsim DPLL) that also takes userspace clock_ids=E2=80=94any built-in=
 kernel
  (monolithic builds, allyesconfig, syzbot) can hit this collision
  trivially. Fixing dpll_core to match owners by KBUILD_MODNAME (which is
  always distinct even when =3Dy, e.g. "dpllsim" vs "zl3073x" vs "ice")
  eliminates the bug across all DPLL drivers; adding depends on m to
  DPLLSIM avoids it for dpllsim alone in one line.
=20
  A 1-line change matching other in-tree test/stub drivers (I2C_STUB,
  SPI_LOOPBACK_TEST, TEST_ASYNC_DRIVER_PROBE)

I'm not opposed to a small follow-up to avoid a full respin just for this.
WDYT?

> The two in the selftests are windows I keep. On patch 2 the order the
> review suggests has a window of its own, in which a signal leaves a
> device of the run behind, I tried both orders. On patch 13 the removal
> by name is there for a killed worker, which cannot report what it
> created.
>=20
> > Has this series received feedback from DPLL maintainers yet?
>=20
> Yes. Jiri Pirko asked on v1 why configfs and not debugfs, and gave an
> Acked-by for the set on v2 [1]. Ivan Vecera reviewed v2, v3 and v5, and
> over those versions every patch got his Reviewed-by. I dropped the tags
> again from each patch that the AI review rounds changed afterwards, so
> v7 carries only his Reviewed-by on patches 5, 7 and 9. Vadim and
> Arkadiusz have not commented so far.

DPLL maintainers: since we're not at v7, a re-review would be
valuable.
