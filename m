Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062004;
	b=iNc4dXf6/K7hWkiS30BZIcZBRDSKy7wf5/0tdJTv0fbVdxJK9I4cUJel7k+tRhpuemgu
	 vgg4Ms5NuQW1M6cQySUpXw3H/br4ERcOiL+tW542mclwZj3v4FHoJ2ybkw5W7629Wc/qg
	 q1V2pKUUiKID+y5esnt0qY3Q3fdByDnc4LUBlzgAdVwEe7kbjkNag4a+Of7zNCqqjq53l
	 9SGIHi9YIGiDYAKHYa1NYKHJzunHT1AcKRIhPm8KaDCnE82AwAZQ6KJ/uhtlNdj7ELpvg
	 VCFff0Er5vK1OHuJz4Vk4h4gd/KDH0rAzdMkigY0G0uS9OrwdSu6x/yAdivcoazDoqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
	b=CFBi0AYvPtVR4RCaU92/fi3oGQDJPDoohLIESCHL5P+/IG0KtevzmMgvBLXKWWRrgkLV
	 SagFW6ApEE9R7DTQ1YwCHPYKYxM9iPdyksmbTt4eJqcIW0QJEP0koPD/G1gyx0FMByvtr
	 nrim57FD7365p9euamt1riNH0LSX0OlLPclerIzbmou4K/wl7KnJVnm3/pky8yugHy4+0
	 fPJD1+GsY/96MtZZKG8tnQ1Wnv+YLgJSei4+U6tI5dWTGOskQgTMp7sL4nMnBvmhnFKv4
	 uGtYEM3XXR1wHkVCY6UiAzMKsKKvLRsjmjPIm/ZVwBjIUuNWggfRxI6sEE0/O/FDOKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8F6606A31C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495c633eb5so606213585a.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 10:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062002; cv=none;
        d=google.com; s=arc-20260327;
        b=S2Z6H8sJiE8ehEqiYAG1iRmDBRbhNLJIqUC3YkJaFQXVkNNTUYX21LBVzKcMJV+Dh3
         n61wPu71IanD0HbYwOmVGMuYqHzgzVgfGBggRzKvuzo4Wap2KNl25H52PKol6Q2w+Wxk
         jGQWpkZ+zTOI64GmjrPdxFtMn3LitS65BgYRF6cRxmSWamHjl3u8ylmZmIfuES+lZrnH
         TgwM0NwXzmTf+kERhpfkIluQ7tzs8DC/XSVOCeK9JZrtv6KVS8x6ue2vq/oV2VlipUdX
         HJ7oS7xjBwQYmMq4stfGtwd7dR5uHHxvki5621NaRygHa6CQ9EM3X4ZtbryHwaaZrbKg
         zrqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        fh=9BlK+dJctrlyS8ljJMJYP9G2fQs+8cTnCVVAfs6Y4QU=;
        b=C2vo8O4wI1B1tIyDbRw5G5meEkLac8opRmN4M2g/IssbN92FYcN7Tkbm1MyN4TuWlh
         j798TxuEw2mZZW08YHGYzhsWMddZBcYzFv3TOUBIljYdwf6aBn6NFx7d3BX/4pWqOgdi
         DfYkd49LnKAw94E53bFig2gSel/wpZJpPmVcIk8xRGBuMAaeEE7BFyIJ/SzWJE5g74YL
         dfUpwnSDV6Ph1gFHiRj0k7X1l3ALShQqShqB8WSXMJYMfArxe0U4AVf/dz0wgny6Ot6n
         9wNLe3PWHmGxMUWs46k9RonNN0mfPOv6MxcQf2R+IPZFhbJqp+VXrEruSi2qFfoLnjio
         /tjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796062002; x=1796666802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=lBWbXU+5YwVI7cbn1pmaPwxBdXZ0H5dDTqIRc0STAYP18Pqy941d7hVjJz3gwSkm9U
         K1bz4B/uUFjcj5Jf0wvW3ZfyZv5fardJxvw15iirIyCkP0TgqxGIVzmJNM0GI6HiWzvf
         52pzx6hO9YbbZL8c1OG+YwBhk0DwPbjYNV84+6TwTH3+/Ygl6mLTKabABatWDugdGyyU
         9Re9XYVHes4qmfm9DAwDQni4CZBlmAWhVSCy6vicVgIO+GgVsKn7X3G6Rvv/BcfAb7QF
         DB1L2eEQZ7FynuqVoqOZCicriszd6519TqskLl07w+eP7NABBkBX9mVBBM6sLVt8MZ9g
         VMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062002; x=1796666802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=D6l6kw+jkNrdt+mTbg4+CG93hBM/raD19NNl0nTOxvJH9HKo5oDDv4Zx9tOp+R9qQx
         nEKKcz5FmGLvs3Gs5v4ZK4/Wzn9zlz1n2Qwm6M40mc9GvOS1g1kB/7KmpMdy0uEH8Ucp
         GnwDbtGwTKe8r5SOa6HFLpXKALUGze8fedSxmF88d8gbqk7u8X4wypG5XVDU/4Uz74A+
         EA8OJoOU7Rn2oGUjEfpEzWjh9tQ6lpDuFnVkrtpRwleDTpo/YcaeaTOxyU7rPx/bwXG+
         WZeWh5nRQ1Z9gHgFgMwsWyJ4NTRv/76pomXhtP7mRnJ9Lbd+l8vXBiYwYNHXbefu5BPu
         0LLw==
X-Forwarded-Encrypted: i=1; AL+hErHoRprP99cOFYgp8F3QpyTBfkMOin2CKkMaCxUiPZ4Ygf1hon5dcmNiyC5oVySU0sZtLLU9Snz8UhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z32iWumpdoPFP17kUuy+u9bYerWPpHPsayJY8ze4yQrx3p8r2
	yh0VIGVB6tflhpmD57OHroFaTv+zVmJsaQw/Rt0AWA69O5gU5pY9Zz2hsIsFuC4CN+zdoCdGBSX
	m+Q7NUgukqwykq14GSXqP5bUlbQdmaryWS9vJABCXuA==
X-Gm-Gg: AZFdTZf1VY0PuSEuGPx6EhJ7nJyXmduAPg7J7RgkhmpCbaqCdICNFVbpFxPeGfusaOk
	V6Xutc3Brhq2EZe4yFtiUnLtzewU4FFmKd5kVjUCqPH27emSHQoKpfOPhh1i/6mp0rEqNf0zhiu
	9qr9wyCbZDl8Ks57oy8EygQyTWEnOTEyo7jqKfmwo624Bed2l5w0yjysWPtWVeLXlo9ZARVNvva
	fZCo2ic/FF+wGF8YXGwPN6Yo7AL5hPsFQOjRvgh+VQAMmsDatnmbKQoHHRUbyhq7EgaTJEUilWE
	JQZFiPrKKWdsv58KoFJ3zckxBIVL9G12WKdmTED8M4P91T1gjLTshL79d8mRVHefIIGFyOSqr92
	NAv4bYSC6ts7dAx6kfq0Hu4j020Wt3s+/pW6ToVx1E/b1WG19fd3PdXb5owkQF+3KM7nM//t54p
	pwJsXIwya91c3X6W7kwwMpoQ==
X-Received: by 2002:a05:620a:a012:b0:949:e60b:e0ea with SMTP id
 af79cd13be357-949e60be137mr3875570885a.16.1796062002115; Mon, 30 Nov 2026
 10:06:42 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net> <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
In-Reply-To: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Mon, 30 Nov 2026 19:06:30 +0100
X-Gm-Features: Aa3M54p_ldsE3kQ2GLnW5mVGwpYoX5ScTGRfSB3iXSALF0lxrxcEKkHoWMpbFmk
Message-ID: <CAPsqS2SbdJS7KZ8RNrJMASdHGpbe-=8M6imGjJLoofKszvjeaw@mail.gmail.com>
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com, andersson@kernel.org, 
	krzk@kernel.org, rob.clark@oss.qualcomm.com, jgg@ziepe.ca, 
	lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com, sandheep@qti.qualcomm.com, 
	Bharath Kumar <bkumar@qti.qualcomm.com>, Chenna Kesava Raju <chennak@qti.qualcomm.com>, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	Bharath Kumar <quic_bkumar@quicinc.com>, Chenna Kesava Raju <quic_chennak@quicinc.com>, 
	Ekansh Gupta <ekangupt@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ekansh,

On Mon, Nov 30, 2026 at 10:17=E2=80=AFAM Ekansh Gupta
<ekansh.gupta@oss.qualcomm.com> wrote:
>
> On 06-11-2026 14:41, Tomeu Vizoso wrote:
> > On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualco=
mm.com> wrote:
> >> User space
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> - FastRPC library: https://github.com/qualcomm/fastrpc
> >>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/stagi=
ng)
> >> - QAIC compiler:   https://github.com/qualcomm/QAIC
> >
> > Hi Ekansh,
> >
> > I'm still confused on how userspace gets to execute its compute kernels
> > with this uAPI. Let's say I have a compiler and have compiled a functio=
n
> > that reads some values from a buffer and writes to another buffer. Coul=
d
> > you explain to me how should I use the uAPI so this kernel executes and
> > I get the expected results in the buffers?
> >
> > Regards,
> >
> > Tomeu
>
> The driver doesn't take machine code directly. It carries FastRPC calls
> to a Hexagon process on the DSP.
>
> 1. Open the accel node (find the right one with the DSP-name query).
> 2. Create a DSP process with
> 3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
> containing your function).

Thanks. It looks like 2 got cut off, and I would need some help to
understand 3: who loads the shared object, and through which ioctl?

Do you think you could write something like the below for QDA, with
every ioctl a client issues? That would help me understand how the
pieces fit together.

---- ioctl usage in Thames (proposed driver for TI's C7x DSP)  ---
code   =3D BO_CREATE(EXECUTABLE);
params =3D BO_CREATE();
in     =3D BO_CREATE();
out    =3D BO_CREATE();

BO_BIND(code,   VA_CODE);        /* addresses the client chooses */
BO_BIND(params, VA_PARAMS);
BO_BIND(in,     VA_IN);
BO_BIND(out,    VA_OUT);

mmap and write: machine code      -> code
                { VA_IN, VA_OUT } -> params
                values            -> in

job =3D JOB_CREATE(code, params);

/* the DSP calls VA_CODE(VA_PARAMS); returns without waiting */
JOB_SUBMIT(job, reads =3D in, writes =3D out);

BO_PREP(out);                    /* waits for the job's fence */
read results from out
---- end of pseudocode ---

> 4. Allocate input/output buffers with GEM_CREATE (mmap them via
> GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
> 5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
> module, sc encoding the method and argument counts, and one (GEM handle,
> offset, length) entry per buffer argument. The DSP reads and writes the
> buffers in place, and the call returns when the DSP replies.
>
> So your compiled function runs on the DSP via the module-loading flow
> and the QAIC-generated stubs.
>
> Srini is working on opening up a minimal example that can be built with
> complete open-source tools.

Sounds interesting as well, thanks.

Regards,

Tomeu
