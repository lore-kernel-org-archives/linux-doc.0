Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=xFTBicmKYGlXZMz2UNbV7Tmc0uVhZQP8c/xMcMepD745G4GYldCGPdr6JVuQmP4IT1+Q
	 oV84Wl176zhfuuxktFHowPTJNUZrb8haBcHAI1GNai+IYI7vGGkZnRDFogJp44Ja937mI
	 zGVBlhi4upBRqhXAUvgpLyxSAocU/j9qQ6wjx4t1G9mb3Yh4/iq9YHobG5i8YYWjvvzVi
	 A2uqDdeNleaezqs+TEqhuqwMS77cO2tlAFTxji0PvQ/8mTFpX7N2jWlLeUVwZhkkVHRhI
	 yqHNF06sL04adVbhZzT8Q9WJ9MB/0TyObgrWaNdYvdrODicKpU+E3UKJXfHxC9CsJuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=Qz5zOObLSjSC2U6K2bTUAYXaHAqEcSbxW6OtRhuT35ed/5xUoFeDjePFUl41oJ5Gsi+z
	 j3s1nEJQ4AQIbG9J5UAmyyenfcuJCZoiF6ogAyx20jqVvRQMGUmr8uzkmAzjjGg0USs6O
	 72Z9TCh5OnpnnsB4C6d9CFJrlxo1Dwa9GEcYk9l8GPpRc8YYVd43TBRwShno8E8KOh5Ct
	 IIRZeRUd2qtKNcDqa5TJobP/3J0/eokBeQqCwpmulgZ6fio8P+9cIeJOJf4EpgBwtit4g
	 +SCkh+vm09VTb1No+aiYafNjJiWNDbEtttMVu9hutePjBFmMICWuvhp+yaQ8y0ONU8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F63606A334
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F63606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7495175e9.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=e+X+fwF7Qzt4Qf5XHcNqqcmE8E9Nq40Oz006LecjWQHkyJ2V7izvSL3cZp4dqj4Uex
         8X4+j9sY4ZnsZo03ln7HrhnaAN7NolXKs02kpxeNHIqYgSh0x4l5Bm3K6cQNOG1yIJlU
         I/vdUMWyd/A9ehUEqUxe1E3A4zxYIcBJvNIyPVw0HU5khINFftx2THj2wWAlFN22Ma83
         1EA0Z8aGC8W0z2/4iUC29y6iua/z53/z0DGHMY0YuDcKqOwwvsMgGVpRIoJQX+noidSt
         eABVKhyu08Hv3n/wRQPtzHGPkvUfLbUK6eXMp3i26edbeLYa5ALoNUHL/pxGwcXSzyve
         Vy1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=RmeeIj3qRbtcvapVjBH1ZPMY4WupgBb8DlDxdg0Cr/Q=;
        b=ejmmT/MULD1q8Ytz7sJtj4CKv1QmVcmI+Uxsuj/WBFHhA8WP3uAzKsymKNjSNqGb3O
         NxEewYhpNGWGbmr0E6A4qcEEWSBOUyYJ7OzG0Xu5icUJ2jGtlTuvDTw8WON9MbmUpTNC
         xByCI01Kfm8c/rITU0WGsQ0lLz87QrVpBmhC1VBDbTzH/yAElTEIlhVgv+e40POI2rH1
         8ECvNK6hMWJ1h58k4mOCUH1dMFdTpdp/gL/Uctaa/ZEwdjZZpqlmrS6gKrpPIeZ7704U
         0Oypyz/Ytw2yoreR61aP1K+97R9KM6AVwg2ZRuov6fj8aO3bQSOsG376PDS1W65uFg+E
         XQ1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=SRsoOt/oIYx+RZwvc4iTAkENvTFqJ9L4Jx1UyyTY228AZKy+j/MaMkLK2NZkPJfBpz
         Q/tbum4pwWG2Y4wGsRwhLnlDlxR/xcIkZaKCazndvBp2nxLOQ0EdosFJIy/2/3jjdVyK
         +xEID/HJlQPcOqjKpz+SJPNx/mXGo8rQJsRCHvLocfcIlvPiB1QMqfWJpw104dRr0XBi
         XQwjl/wxBsvoVp3HXmeIWAaE0KOZY4cHUAY0qLNUbPUweXl+nvjI+PnYK71mMcoE16sY
         1fZBreb8DaGFOzLYHsQukpt9J5X8vdaP9444BxlnuE0YF3UTgSLB7FxfLx2sRnuwnDZw
         3yCA==
X-Forwarded-Encrypted: i=1; AL+hErGk0vaEf3DMlMKsNU0idmuKjoHh+DUU/T0MznoQs176V2C0ORlGlDcqDDFBLakv/GrcfNBzkQyhh0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z92mRBfSdlnvFZ9oV0C7k5LOZ1uPxKvad5YJJsC8EQi3zamrJC+
	GhNO4f7kA5vXOaF+f6DNGLsqaJdnBpV6WNnWQ7qzenM1YU7P0Ko2w1wUoiT+TWBCU8ITys4LxVI
	7G7tO6uPSdmGg+pFsviFSfEroVkIXJY8=
X-Gm-Gg: AZFdTZesgYjsRyowKFRXYhQN3lUbg0UK8Fsy+kbxMkS3RURF39a3XSGoep9CVLTKh8C
	XDSNEes91i5XcDkz7k9Rv0M7KDq+s4YwcN3DL7RhLIfIKI5q3NLL8T0o0+SuyaZi8jN7EkLusRj
	2T2zQ9mXsoFuREJ2sOWargBIfoBeATvZvX0SHOnyrWgKCkXDUQrMtwEFDOtevSXagvz0nqcNEIr
	DdouQAyZnC66zBnr/BJRmr+LLMFLtlEExVS1X3ZSJXov49aIkgr6HiLhUdAbrZCMlGpI1CbuDei
	O1/52CC1osY7mL9QiEsPAYpGTcF5P3WygW7eAs7NOV6sHQxiZOQ4VsTNFEkYi5ZHMC4KSghqj59
	dOF3/J0CGhcsHChAK54FkKBL7+LJWGmeKy7RxoAXT6Fs0OBVrFLAeHLJSEuxSKZotOytXJTNiiJ
	KmK+A8UYaYLoJuZ87XTHJsEhokE3qc8trxegabpowgNdAighEMOW9CSR/1N1V5
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!
