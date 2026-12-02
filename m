Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239152;
	b=Uu2DrbAA86NIX2E3dNWBG5NuPtbexFXKpem0ZgSeBwhvrSAX/uCyHyzjEoBoL3zX8RZl
	 30DMdv4kXysSwbTNApA7AQxPS37LPs1FJQu0wcOgmxb0C8JyiocgyL37wDmRuz6JusXOL
	 rm5E15YG4+cHTqaK/lG2BRf3mBvl8Cc7ElpZaTLd2NGrACG+6ta4Vxow0aOklHneb5Agb
	 qVZZSR0VLrwpVK94CEOD9n8ExvRtxyjwh4v1mfz+FOvSAodjdaBXjaZwDSv0fokS54DC0
	 3mRhxNhvBRGpx9oHrzDc1oMjlux4UBcEK7/GtNicHuHr+N3Kiw+SG0Weyqw9xE/rfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239152;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kdnJM4VV9PveEnSvSQ8CrsK/3dUPOb+KKuG/jh2DKa4=;
	b=HHK7XuQViXYkFYfEeVUmdbnx9YV2APbP1qbzfWLUEKVAkCO8j7U7aBwJwHJhaWXRrMLA
	 cbci119nCueqhugDBetxqi5YA3Zdd08rfUUBOVi3pBxMuSUX5F3S9sXwY8uKtRLDMmD6N
	 HK2fXLlG8uW+XVc6MxQ7JwI/KVivOMYjNgjifXIapM0FxFX+jtSC16MyelUL03HhfjhHl
	 po2yS3WetMkJmv75bMmCxlZh4TjsC33rbAp/i5I6SvfGaHwgV4VeNb0Rztl4ddsA4He27
	 O5jW6KgBVWY+gg4tbiMVouSLAMA/zwb2kDafQd/M1BTM9+TTbID50Mqxu7KcXK5prAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtd9uchU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FC7606A32D
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtd9uchU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A8E51F0089C
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239152;
	bh=kdnJM4VV9PveEnSvSQ8CrsK/3dUPOb+KKuG/jh2DKa4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dtd9uchUPDW3CREce1h2lnF6zhM6kCUFNGJ9+rrz7yLlWYfDQS3iNuUqsDAF5v5g9
	 56MGj9dqXLDCL7iZ24WcPRrG+5lWwXsHsR0dxfKoIun6zFu4j27fBkUUXJv3WrdrZQ
	 sUzU59G6FWrKw5DQ7ejYvylGb9vuUnpPIB9RkA+3dYV+dv0QMVNg8dwSEGSGgA3b4r
	 8kU0E92u/vZruWEz1g+FXwvxAnPEa3ZGWW5Z8B3aKwewGF5/dvR5GCkknw+erTPXwa
	 VFuPdA3ifX1Ag1LP31I462cf4hCtqDYn17QLyV8k8pEWHs31LMIx3s7CA+sK215wMW
	 v/yH3kKH2gXMA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso12323072e87.3
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:19:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFJ8zPPH1VF7Z179FR365TDNW0v9BnnnJRz95m9xk6EJST0j44kLYWkaGiRMBfPn/oPHUvIAL9z5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HkV/AZiz7vm9HxU/oG98QZuC+r0L8BcHdHZX2GCTtXIkGla+Q
	5gjWcMUnqDSLXYxtHNdbn/mfhTWA/3wrZs7ZH4ZBsgFR25D7tZWeCipTeEwhJuLrSEvq/qUYwGK
	xpBOnP4mslqVQgAOT/153HBbVgatDZ+U=
X-Received: by 2002:a05:6512:32c7:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c35fb08739mr2565313e87.27.1796239150576; Wed, 02 Dec 2026
 11:19:10 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123120920.2569882-2-u.kleine-koenig@baylibre.com>
In-Reply-To: <20261123120920.2569882-2-u.kleine-koenig@baylibre.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 20:18:57 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hPjUO90jZhXeHN1t2U_-RFY0394tZL8QSjcuEohyQEbA@mail.gmail.com>
X-Gm-Features: Aa3M54qQSlz-ukvqletp9MvcBrcxf1M6WoTccbkJ8XMWEnBghTklyAzhYcZKQ-s
Message-ID: <CAJZ5v0hPjUO90jZhXeHN1t2U_-RFY0394tZL8QSjcuEohyQEbA@mail.gmail.com>
Subject: Re: [PATCH v1 RESEND] pnp: Documentation improvements
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 1:09=E2=80=AFPM Uwe Kleine-K=C3=B6nig (The Capable =
Hub)
<u.kleine-koenig@baylibre.com> wrote:
>
>  - Consistently use named initializers and simplify sentinel
>  - Skip assignment to .driver_data if all are 0
>  - Use consistent spacing to match Linux coding style
>  - Fix prototype of probe function
>  - s/pnp_id/pnp_device_id/
>  - Drop non-existing .card_id_table
>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Uwe Kleine-K=C3=B6nig (The Capable Hub) <u.kleine-koenig@b=
aylibre.com>
> ---
> Hello,
>
> this patch was already send before[1], Rafael replied "I'll pick it up,
> but please send it to linux-acpi@vger.kernel.org for easier processing."
> which I failed to do until now.
>
> This is a clean rebase to next-20261120, the file didn't change in 2026
> yet, so it's essentially the same patch.

But have you looked at Sashiko's feedback?

https://sashiko.dev/#/patchset/20261123120920.2569882-2-u.kleine-koenig%40b=
aylibre.com

> [1] https://lore.kernel.org/20260609145117.1355753-2-u.kleine-koenig@bayl=
ibre.com
>
>  Documentation/admin-guide/pnp.rst | 22 ++++++++++------------
>  1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/Documentation/admin-guide/pnp.rst b/Documentation/admin-guid=
e/pnp.rst
> index 24d80e3eb309..14a0bf400d2d 100644
> --- a/Documentation/admin-guide/pnp.rst
> +++ b/Documentation/admin-guide/pnp.rst
> @@ -203,12 +203,12 @@ The New Way
>
>     ex::
>
> -       static const struct pnp_id pnp_dev_table[] =3D {
> +       static const struct pnp_device_id pnp_dev_table[] =3D {
>                 /* Standard LPT Printer Port */
> -               {.id =3D "PNP0400", .driver_data =3D 0},
> +               { .id =3D "PNP0400" },
>                 /* ECP Printer Port */
> -               {.id =3D "PNP0401", .driver_data =3D 0},
> -               {.id =3D ""}
> +               { .id =3D "PNP0401" },
> +               { }
>         };
>
>     Please note that the character 'X' can be used as a wild card in the =
function
> @@ -217,14 +217,14 @@ The New Way
>     ex::
>
>         /* Unknown PnP modems */
> -       {       "PNPCXXX",              UNKNOWN_DEV     },
> +       { .id =3D "PNPCXXX", .driver_data =3D UNKNOWN_DEV },
>
>     Supported PnP card IDs can optionally be defined.
>     ex::
>
> -       static const struct pnp_id pnp_card_table[] =3D {
> -               {       "ANYDEVS",              0       },
> -               {       "",                     0       }
> +       static const struct pnp_device_id pnp_card_table[] =3D {
> +               { .id =3D "ANYDEVS" },
> +               { }
>         };
>
>  2. Optionally define probe and remove functions.  It may make sense not =
to
> @@ -234,14 +234,13 @@ The New Way
>     ex::
>
>         static int
> -       serial_pnp_probe(struct pnp_dev * dev, const struct pnp_id *card_=
id, const
> -                       struct pnp_id *dev_id)
> +       serial_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id =
*dev_id)
>         {
>         . . .
>
>     ex::
>
> -       static void serial_pnp_remove(struct pnp_dev * dev)
> +       static void serial_pnp_remove(struct pnp_dev *dev)
>         {
>         . . .
>
> @@ -253,7 +252,6 @@ The New Way
>
>         static struct pnp_driver serial_pnp_driver =3D {
>                 .name           =3D "serial",
> -               .card_id_table  =3D pnp_card_table,
>                 .id_table       =3D pnp_dev_table,
>                 .probe          =3D serial_pnp_probe,
>                 .remove         =3D serial_pnp_remove,
>
> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
> --
> 2.56.0.rc1
>
>
