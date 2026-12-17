Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529400;
	b=VmLwPVi8wigNHaf03wptQ0sZirbK1FmaI4f0F8wOfqgCBe4bJBHiSXyz9Ss29ii7t+tY
	 AqiEJ9O+AcbAOs9JVIlpnWFbLhJCuxOYmsncX1TgVP4KvAgH3n8w8WeM3E13lboWV+9XH
	 qES/uXwutb65H62U8a3yjmzxAVCfSKruxvMaWcyR1mXmUBoV2W8xqyCu7L5uF5hMzqPtW
	 wX+iiyOfBuBIq7ruK/ZK7wqrL1hFELDrcMaLyaTq/ZvVJ+xXjzlay27KsGuL9k68LNQzq
	 eU6dFQ1HQKTtZA+j8ai49ttMprIOXF0A464z0Lq8QUPOdRPAadbp49QCsNyri3DCyDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
	b=E5TB+341kJEGOt2Zri22g8ahYHibJ753EWFXM9csKhl2Aby+Hrkb+LnnKzdksY/dMzdy
	 WrdsS34EINnutpsmWaQSvde2tmHKlHmynCtT2XBTQ8SJRJl9aH26yGynjrIAhDKF34P/x
	 SAky/jaP6/tjujY2WV5jmsZk/ks0Mfh6HZyAQMPBYIT5aMsKEMM8bJD6OnKni6jUMgs6q
	 T1qGnZSYHjU0rw2mNHTn4RHpWQWkstdDUri/irlgs4wsB10ZKAZvvchFPyGED7G5rEqRa
	 0hhmfi4bHcdHB7fFp3J+aENFkfidQ9e5ZSwpZbT1rG/Zxhsu+TQs26O4mDMdTFzwtyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AoNWq/Ff";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE58606A333
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE58606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoNWq/Ff
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc36889656so7070125e9.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 09:43:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529398; cv=none;
        d=google.com; s=arc-20260327;
        b=Omerrwvb3rrjofQBW7Z8mu+jft9Si+6WH1SGaXjQh29HPRe6gwcxC8MOMGTlZuS8Z1
         miaOfMxrEo4fNmnfps+05KQlfGvpC604Lj6QtMAssuYGaY6fUou1fr/nUvToWY3bsuHN
         2/i690lAjWZkGqCfUEmaIiOkThFGrvxgBbWQUxT7c5AaQc+Ihh4goXTbg8mXXJpHls72
         bajbruKcx8plSSwOvrOw0OZK169pZG/6NTLIJeTsCvqe+jsVrQuhRkF9KjlQPiFfM5cQ
         7r6st8beq1G8+4iK5+E+ObrK/oEJltXFwcELinr583YfV7Z3adoiyNhQImvw5Qp/jOnV
         ndtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        fh=4XJen/wl7pbbRIqQMGERejmdY3IcDOqdGWYVYxMsvH8=;
        b=gUyISVBWrjIehGHVhVB/0C+ilKT4sdVSORnh//JsXgFKwO1RV65kYa1quSjGPWTJrg
         3eJ06L+cZTYSW5j00eFKnxcjufjs426goqbOTyejZNJyVYWufkwwdN7vOd8OJt7aXGg5
         vTKdEYkiCqJ+DFE3/Q4z/+F7Akqk2/iZvBUBu3bebVrhx5UusvS3NJ0TXtPzmxkAWMUj
         MsIbZK5SG+ffW9vcIH9gxgz2mblD0QMZ7D1nihvMooDvpn3Y2GDQvP8cdDHwN7H3ljU3
         49hownT1SKQg7z6KAxFndUhg3+R13IuPRIlzh+hccAUBgbpWfYUWoCDnTHDU86HDo3ZM
         ilZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529398; x=1798134198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=AoNWq/FfvsyH8Z1E8dvEShddohiDY9PFoFGBHsFFLo4GH3lKcfi3o3UAzvsAhT22+0
         BBMqtNZE88nLI9MxSerqlW0t8dRPiiGRCANRDVx/J7rDsJs+4dDg91hzNY0VE8v9bJPg
         c/HVl4mQh//0TImN0u7URYU9magE0//Tw9pk9MJ+qcB5mzQStTMtaZn0elahBEMB1dWn
         Mq8wSzBQESA/0KsxiNh4GAnVi01W78AEayhsbAJ6q9reRoqlHOPAiZKvdvsCU8UokImx
         GLAvVmdQOw03JQWDCLzliKrqrVMHUz7dlp2K29+tFtvdIZgFCRuISThpG4+JG++nliNB
         v2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529398; x=1798134198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=02IZjSXXoTfuv4VEGvqhC6Kx3szn1VI0MhMxHHGuANjGeJhkIPk63nBl/9PoEr/RJ9
         CU9xm5jn18gD0mI3VwjtZkbO78aS3g287KTuqDmLLL3x3gQ5XhVEBlNgH7nJ5ytFMM7w
         gq+zRdgKlcXs4I1lXKXpxGgP2C5u1MIX9zVrm9d3gT2uaXoa0ElgyiM7VGvHo1BkIr7O
         YaO3vRC0j+57t7yk4Rit+RGUf7+ThXt0UcuqEXB8r75kh5fifbzsb5i4iyCGA7SbRukc
         5rQvc+UpAQoelVfdN4LCsc5TaZBtgGvfp1DodzyXaJ4gwoHQ0cE0KUBiYArfiqn9P4mG
         gInQ==
X-Forwarded-Encrypted: i=1; AL+hErFG/KQBKQB9YHH/gjTvfhIzMzGMPbHWim7gadbFra3ne4iDOMMSfT+7yZQJdV7vFP2vaql1IG+TAoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeDUIZRey7QFnZBPabMuMx/Nf1NjitCQRE967AG6p89r+rDwNR
	YgeXsnB73R2xz7q4c/dyQxZB1tyg0ZDa01RQe9oit2iAs/QSXAaPnA+S2CO6pyByiNq8H1itjMP
	QJLo95P1Z9xyeCp2ej2cSlTuHfJTjy+vADEYSxbkY
X-Gm-Gg: AZFdTZcrjJhCdiRr5w+G9ZyixQNfvAjcTwGdmQbrFhaR1qCrRL3WKBqISW/40YhBnCH
	dvvCoVUqLT44v+bw5/lTKDoGMIYJbx5B1RDBMc5AuiXPy3iml9T94pYOnxVjWeSyE5v3UivI6Ot
	OR1cRVjIwY5Hz0cEca2XMT5T/S388hqZbiZ132C587t7kRiJMhnz2iNCfthZHZhbdveq59YWwsq
	eY4cYeBvgezR8IxlGCFJwhxys2QyBIazOseS5q3g1WiMu4jiEGI9iC3vhciXqt40GEFnrHYH8GA
	n+Ut9wkLnVgdN5Wrs7IuldhvVAzh9fKMwdj/3KkZ2p2sY7KQ8B+zecAkjLObokfd/bOiU/h/Jyg
	NRsLTI7kP3ZiY9+LhzlAq0btj5pe6lJlBxnI+dZO3+eTqgUaiDZ4BTbWbGFNnzFy6jh8SRSm7/6
	FRqoCdTXonO4KQnV6ju/OetHN2h2elc4DVYvMTJeZrsbaZkkWnYULHeOWQeTcu6Izp1nGD0JVCN
	DRAbrWMSmqjzQ7hSjIeMKxyLm6aE9WAamWv2k+URHKOZhGW2dYeKRsS0Q==
X-Received: by 2002:a05:600c:6285:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd9e0bf789mr43380685e9.16.1797529397769; Thu, 17 Dec 2026
 09:43:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217071707.2135364-1-kees@kernel.org>
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 09:43:06 -0800
X-Gm-Features: Aa3M54rDIQkIFbvDOzkYXXVwD926e9QPyWiqAX_PUS-1hHO4XwSZAy-a8z0YXeE
Message-ID: <CAKwvOd=_KJDXpyMhO2HAXh0zjSbXcZYVOvr38m9p1BMzsCPmAA@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove myself
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel Pereira <danielmaraboo@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Chen-Yu Yeh <chenyou910331@gmail.com>, 
	Weijie Yuan <wy@wyuan.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-hardening@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:24=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
>
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index c588a71402930..284b21005be38 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -306,7 +306,7 @@ an involved disclosed party. The current ambassadors =
list:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index 4fdae43d99215..7b8fbf948131f 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -310,7 +310,7 @@ A lista atual de embaixadores:
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> -  Google        Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM          Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 15084a29e51e9..fc9e590a74243 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -285,7 +285,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c87d2ecda7d82..8fa47572e7b70 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -190,7 +190,7 @@ CVE=E5=88=86=E9=85=8D
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
>    Amazon
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>  =E5=A6=82=E6=9E=9C=E8=A6=81=E5=B0=86=E6=82=A8=E7=9A=84=E7=BB=84=E7=BB=87=
=E6=B7=BB=E5=8A=A0=E5=88=B0=E4=B8=93=E4=BD=BF=E5=90=8D=E5=8D=95=E4=B8=AD=EF=
=BC=8C=E8=AF=B7=E4=B8=8E=E7=A1=AC=E4=BB=B6=E5=AE=89=E5=85=A8=E5=B0=8F=E7=BB=
=84=E8=81=94=E7=B3=BB=E3=80=82=E8=A2=AB=E6=8F=90=E5=90=8D=E7=9A=84=E4=B8=93=
=E4=BD=BF=E5=BF=85=E9=A1=BB=E5=AE=8C=E5=85=A8
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index e8248217e5b04..306e3f354f231 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -223,7 +223,7 @@ CVE=E5=88=86=E9=85=8D
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864



--=20
Thanks,
~Nick Desaulniers
