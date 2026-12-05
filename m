Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796500842;
	b=J4PMLv5UJMIHJ3fZoOjJfAvNdk09pVoZiko5DF2nRab70kKFbpaC3fyUPZMRNanG+Dja
	 wHtR7AJOz2d08oO+qAVUmnIT7gVDL70YM6zP1c+YBlnzg8kDP7cedAg3UWLb7Ut9abLU+
	 EsdxbsWmtP3l6smGVEe4Af0wTaUC8HrPa2D280db7a6/0asNeeJEO3hT7n3mhVpvBlywI
	 /t5uHBXCx5gdDILXwpvIBGUx5DhDIawxbxXVG48KkSYrYWa7CeNoWuWIwhQMbTu9V8Q50
	 9CXaPUTfTd6GViwgNRdTOGn8w06zKrQNkfI+U4dIeVpUebUkU8RmrL3Ne/U1IQVxsOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gOe9nRnjO+x0Ee67Gi73U/VB5JVWTjxRwMxCyS/7Bgk=;
	b=EBGkeNzU6LR7drzin78/G6aFK8Nf1xdCLz+Sg0c+WJB89OAdwVmMLrvE+KWtsBpAdB0H
	 YHrTqSDVtgqcLYp4hsZSPay51rEneE3Y7yf1naESYvu1PHNEtN810m8JztfIJu5rN40ln
	 oF6xm9Hb3DqnRW6OezNTBqyo52Zg0xbZLNk5hkdyybT04OLc+2CZXFLnSo9o3s2ABVdCs
	 0bjy/3Gg6YRSbDZLJn483I6s1nUhYsEFOw44mzXMfI38xYOKQZlpO4tCFq9P3GbERbqcW
	 ah0N3Gi0kdCgT/fF50LrtYYg1Q1D1pXajbqVKOp/vmL9yeWgHmiGFcR8OqMtpqCwx7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZxpZrd9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9870606A31F
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 20:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZxpZrd9
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53639b8903bso23754711cf.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 12:00:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796500841; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+a5Z1dbq415YGVmHt0Fxqk7YAiF8W2QG5ABlA/P/wgqbr5xQJjEaAxKhRkCaoK+Ur
         7F9/rhy9UA9Z1dUUv38WJPMeUOvdvE/PtZLK1WgaKU+8CfVIPd0jS9IA7k6QMRdKP+xd
         bcaKp7LfVD5BxPg1FzzrQKgfMsN9e92930FnLBpXgeraBuQl5wk8AEM5lcpVEeycgHSP
         rjba5mvUhHBC6IFo2LGhGbYCpquEs25cojVdFbXJ2eqrpBlUNjN94E9sm0KIDPFgGE1m
         kTIGbi5/nkuCIv8L8xuz5/Rwakmu2FBJQD89bCf8JHoQyEJX1TMm7IiJDKEQi0HEQfeW
         bs+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gOe9nRnjO+x0Ee67Gi73U/VB5JVWTjxRwMxCyS/7Bgk=;
        fh=JUyJv2m3qC+GoLDMG7lrQz6mHdDlVjYx0oZlV4mDiZg=;
        b=cDAksF58egsfLej4uShJczUaHbqxJTYV8HCG5AHATSTxHVS+gBElent2OLlIAv8KH7
         L1+86z5YOMTNul4teqf5pGuFsO6WxnLodKJXWpcD2VX9zDuqYftODNRBWTsjsu0L4Tpa
         rBZphPbF8MnF5jFmZXorOntgL6WbxazqUZoLb0Qbb+C+vdTu5GxwWtVGE29kJ4YgxyEE
         //FC7nfxGTAtloUYd1Pwd8ut0Ucmrfe5dEf7UM89sElE2kfrd1bQV8Ya7hOFOnT2OHYh
         IYcQgWvMABsuOaMqNmTOGaXPcTpqJG9jGMfFtQXblryM2HpPadxT3RIw10hSZsxlMvlR
         CvVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796500841; x=1797105641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gOe9nRnjO+x0Ee67Gi73U/VB5JVWTjxRwMxCyS/7Bgk=;
        b=AZxpZrd9jPYPlrKeTUiqwfPhU7yy67Y0sHZkrUx772vQS0S1FSf3563Ol3MLE7uFex
         Hlko4gRv0ZY9RK6kDgh6AFbfO43U5AXKkQobVJf8SJuV/yco7rpBkEDM5GMg6+UufD6J
         WI4yICjAQaNUAQBWKPAmwavOydXQOrzAWl3j+XlUloQlmbX56t+QPpiaq97xeKE2wtqg
         51wnn7kkZe7u7s39k8kurqGseA4UflRdpxMVVGx2NBpTPB/5/F2T69zCOb/aQG62Pq2A
         xBySU+L0wb4xm2ZkNfSQZCunHlT7DBS9pe8giO6TJq+FauYUK6J8/PJgB39WxYdc+WH7
         rRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796500841; x=1797105641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gOe9nRnjO+x0Ee67Gi73U/VB5JVWTjxRwMxCyS/7Bgk=;
        b=PMl2mJ154Duj31H3FPROZVMXMgTtbe6hQG8ojJ/8Xe8ajlMok0lB9Waeica7UlROHc
         6cScPWw6BvxFNo+S71ihhQjuPmygh5iGu3Np0XxiE5YQtaz0vCMEsFPHLvW9ePzNgZG7
         NAAHY1hkRM9MW6MvNo3cbj5eX0sDK3mHnvqcM2kQAamaInHTMvhe4ggg2LT9aaVcezjv
         4qBomF5Hexn2T1OzZc8TWP1j83bSnMKZf5VhgJ/zGAHn/1MYg0i1gCSQI4G7EWJcbSgf
         dqQ04B1EAX/xUZuenp/EjDfjwghe0u8juv5qwex4ttwdJnej4u9NdGiA0YcOWAffhjiv
         IBVQ==
X-Forwarded-Encrypted: i=1; AL+hErGic0cFyqf4rr+DwFXnccrWFHAYecUkSeQ1aI3CjCEJwvUAxLLqYEfAa+6rEmIfWPRKB7TmadmXNUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z84B05uDZgAn9IiI9jE/X9kLw1y7+L+wPqukUsdxfuj9eODugR3
	wKGaaoSJQlS8A+LLxGeTcf4PVXG+lQRlCQvvtvqXTPxLI/QcLUYvOxyOUmQWJJxvpNzT00uBtft
	HAL+NPuzh3Ue/egW/tjB53K2X74TmgqDlnJo/
X-Gm-Gg: AZFdTZdlOE/a7YbwQXZRsw5ltAteDpvCmKw5EdIAhK86V2QIa4er2ZUMFzQ8KLTz0Tu
	UOSv/cePAywuuEUiqh9qRoDps0p0UbV/QjFGHz8/zBNeHfqLQL7Q+5xoGMxyw+abdUTtIIUY68t
	qOQjmh2okPpVuUdzrg7F6cKmsZ02Wrfg26GToQptD5CRz12IGGeorg7ZcFi//LZ7S2uQNFiDENd
	etKBQUgsAnPnRxWIyDvWqLqY7IRqtOhnjiPTwKuw4NTr6w4GacNvL9jTtUorDmT1M2TPCLLSKgC
	6ldB6GzFBgR7ddnEXMsKVxKbJ84N/T4GKG7GuIDSRYF+3QdbOKcs/ZjhQbt8Fw0Nti8bMZyCP5A
	K8NrnrSdEBBy8+xr6CC87pi3Ym/X0vJ9sQcQ0CXQ66ZMUUciIr93s7JLcRCW2Jiy2ApKFwt+Zxm
	Xa8UorptTHBcBs9pcWpVX69ATpkpmSHxXuGphk1suxFELHubavxYly5DfMzoBwocVShN+NrkNjO
	I9Njzl3mI4lvl4AQqL/2Ewi5rQIMTN+0b2ZVP0=
X-Received: by 2002:a05:622a:5445:b0:536:540f:2ac with SMTP id
 d75a77b69052e-55e28342da3mr145927951cf.32.1796500840618; Sat, 05 Dec 2026
 12:00:40 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202122629.113471-1-alyssongleyson.dev@gmail.com>
In-Reply-To: <20261202122629.113471-1-alyssongleyson.dev@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 17:00:28 -0300
X-Gm-Features: Aa3M54p_4edS1gYYASOu53OVSqNPXeNM04bYqIhVmIlLMba8sjiW72y2M-Fjuso
Message-ID: <CAMAsx6e5aP0Rt3MQuit-qbGJ=hS1kt6Bz+r6gjk_k+EjhJceCw@mail.gmail.com>
Subject: Re: [PATCH] docs: pt_BR: process: debugging: Translate the kgdb.rst
To: alyssongleyson.dev@gmail.com
Cc: corbet@lwn.net, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 09:26:29AM -0300, =C3=81lysson Gleyson da Silva wro=
te:
> Translate Documentation/translations/pt_BR/process/debugging/kgdb.rst
> into Brazilian Portuguese and add it to the debugging index.

The original is Documentation/process/debugging/kgdb.rst. Please also
add:

Update the translation through commit dd07489fead4
("docs: kgdb: Fix path of driver options")

> @@ -11,12 +11,12 @@ Guias gerais
> :maxdepth: 1
>
> userspace_debugging_guide
> + kgdb
>
> Todolist:
>
> * driver_development_debugging_guide
> * gdb-kernel-debugging
> -* kgdb

This does not apply to docs-next: driver_development_debugging_guide is
already in the toctree there. Please rebase onto docs-next, put kgdb
after driver_development_debugging_guide and send it with --base.

> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Usando kgdb, kdb e o depurador interno do kernel
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Missing ".. SPDX-License-Identifier: GPL-2.0" at the top (checkpatch
warns about it).

"internals" refers to the debugger: "Usando kgdb, kdb e os componentes
internos do depurador do kernel", as in your later section title.

> +- kms =3D Kernel Mode Setting (Configura=C3=A7=C3=A3o do modo de kernel)

KMS sets the video mode. Use "(configura=C3=A7=C3=A3o do modo de v=C3=ADdeo=
 pelo
kernel)" or keep only the English term.

> +Uso::
> +
> + kgdboc=3D[kms][[,]kbd][[,]serial_device][,baud]

Literal blocks must stay as in the original. Here and in about 20 other
blocks the leading tab became tab + 6 spaces or 8 spaces, which adds
indentation in the HTML. Please copy them unchanged.

> + `SysRq-G`, a menos que voc=C3=AA tenha um proxy que divida a sa=C3=ADda=
 do
> + console entre um programa de terminal e o depurador. Um proxy de

"e o depurador" is not in the original ("splits console output to a
terminal program").

> + Mantenha pressionada: `Alt`
> +
> + Pressione e solte a tecla identificada como: `Fn`

The original says "Press and hold down: `Fn`". Fn must stay pressed
until "Solte: `Fn`".

> +.. kernel-doc:: include/linux/kgdb.h
> + :internal:

This registers the C declarations a second time. A clean build
("make cleandocs && make htmldocs") gives dozens of "Duplicate C
declaration" warnings. Replace it with a pointer to the English
document, as done in driver_development_debugging_guide.rst.

Please check v2 with a clean full htmldocs build.

Thanks,
Daniel
