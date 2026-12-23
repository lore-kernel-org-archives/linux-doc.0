Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050265;
	b=4sJ2ziKfHxGmCyogsk+g9c7LUKISucE+1LnZ26Wfolz1uT83Z1JeP6eZpZRcMxnA+u+a
	 eyyd32x6HE0Rree+gplyRoUiRFlf2vEJiT8o7VxucL1A6U8YR3tNcJlHTepvYu/4upF26
	 jJWSnCO7of0mZ0CD+2ik4sbN9uGPo+TMtFbO71PK3Ep+R9NtnT4nraBWLYKCwp9i7PTW0
	 OGT/tGjPmFXni6S1N6XJCdC7bsS0PtuAefQjCdBtWyp2oUbFucc4lOYrSkK9SwOtj+D+P
	 Xh3SSiXBRcy/3bCzqJlDstleZhy9Z8cwRlBbs55bp1wTZf8qBmlDjBdNMYmkXCK0tug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050265;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NvT2WH5QlFoIzti/cWJB1NeNffvIE+bcUumWae6YP84=;
	b=laEvFj9lLw8nXRjnFFSnmG7r766r737fox7LWiNFxJEFcmx/dbEHgYxw/AuMm683/zX0
	 4zCrJ7Zvcw1zgAmjXVp8j68lShEmOOl7VSabu4hM5HfHYVFfmeFKEZJQ8+GiTK6O5av3u
	 QUV+Bz1jEdQ3QNJhgtsE0pFmO6EMG384bk1VPx/uhnjtLT5gDr62myhFVXmpv7DyPM16p
	 gtiNGdugurCAz8nTWWTwPRD3oeg7XmGIGKrrSFn58H/6vMTTkwqWbZbUZHiL0PLYDlIry
	 dX87EqEpUGZiCiNMRBkeABPqY0F9lUGx2EGDHzzU9PnQj87oXcaR6XU+6zctgB986+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpXEXqYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F02606A337
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpXEXqYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8304D1F00AF9
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 18:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050265;
	bh=NvT2WH5QlFoIzti/cWJB1NeNffvIE+bcUumWae6YP84=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fpXEXqYnx3he3LBTevCaxRH62rgl2sZnaFLiXAeKTHXFwgrj9HaNHWrTSClUE5O2A
	 J/Aj3cQa7LPqDqhxvIUtBERnXxSHp+VSPbZ3OjmM7ksSO+neyrG9RJec3m+nXFPWX4
	 NX38u6zlahSXK/eoaOdNU/nmYsXFkpMHfZRON+n4poLTMkVY6n0V7pHTvpddEo25lp
	 gftlHXsHH+Y31DGXlGdFzAvM53W+9CTdnQXc+2xGvO9lGd3djpysnyg/TGehMQKl2V
	 CXlqaIqV7TFaupGZs1odojMCIyBM57EKFK1AlINf6Jos3TbaogRdgvxPht5F2gEkNY
	 /AHPYd4MtRXxw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c2e8ed67acso14418841fa.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 10:24:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHC+XaIhM+WxZDC2ADjWDO2h6XYboX9M6rUdVUFl2YgREKQb0E/JoLxVlOtwDyrK5j5esyHJjt0YUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEglpXB1bKHVvPDaOekqjLhSrrOpnBSXCvJQ+AMcTejIazHcIHZ
	5ylVayIEfFetjwXGgACVcrA7dW2EejEVT23zpq/ELjuJwNZAZ9xe+hU85iY1jTJhaPWe3aRAVTP
	nNO7s9urSdLAXlGQpf4SS6A1gnUXwWQQ=
X-Received: by 2002:a05:6512:3a8e:b0:5c5:83c4:74d1 with SMTP id
 2adb3069b0e04-5c5a401378fmr2320427e87.63.1798050263861; Wed, 23 Dec 2026
 10:24:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 19:24:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQUNWhSDm0b_Tsv_8PlKHiAzkpSJ2gwjOTBu-PN7STtCUpgzfdgrNWNj8
Message-ID: <CAD++jLms1KpqYMKgBKC7+zTF+Ya5tYkOVETb-Qc7nDF78oPWkQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] New DRM accel driver for Texas Instruments' C7x DSPs
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Arnd Bergmann <arnd@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tomeu,

I have just one high-level question:

Is there a compelling reason why this driver has a custom ring
buffer and isn't just reusing VirtIO:s ring buffer?
<linux/virtio_ring.h>?

I recently experimented with a DSP and to use it for offload
with mainline kernels settled on VirtIO rings+rpmsg for an accelerator
without its own operating system, to download and execute
firmware with very fast datapath.

VirtIO is originally for virtualization, but Arnd Bergmann pointed out
to me that it is actually great also for accelerators, i.e. anything
using shared memory transport. Also I think the original OMAP4
remoteproc/rpmsg is using it extensively.

I can provide more details if you need.

Yours,
Linus Walleij
