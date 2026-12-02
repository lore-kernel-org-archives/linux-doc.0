Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=Z8U8zIPsWmdwfM//xUbMLXwe3vmBV/I9XXkBlIAt2dfM6Tub+QSKfiQ1gawsG3WHckzL
	 yYRNxY8e9sZBBN5ntSrLdHC0tUHUT7O17Aozip/eQN6BHOjTKoZbhxRwuCEZ6FGV57sxs
	 pRdaFKp1a+VN5OWDrrbHboFOX9gD1I3yWFRfWoZqjpZssc/AGsIDdRQkXiCt+7Iot23cN
	 PD5du3+/byqQxvEe3LuSjEJHoiprZ1Toj+QduRqgS5KkN1ND6Ejy1FXleSGAOVItSLTHc
	 caemZ+5heP9ZN182YVU/PgYLU+jtag2Jv2m3lpFwVdpDoQnWvcjvdrPcPlHnYUBh4fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=EWuXZ9hPX7qCSMI4X/BLC02D+Q0mdwUX/7lEa5wIDKk4aXfQ/UpYJBxBQidwzF7856JP
	 UxBrm4g9LOsYcL3L2tLxdGhf1eqOD+r7+ePCS/4JiQEFpbbqv0NXig7zCDsIOHmrIqsTS
	 Yf5oP/U2ByFTXEPHdK8pEXXvWER0UTacbW8zdWvwirafYXHHzPGgUNM48WXW56UvCrEU4
	 HJiVMZ4C3qcbPzUV+xMtwl/ESCctQnjPPysKDfvgsasGa1iy5XLWpYm6ni3rY2igmQgHf
	 Yt2xlNWqFvxU++joCWo6+Ql2L2LuoyUPKat3uGKqjvJcpIxxiqwF9+9uHFHADinhCmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA46606A334
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so202336527b3.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=jaPBb5e7SyQxInpNqeFKMLjMDFVlVhSO66caKVKLLIntIc6945lp45LxpGGTC33kZq
         97ZWiCWJoydMcw6uvEw8rfHP4etBlqb7OSbBGIPFhHb6lPNAuPIAJRMi6f3cG95fhSca
         EZIHSuKDeSPfbJKOeN8AjDvZpWd/R9J9iPaMV3LYvJBAz/Q5/d4wu2/zr3DeJoPF4jZ7
         2EphiJs5DhYaRsR3XUouKVzTlmYF25gLHZpum0ZPYP1PwrOLPehHYDOV4jh7+Z9TCTRz
         /06nexiGN0h7ieOqZBTBTWG/7QmQe26kB1OmkGv7O6ioHtcShImkPHvOBBLbqfWkJo+1
         qHNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=Bxvr71bQf9PqLon49+qhuwbvy/yeW5vJbJ6DD8u7jZE=;
        b=YZTUp/OdKsPs1JIs73vt77NQ0EpS7TAo8XxBBV9AgHG8aP1aRgG1AsBmt39R1JzIjJ
         OoHMPFDg2qJgX8pDFZFz0jg3OSfU0M6DFg7s5F109Ey3OICOTByX3qS9/DtOkX8HrCpT
         GRh/XEZKUN5Yj2UsNj4XOuDqX3IuAnKfR3/oGBIDS9OiqaIwLRH1j6F6Lc8B7RLez1B5
         mkn96S9J4ByhR50CxuIAmynaBdDnd74YZMFSAtT8Iz260schdebkmCJMVXgWtQWD5sRc
         3EcKKTnXdrkw+78Dw2I2TOnLMuE+F+J7/VWqyRGoq1XaIAgo9d/l4h9hQ3JInj+oEEDU
         8zng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=mEGaG167oBLc2ahtv7T1RdhEnJJUshrLl4EM89CwYN4aj/uOSWRVQURsQkKdnjdDvH
         +XQnMWFpOFQfrHg6SUUbxmUx1TBUN3V1N1a1LpQZlJC8vlXvUv8MzWfbVEDq6kok+/ws
         7Q1PrJUSzT1hozZVgQat5Uc6U/griTZZSj/VkzVLa2l7FJ0Zh8GbqJaPrxvF/Mc80te9
         vqHD6WodVu5rBSL8kgOQS1LhAfcDI35sZ0hu0yw7yq3rHxyU0fLw97k9/6/vBtEIhbjT
         AGUgF80mQKSy+pyI+Y7YZJnjagnmIaf0DyrrLexVxnneJvhcgrqJsaKetbj38BuFiv+b
         SDKw==
X-Forwarded-Encrypted: i=1; AL+hErFVpk9jHQmXmWqa//BOC6H4RR4jnwahsV8SkBLz3D+CGNArOL3HqOjKXvLXQSFBLOZbo8X1tyazWqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jNi024mYssOTnEu691+4m8O9bLyBXm3KmSueewRs49VyS0iJ+
	D006Szm2AX4L1kgseKtZj/P9D/UGTXCQ4JHDiqU2VAKZg1uZnkbvV0cTwgwEh4RL37N/D9K4jr/
	O2LUd6ETDStfSe3qAlCm+TKt9EvXsyWM=
X-Gm-Gg: AZFdTZc+kkFGWBX82FWCELoOF87QXpe6VJHD+TnrM3VpC7E4qo1JQ503MxgaSlYtXja
	FWi7HINn4yFiI4CWIPj3APkCKQfVkDy71zZCAsNt0Bo+CDS+SN2lM+VcVIZIlqG3UZq9prMnXzw
	rrjLD2B/1xL2cjXcqTzXKAgzKnO9o3tVcQ2xg9Ugids8r88tzs0pQk/SVkeqecfJLnsPFubQTnR
	+/Fom+1F1Db8MtP5p5UZl9iAYolHmXL+fjTWQDvl+9BfC+kex1wjPwUukxhUmAy1mPLK2N5zVhs
	c5kUwn5N8Xue7ona8LR2OyoLDB73rdXG49GhmBjalim1fNW9pESvBS8ttqAB5hQRbl/84+wfbrB
	biI3ANwprnIykvUWrQbDrRkM8h0DSUNozsIxuxS4=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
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
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
