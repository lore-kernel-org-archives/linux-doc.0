Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295978;
	b=YvSr5M01rq0+uGN3DpC50JO7qI/DZeBer0X5oBftkaVsp//zUfTtSvYtMiraEyEsG1uD
	 7EF9Ie0LJ79lY4xTS9saBdI0DlRup4O2r5uICoRN86ZG9aAGxLUJgr+fYxdzJ8mn3xdoj
	 30koFvybJfeD9m1tqqb/Y+4yM1buV8eIptahNCQRN3nk7D2OFHRsvqRlWJ2HpUHxGoHKG
	 CDfZUxYbJPzbvG6RdpTfG+092KtR4ou4kdqIOkf5wdZO5RAxrAqOwQlqVmS9vXIlDSDCv
	 YFea3KEvcXIk6CgygabbulJBk5Mi3CEUZkOKqxy3VeHDoPMNdYV0POBrpxD/KA7cwiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
	b=GT3jfBWuntqMvA240U5xbbrTxDJ7LKkPBpExYNluMidaD/E9jNgCbyAt9quE3y4f8gl8
	 7EXXMqD1Wfu3cWye8R8tczzgoRCbO2dfjGnJzonB8ir51QwhroomtEWC+xI/uCfHNCQEw
	 jEL7s0Ox8JMpDp/4Oy2I/N62mMt6zfS1XobRLb77xxHQ4O6TXykX9pBft46bfoeR97dkA
	 bxR7dsq+NL1dmjA/0Uyv9kVDFOGXhVuDBkWGbIscKv9bdR47E2n1GW6d2Ho/Wdz7oYlT3
	 FluAzyS7VNB7aIWSBS6gcCI54dqjbfpqusfx+Eu2ywmnx/EesgxO6ypx0vdACtJxEhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CQIg+/Cp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76926606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 11:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76926606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQIg+/Cp
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1448686e87.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 03:06:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295976; cv=none;
        d=google.com; s=arc-20260327;
        b=BJsHLvUanvFIaUvo1lYbFoX/RrXdNGVkB7jYqu5Tn6qmS59Uby0xptjerDSVfjzt6S
         aD6AGpMYEfIQibnHuq0+d3qLBQYZJBNlv81OmHLDRpM+gGfAY5Kvn9g6IcEuX1I9WCjA
         pNaKm90FnwvJfVUUS2ILTdFzDgicwJpp5d9lIQOn6B1KGpTZOwzmAnVHEOFM8Ralrts8
         nm7nkdS33DpGgu3+KlmBARDfBy8ZPOdI8Qmn+R3Uwyz39MKGQeXWoYf28nqhfRLMonWS
         PfxS26keavIxXmKikP8mQTHb/hRQGjoOS06CRp5RFOPrtR7kTN7Qivyz8isyYwozXeZi
         M3WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        fh=2SUNCqYDJh/e4U46KFwDSapm7lx+PAYT+EXYxWJyn4g=;
        b=AFYe7CqaIne4i1vfmjaSHTMnxxyRCKVlL9YPwBerlWyj/DQZQpHGOn4XhT4pFK7NVW
         /DDBfZo5BBrhwxKOWIPqZR8/EcAg8UtaqrZGx0m45VURjnJRsv7RtXMkjfr6reKHgUhe
         7EfTyYhYknU/NlylE/9JT/1Yd8KRtFbiV0Sy7pctjD5ffP7KFb+eyKvhlNw6RQDwCACx
         3sFUJaPCp26kjPw5QoAvh4TpW0ga2YO4AST/CvHfCQIOJc1sePSXgu64pSM9sMDT3kVI
         wiQxbuk233iN8zuiFjSQIzZGkaTLvXTitruXx8bs8TrH5tPsFwgiU6I/VReVqL/BY2Ef
         fD2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295976; x=1796900776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        b=CQIg+/Cp4yhlUxA2Im/A7MnYhVHhavFkYqbcGtR6qiWFCpaV7fYvgeB9lvfFZE5tCg
         RZ41GE45m5+8A1tQTn+Y6l8QLKRR9Y6fDXmHfBbnieY7qqLrbux5KKscW4dBVvLyFVg/
         brzZ3YQygku0XxGjOLSt+TaW5L+B4qGK7deyXi7NUSVaYgcuLXfer43fGyXowq1EhhAE
         YQdDaj7pF1hX9DQYWX+LKOmYz/+B+gWQMXODiNnyfEIEdutGnYQ0/56Ku7yV4OPppiZe
         hrP+KA/sJWcHeCx5IHvZQHSseCOiXG5tljY4mb9pWBSoj8zsVf8cIpo5GElVYmbsOmaD
         /9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295976; x=1796900776;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        b=NKDon7AISvkoCRKnqAJDjjj9gzaoxVoNsuI59LhQrmr//6AbBRNbJ3GzFBJ4llk5z5
         cZcALVmuB41kzPzPJLK+ZByBjiZjzLOzRd2YghUuBCF35MfzCRStHlhJJ8QIOh/8Cofn
         hPJdbuEmcsMMccPMmHHr5d6T6dw38QdvE6hvm1/whBWuyrb1Mi1AqQ7k9rPb1j57j7Fw
         7atTpBPoDB2hq1jQNtjQssZmvlWxW05ImqLsQBAyC2/WQ9p8fgFqmLZgKbjgYfYQkxBN
         ZEKsrHhDv/cLte6+x5zQCwCI4M0psTghhoOcGCbPFGZlnosfLxdO4VUtPlSvGdqdCtGe
         Owpw==
X-Forwarded-Encrypted: i=1; AL+hErEEbEBbJV4kKuv9r4Fa2u50XEENqAaiWf0VNMegzdOXGAvvcHjVUl3CDomQA0N2vRphDt3pHwMnaHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TRx9Nwmw87hjU7tYtw87ds0xsgi2nvtzP7j3XOYuJa8Fygot3
	Yz0rFq6wMQuNtAEy3SOQtKpAHwx18WpmASNKCAP8sexUL43e2r+FSvMtvBDmfRsaGokxs/lDqiN
	EZxVkJ8kX7gExVJ76s20zhuyR9TT8oIk=
X-Gm-Gg: AZFdTZciNWxyhnnxxmvNMUTg/29+uaEc0JXAJiACe8ppOXYrUcyHqoOtPl0JgCDmZb9
	dL9nNc0xt1pX4iT9uFWwdU2el1iOoystWCGxQEYOz9QlbRODA3fP3ing1bf591+9hqY1i6PYhxk
	rmvwOZ7AVvGEveJAq/0MsZDiOQR2Qceu4TChMj9D5EhK5Y00ebxKDj1zBUcDn02gu3+XDjcWyuA
	YB30aLpfGtqv338IEGoir4pUORBSD9juf0QnI1BISD7HvLYgKTITqZb1rg+oioMu57WqLkN9+FY
	Nl91VpIXL65CVWoK+FCgJVHiONbHjEa2EtSy20xPkZKowMwITcWEdC4Ywr+VUAhrZ/HGuHt6JkD
	Bj5sZVHTNsvasx/HUN+X07wMqgWlyHQx168FwROiCD7R95A+DJe859ujJnHIMYXbc113MSh1Tj3
	puvOgXVV6M/L414ON1Rv+vQxNxK/L7ikjSZ0ukvI32F3Vp7R1pUhOB4BHV/Uk9WqYzE+VK+ExuW
	JgdcCwZC8IJr9eLwRxGQ07//67jmjKUBVs5w7YGEzuqmq9epsJYCjGm/U+M7tVT9rDuMi/5
X-Received: by 2002:a05:6512:250c:b0:5bf:ce24:38c8 with SMTP id
 2adb3069b0e04-5c37b3453b7mr572173e87.4.1796295975947; Thu, 03 Dec 2026
 03:06:15 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130234307.750295-1-tomo@flapping.org>
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:06:04 +0100
X-Gm-Features: Aa3M54rbwOa4x3Ml9C06G9glun8_G-UYLvmsNde4sS7gReoP97RvQMXrtWB7-Ds
Message-ID: <CANiq72=pK2SLv3_TrZ99mskWMP3G=eKcoFs-dBq2TZDTpDd8Qw@mail.gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, lossin@kernel.org, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:43=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-hos=
t-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
