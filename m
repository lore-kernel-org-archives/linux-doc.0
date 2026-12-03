Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287861;
	b=kdIBGYCMYk+jYuSKvRRTzRiFY4wxVFxTqgJOAw+QCV58ra/PMwQqA/LCBmKFtg7Lw4ov
	 DGRi8RjQVcUS/32+/chsp4OFJVBRP1DNLKhueSkibyfPsTyKsj6rK3OG12E42dGsKQpbW
	 9qro8pD2jzi9YMgAapu2jKsVXS2Y5beG5gnKCswytwxigio9mkHznsQ770E1KH4FUnoGO
	 ssHhtYYt+8EuL+w+hIwwVLx6spUYbQpOW2LQfUy5O512l7Npu99cI57m6Mp4IZcr2aHmO
	 68ylKydV3GWGHWdHnGJ7SYq1xdGEgVIrg5m6EinSfrIWYIGRC2Liw+aUqx2JGE6Ax6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
	b=PqkvKFCDJQ68Nho2+WJ/aFWKoCk6L4BGLQNOYAgTZ5Jb5ejmflQqBbnGll9MDJn5CFQ/
	 InsA3+RYMt9G1Avu80VN8XJe4Rr2gMnQtEOr3TLDndrmsvJNstioB8W0l1FJbmEMevyqr
	 itCY6hGs5C3XA0A5rPc/4fUwExO84sWiKjA1FSLILzqDm+eRQ+GCJUd/CDn2WZpfwa/uM
	 ou86rS8+HaBpF2k71SuNLsPL1s9vHziknxhy+hwd6YINPansck5lSShfbO3OFfLxTfh07
	 QJTsPO60LJ5sgMupHf1AztEyjHvU9X+lXxY/QNVmuDGwobSdm6IrI7WWBSNrtcHDyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F4A606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F4A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso101323095e9.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287859; x=1796892659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=KOCXpO85tH8YpfAFBJG0xaVBbgOdZAG7hyEysCYjS5i0JLxtZmb/SAKGpWS8RDjDmD
         BO1YfWUfEvy5qxEzcvjvqJHbTnn8GSwYVUicT0+DW/iDEQOWqzk0CtAo5AKQG7gkus+k
         XEDeZ3YT9P5yILUawMiqfLR3gTGNqZFaqoKp5Ze0Vm+PX96mJQdf37YVlG5QRqIMictw
         QUaQ1H673elDZHnz7bSjLW5HkvS5KecK98R2uumaNlnv7VV8gBZUnFXybeNDwixMxyQL
         Z0EuNzTYqBL1nQITEhpMC5PKhwQHZv6c7FoKf5XAPqxujv6sa7Ps+7/9GpQAUg4+doI+
         eLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287859; x=1796892659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=p8tQlQnAdsLwmZzaMjyCp4Yl6IFHkf2uZkpQWpmpINntR+4aRXKG7WIYCr+pRu8S53
         Uvdh6FbD9UgHoZk38nJscTsLTy925DpXKTu3tcXtJ/Sq5o0fZJ6QBDv1+4nTfCOPD+Pw
         x+X2WL1J7CU7F8tGQ3RUY+oZBKuVbPLc0cUXTAYx43q6qC1mz9IkuV9GsFV1saYZdhcJ
         YZSqXyC7tgRIYtf6xgZqr9uDBlvWVyNxziuK9BsRd1wQCBFyO6CQREwRXKbwXClpqwVI
         pdGsuA3Dn/mvzPFp8/3o+fASyL7H5uwW5G+4r7gvckJ9VQMptCpvRzmo7tZ8nOOAN2f+
         4Bsg==
X-Forwarded-Encrypted: i=1; AL+hErFGMves6zl9KyMy7qrnPnnsnUIEjItcSv7uuL1zK7zpNh+CtcEv2tMK9yRBNiOKc5gxa5+KzVD+Ylg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SQ8Q4DBAcvOoxr9ExFRLDae87PNIvDOymVH9+ylaVGul7RT8P
	W7XZtZfgNbTHxnqZ8WGw/fnp1RJxYktYvei7O3mgvgQblSNJ3734HnEkwdep4rPn8/Y=
X-Gm-Gg: AZFdTZeo4I4CgLodcAcpLjG3JS68Ok59Vc7r4/njGwlGmNGx6AQ3mwtRogh47VP/A5Q
	up/x2lJU/6OTTWz8la1J1pEeSGIw1aQOYDrBMLPk2EgddtSUxg9KpbS5qN7sI7lLh0Q+Ur/zLnr
	tlVW4tDx1e4v2truXWbLCaI+Sgd8hAzAl6afzy267E2SIx09FTNy004eDbU41o/OynBU8OhAr8B
	vFAbCUCArk/dNr04wl8RSjSvV7btQYelBz5tvxiqebjNQypLA0K+gXqlfx+zc3xRabBtMBBMj71
	jRIdKmY/2/VeMJDOOtOcDFVBxdLics7UYCFtO+GoDpgjljVcu61Wz6Gp9kkV39EQ+pSaHm95HFb
	OUUOK7swUvc9tNfE6hT91B7HUFQK56z+0KKSgUqBk4lZm2ziyS8o3ZHL+hKhHzaTLjVedVwjyEn
	cS9ZDiAdsJWFOqwvHyzAXOjQWxzPZqwuw1kDkSKIDCoXVU4OYmHP7sg58uJb8wP06UQiFqwfTmw
	GVZzmdMhKP7JcPntUyAWT6+1fHRMgPx7iv/SDlyGPWZJctXV3P1OPZEJ9otg4bboPuzwZVoLNwj
	DXdFVAInWvuVFA6yILIf4DpyFtGZTg5BVJuCD/F1CRCR45VuL0GaeR8HNX16d3RUr2Yh/3w3vqU
	s9TYhdg4gXQy/KidDh/yTjtEWNWOyMhL4N6E=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1014372845e9.5.1796287858654;
        Thu, 03 Dec 2026 00:50:58 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm58876095e9.5.2026.12.03.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:50:57 -0800 (PST)
Date: Thu, 3 Dec 2026 09:50:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
Message-ID: <axErzFs_riTWoR9a@monoceros>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="h4uphukzctstqz4h"
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-7-suseendranb@google.com>


--h4uphukzctstqz4h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:19:41AM +0000, Suseendran Bhaskaran wrote:
> diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
> index 602f9a0839a9..834208398f4f 100644
> --- a/drivers/dax/Kconfig
> +++ b/drivers/dax/Kconfig
> @@ -29,7 +29,7 @@ config DEV_DAX_PMEM
> =20
>  config DEV_DAX_HMEM
>  	tristate "HMEM DAX: direct access to 'specific purpose' memory"
> -	depends on EFI_SOFT_RESERVE
> +	depends on EFI_SOFT_RESERVE || EXTMEM
>  	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
>  	default DEV_DAX
>  	depends on CXL_ACPI || !CXL_ACPI
> diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
> index af21f66bf872..e82ffbadfe20 100644
> --- a/drivers/dax/hmem/hmem.c
> +++ b/drivers/dax/hmem/hmem.c
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/platform_device.h>
> +#include <linux/mod_devicetable.h>

Please don't add that header. I work on removing it and
<linux/platform_device.h> already gives you struct platform_device_id.

>  #include <linux/memregion.h>
>  #include <linux/module.h>
> +#include <linux/string.h>
>  #include <linux/dax.h>
>  #include "../../cxl/cxl.h"
>  #include "../bus.h"
> @@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 06=
44);
> =20
>  static int dax_hmem_probe(struct platform_device *pdev)
>  {
> -	unsigned long flags =3D IORESOURCE_DAX_KMEM;
>  	struct device *dev =3D &pdev->dev;
> +	struct memregion_info *mri =3D dev->platform_data;

IMHO this should be const, I think that needs another const for
alloc_dax_region() so that should probably go to a separate patch.

> +	bool is_hmem =3D strcmp(pdev->name, "hmem") =3D=3D 0;
>  	struct dax_region *dax_region;
> -	struct memregion_info *mri;
>  	struct dev_dax_data data;
> =20
> +	if ((!is_hmem && strcmp(pdev->name, "extmem") !=3D 0) || !mri)
> +		return -EINVAL;
> +
>  	/*
>  	 * @region_idle =3D=3D true indicates that an administrative agent
>  	 * wants to manipulate the range partitioning before the devices
>  	 * are created, so do not send them to the dax_kmem driver by
>  	 * default.
>  	 */
> -	if (region_idle)
> -		flags =3D 0;
> -
> -	mri =3D dev->platform_data;
>  	dax_region =3D alloc_dax_region(dev, pdev->id, &mri->range,
> -				      mri->target_node, PMD_SIZE, flags);
> +				      mri->target_node, mri->align ?: PMD_SIZE,
> +				      is_hmem && !region_idle ?
> +				      IORESOURCE_DAX_KMEM : 0);
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> @@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
>  	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
>  }
> =20
> +static const struct platform_device_id dax_hmem_ids[] =3D {
> +	{ "hmem" },
> +	{ "extmem" },

Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
> +

Best regards
Uwe

--h4uphukzctstqz4h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLW0ACgkQj4D7WH0S
/k66MwgAmH9uEwNJU6DB/+qFYCKOXR8/MjdClsWmq2yAkw9xyWML9a+dxyxkyuUu
32jzceMDw9qOKu7gfosMx/8MyJEjak2Tiqa99G5DllAJwJuRQ/IUkKC4FiGj/doa
A/fIHcYI26Ycl/1WLYRltbEb70hliibFD/iwaD9DXmsbnO9ZjAC7uQOL2tRR2e0x
+daX9+740Bq+VRn8ArBo4NfZ8qcClBUO/BqGKRChCD/mchAi9JVEoM+xTkDMpNGJ
7elxGRtaMi58K3cgQ+PhHMv86p3KNiQrDV0ieTrHE5fYPgRCKJ3R3EYyksgCRgqW
xg5Yl7jyK3vqj59vqtNg6l6afZCZ1g==
=ZpX0
-----END PGP SIGNATURE-----

--h4uphukzctstqz4h--
