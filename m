Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256285;
	b=AWrzC+bMVuqwCYIZkz+U5LTsjbN2EHRC8fFP2sFcEVPcnDUUNJCVXt3Je8HL3xq6bsw5
	 GjLEVLx1a6U3bonxVMJgzrHFp7oWgPWUsZPvLZig4n1Of3dr4iy4/OKtRUF/W6JLOn5N6
	 vrm9+0NvLq+vtHHkVNF9yaxSXchEySx8DwFH/d8T19596WRUyXt0ii5mE0UdpZTedyUFG
	 aElm/zeIcLC+gK3Jzr8C5VSceWQNr20va1N5NdNderSZ4OTcGDkq43VamYhWG8lt4qVRO
	 B5eHvm9/dykyUyzrv7b7e6Ff64UMmAbgFpCohInWxHjRr5LADnoTYts8EjpY+V1hlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256285;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
	b=XvwUgK1guWSx+8NMrv7nEQqpT+48NrEW5Z/NYWXROCvDctLCi3XyQgU6GSiKZF+2pjYh
	 hgEOWhXkExRXgttqPcy+P6YwnLVpFRXf1F9bk2XYP+dmS0/rOfLfrNrwdBoh7t84HkEFB
	 c/0awWOXOAles7MhR/9DNxm7fWAPSClG/lirNqdSZh4Ngk5xeOpdWYJ9xVxj/pofNyaik
	 XPoqRNmPtK2PixoKxRx+GRCJymyGdn50n7TPvxoQnOvzBRTrgf2Z2rQUfyXiTwHiVVL4a
	 dbEQ/3bZ4+WTqlhaCJQz0aTBg0S3XPxNgvD9MIakt0n4+5vGsvyRGL1zOFtOGfkDLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ic4vj0s1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pOnUdGgF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E83606A688
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E83606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ic4vj0s1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pOnUdGgF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
	b=ic4vj0s1oFMGPYEvTIbwIr1fS3WGuabnOFdcOWozUjkL6Knw73CyOg+/QptbiMI2LgQeWY
	XPlgvuWwzELdOSkUDE9J+Usggas5sJ5qCckUXw2juYt5fpzAtrXXbKHxSwHWKT+2kOUjN2
	UKG5Bo+1BOj3N3fzaZ3so7YQ6Vuh5U8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-493-cgi8d3tPOoys99sycvV7lA-1; Mon, 14 Dec 2026 13:51:21 +0000
X-MC-Unique: cgi8d3tPOoys99sycvV7lA-1
X-Mimecast-MFC-AGG-ID: cgi8d3tPOoys99sycvV7lA_1797256280
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fcb657f32so1819991f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 05:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256280; x=1797861080; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
        b=pOnUdGgFQxdsaaE9+A7hBdefS22ERx2rYj5NRwMP4Uwf9FfQlWOtkyjbPdNYmaPv+7
         DNIeKQM7hHns9zm2XskFDIt9ob6ti6/JKzfu5X3cVK2pJGygc3ODXxrrkFDWtv2uiKIF
         W0lqHUtrss1sgNn1nlp8j7WCuM3Mm6qdOi5BV/habNQCC/KkyhRNWaMJ8eeOiFmXqjdw
         KwGxeqa1/tz6rCC5GM8srzKm43eNLLKqHg4jLkMbWC0lhrsjoIdhlyScuvlYAg5XHyG+
         n7Wh+hobiKpVtSDsblzdevYkHxBoqzRTI3XdqwGgREXB5KxuiLjP6ScCn8PIDmDQEFQ3
         A/zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256280; x=1797861080;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zZ7r2gfjsn4yKW2rva5GoOrcZxxeaZ0Q8zqzQOk/hJY=;
        b=xGbAjfK1ICFP4l05YTP7ZjWtxsYkZG+YcNUno55g23S2okONzdFHJPFV9pj2KiGmwk
         CUjZejXQMehfctfZxXqH5ehBJCUS0wxxXy+a+jmNuLDsaGvE3ckRXJkKtNlH2uFpND3c
         K7OpFJOAyk9310jT7tUfy67bCuz91HXozbSiYxOkCo2YESMFwDMv/a34nN4wfyfIWBbg
         JBawsPNnxOPP9e1uaFMXMTVKLqv2clw05RCStRkFcswB7yJB4WLz3Ial12ggIFd9jv5s
         PIJorjBmlKCHCKF5vbWNO1FlgGV4H7rfoBcxPLFJZedvJRKu5rE8Pw/8gnh8nBo08Ikh
         GM5Q==
X-Forwarded-Encrypted: i=1; AL+hErFhWzcbZIMW6HWcrUuH8wGS9lfBVxxMFn+nBrejzMHfMzClY49ieG+JpFyKvEMTzB1yL0cLSd4ks6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn34pBQF7bfIg7zkHGAKQWDeN03Z6EUYZWQZOQguiYKJz0NBM9
	ZTH4lAmpG9jHJLSXy/uRqjZoLXzqAHIA/Ep3MLlKKN/OdQdcZwuDziGAuUxhgA+IJqltiN3WKXJ
	X0Bo9C5Sy+81pBxWAUYW4LKG8LUnWvPLJ2/mW2gmp3xvtMEplC0c7GbQgKezUJg==
X-Gm-Gg: AZFdTZdT4osUeaAx9fMZsNeozCVJs/6PPWIQrURXgn6Zq84SApL8m/O5Ozs8ZiTEIM4
	0tkjL49o8PXfUpfarrDa7RNmU0EMrgH/J1J582u18I4aTQ37j6eo5YKCy7IbG8eZS++Zgofy8O1
	uX/Pvmyq1YJtzGEgXJqur1GQ679eM/qSVjcG3pJyqyR5RiuvM6hrXqeuVxRrpxyq/6062JWuAhw
	JmG5bdKKo3z6BJM+YV6d/wT4Kx0km291UpAMf5CgWIibgwNQmlc0MUdmjl4488QxISYnkTTYgoS
	gVdyDyzKgJw9WvnA0UQAM5dJostY3gLPBiuWuTxAr3IQUp9dn1jcEpr74pzav4zE4xF/hWm6+XM
	t4IMcfG8JVnb6/TxP1UBguC8vqwsO/hpIffCm7gzVnapysdafLAFebxRqu7443STlViMiZHhlN8
	uC
X-Received: by 2002:a05:6000:481d:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e55ad9a0f1mr9754429f8f.23.1797256280020;
        Mon, 14 Dec 2026 05:51:20 -0800 (PST)
X-Received: by 2002:a05:6000:481d:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e55ad9a0f1mr9754376f8f.23.1797256279582;
        Mon, 14 Dec 2026 05:51:19 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm11097478f8f.24.2026.12.14.05.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:51:19 -0800 (PST)
Message-ID: <0c091c456846018f96a91e9ce2e5ae284c51639f.camel@redhat.com>
Subject: Re: [PATCH v2 1/6] rv: Mark all reactors used by nested monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 14:51:17 +0100
In-Reply-To: <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: 
	<CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
> From: Wei Li <liwei391@huawei.com>
>=20
> Each nested monitor carries its own reactor pointer. Changing a single
> nested monitor's reactor leaves the container view unchanged. The user
> cannot see which reactors the nested monitors activate.
>=20
> Mark every reactor in use by the container's nested monitors.
>=20
> Signed-off-by: Wei Li <liwei391@huawei.com>
> ---

Uhm, this approach may also be a bit confusing, one might think all of them=
 are
enabled concurrently. Which cannot work though.

Anyway I cannot think of a better way, so let's go ahead with your proposal=
.
I'd be more explicit in the documentation (I'll come to that in 4/6).

> =C2=A0kernel/trace/rv/rv_reactors.c | 23 ++++++++++++++++++++++-
> =C2=A01 file changed, 22 insertions(+), 1 deletion(-)
>=20
> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.=
c
> index 8e57a95d446b..fdfe5cb0434f 100644
> --- a/kernel/trace/rv/rv_reactors.c
> +++ b/kernel/trace/rv/rv_reactors.c
> @@ -134,6 +134,27 @@ static const struct file_operations
> available_reactors_ops =3D {
> =C2=A0=09.release =3D seq_release
> =C2=A0};
> =C2=A0
> +static bool monitor_reactor_in_use(struct rv_monitor *mon,
> +=09=09=09=09=C2=A0=C2=A0 struct rv_reactor *reactor)
> +{
> +=09struct rv_monitor *p =3D mon;
> +=09bool has_children =3D false;
> +
> +=09if (rv_is_container_monitor(mon))

This works in C because the next thing is a single statement, but is genera=
lly
discouraged in the kernel coding style as not much readable [1].

Use braces when the statement is multiple lines, even if a single statement=
:
  =20
   if (rv_is_container_monitor(mon)) {
   =09list_for_each_entry_continue(...) {
   =09=09...
   =09}
   }

> +=09=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09=09if (p->parent !=3D mon)
> +=09=09=09=09break;
> +=09=09=09has_children =3D true;
> +=09=09=09if (p->reactor =3D=3D reactor)
> +=09=09=09=09return true;
> +=09=09}
> +
> +=09if (!has_children)
> +=09=09return mon->reactor =3D=3D reactor;
> +
> +=09return false;
> +}
> +
> =C2=A0/*
> =C2=A0 * Monitor's reactor file.
> =C2=A0 */
> @@ -142,7 +163,7 @@ static int monitor_reactor_show(struct seq_file *m, v=
oid
> *p)
> =C2=A0=09struct rv_monitor *mon =3D m->private;
> =C2=A0=09struct rv_reactor *reactor =3D container_of(p, struct rv_reactor=
,
> list);
> =C2=A0
> -=09if (mon->reactor =3D=3D reactor)
> +=09if (monitor_reactor_in_use(mon, reactor))
> =C2=A0=09=09seq_printf(m, "[%s]\n", reactor->name);
> =C2=A0=09else
> =C2=A0=09=09seq_printf(m, "%s\n", reactor->name);

Rest looks alright,

Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks,
Gabriele

[1] -
https://www.kernel.org/doc/html/latest/process/coding-style.html#placing-br=
aces-and-spaces
