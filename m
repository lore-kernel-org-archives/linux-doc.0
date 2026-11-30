Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080698;
	b=hvNs4jnHXNgFjz3yfiu+gQedXLidaJ6bJpEOhWyK4QvGWCz6F0FgxksBEDG46QDYOyCx
	 psx4R8sRTjcYBxkRUkJ7l/KwHBCLXKZ8OoNrciSvPobeMXPqX7bbNbxrXwHbZu7jKk6C6
	 Z23PULRiN3VxONUDy/0p2l8k7dEEj0JsEft8mZSz7gYYzEmL6PsfvtlwFNjD7x0p0/F45
	 W1BuR5ZQr45sd/7Awf9ly7t3aEhAIQE9eX+hSUC1nXTuQc3d0PHGkuSrdjCl7eqmhl3Zx
	 dayv9a6XrvSiNT4vs6qjUFB2tz4F4955Hh+NjFxM9VYI9+yzR8OqnP4A/IAMu344W0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
	b=NjFlwUm+8M1IRLbGIBUDE4DFDHXxVwJBwPtmy5OSOWHjWZRTiWnh6fV9l4H6pV79ueYS
	 Ay56PBcYY5XkLNZPWfdeIuvRw6AfFP1h/BQV5VBvzaWaEJvm8otU8HGqAje0ckkz+7opu
	 RriWfXOn2ngUhsDH5RjkQe2G0kxgaieahj+bCTt1WQlaCenE9n+L2pwXaAui32jOml9V0
	 2u2y0TkjzLdxj5WZXgWl7cfdhq4c2AAmw0Y7O+4AEgIHZKy1E/r6bWGEn/gJPa7X6M3AC
	 LWwpv6eYmTUCkdBnIchW3j5qca8U2STgHxgR1ZutgBEPAkpEMD9GFH+9YX93bhLcaDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="At2Y/t98";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50905606A335
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 23:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50905606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=At2Y/t98
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92157f2e8c1so101633706d6.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 15:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796080697; cv=none;
        d=google.com; s=arc-20260327;
        b=fGXrrKL6o8V94c9REQQLGgetu8ygrqGrSnPhzH9JQHdhNfJOK1KqIgJmXsdfc0a4Ki
         yq9ZIw1P4RJztb1Ilo5HUWnUhd1/CPlBxNhEnAd0S4obPjuW1U5PnsUenT8+ejmQzXyl
         Ipm29eh4hhk3FgVVfopUIuNEq4Pep/RYSve1PsIigdY060D4A1qd2EwjGDpG8fHb+vEM
         Wr0pxONavmzXdqH0PprlUC16//5RKkIGPxLLJxdnL4Y1ps9yUiLRkSHjBg1ojQuIcxsr
         mDx+9hVpRgUfnHbjS5BxjvPhzeFUomiTyNEq5wTKAaziGCXI4w/RJxAfTuDPNoRZI5xt
         rHYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        fh=Y/I3sWX5L0RlCeBgcscqg+3c/S6dXitLVAVMrh383qo=;
        b=TGp9ITF4OsDDQUaSuUz+3nt91Tk3jRJRfqfSdjHrkz88xceTfzluO/hkvQZfXJ3V6j
         QJHKgdrcG3rPq/ZQPRQiRtuKEfdIW8BlpBDNjVYM9OoAjHOzGcNwrvuNTO/lsxvKbXOp
         A+MVKuj1FqaYpX3AZpdWqF5Q3592EKlqiFgxTyGn1jEzAVrw8ibNabJGEdC40a0ptNNB
         o/S/Qw/RjOEGs9wdLD0zZlbmcmGZeoLxdJlK6puDGqV+a415xIW0OG2Ipad3GdRB0F+t
         tgT1tIZMZR2oz6KzZfd0ZvLJEyobjAZlDLknH64zhOV2tYrcPCyP2zvZeb5K+gXsjqVJ
         ctbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796080697; x=1796685497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=At2Y/t98YEiZpgIBiFk3q3RH29a+B6d3xrBfIQaVFb54qNPTXA24RPmx5cU6wWQdni
         h02NL/Jw1DQ16RZAYsMKQHi3ESM/t0OkknerpXJi3uo1pf8Auz/4V/+vSuOQ9uInBMu3
         ZZXqwjkymeE2pseukOIA+3IOjO2C/Np2Pp/0M/rIEtATFSvU+EYaD3wFwSuVmS4gUvN9
         qhhLz2guoSkiarh+ze3vwO9IHTeGAPQLWxVeq4dBysYDfw2c3KpKsBYGenFZ2EjVxRep
         /Y2JkD7QM6OwCRo/SHU9W6cD/D7TwKjICQWOYADZNdtpr67ZXtcxaiBSh3j8BU2N0u11
         eiew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080697; x=1796685497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OC0XOfm695l3JVwSjpkrwMc2XnDugH5HchVsBkHbWJs=;
        b=FMfI6ETaSjXZttHsr4jy1WZZTTPh0Ta957MudQJ+OIBrExDjVlPfHUyQ/uVw+73Yf5
         qVVXn10XYFC4liItHCM51jot/KH+9titqo3LKw7erJTuzG9jCaRDOtVdk7Ie5BmmsSaf
         4RXAM94AIAF/Vt8+em0R8ax2VcW6ZE6pBGrC16zvi6Am8nzX2rsQrcOvfiEQtN8SXqfj
         /zr8sZGLsp1av4OpikZ21yXQoD6aInV+jJPiM4/hi5i465sRhG5RDyz8YNUvyCkbTXA1
         +rHkmOIfgyrya1FUDpbNumVvoqnvmln5BnipYcz0R3No3VSCLDcjpTnYEAMDgnIWmyfB
         m7GQ==
X-Forwarded-Encrypted: i=1; AL+hErEtkmEfYnB3FzzZ8ZR1cKmK86D3lG6lRyRwFwDaATm6/HVssS9lPzm26WXeyG0GAZQ43nNPBd/XJ04=@vger.kernel.org
X-Gm-Message-State: APuU4Z97jm4pEDWT2CNz8X30ifqJr+alZWEcbLvD+/OyB7MFQXZ8mUMI
	v+P5FWk2FnKIQWbcAjny58kq8zgTwGP+EwBIYiNd/0Q95eliF2FKkciIx+B3V9gyOCyOG+pSB9Y
	AVoetX9hHYAIWY7Vk1XqgS9vk1TCm0aw=
X-Gm-Gg: AZFdTZfYCeovxpp52ij1FFnDxEYCqSMFGOYgLiWgSaDjcZPyWQgm2Dc2s8GcJ5cN6Zq
	sfwyTuMt+kAKFnGbPk+3eFZkN1g9nGA1uU3gSa2oPIn0YEciPpfbCWduQOkU6mPy4O+DHeJoRiC
	NX+AoDbYfA+XwSzo+IdtC4lhNTW+imUb8yBUlxsYrK4K+ZGzVmb8AH0GW+4wVxzu46bovKM1+Sh
	Da/4+CFw827LG7EfnAnvs/uT/sP3SjeLVynH6JselIkvG8tkYMl8QCb6BA3HNbd/J5tm4GeeDh/
	Gv3tqrKkFLtWuZ6jfzows4UI3EyWFa3ov3HPFRPpPQuU3Z3opkj4h5JP8cPvPLeg2+oV4eEQXRT
	PokNsgqLj+a3CrIHwxXt8JuDqQOOsKwbc4jsW
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id
 6a1803df08f44-921349daf4bmr681345136d6.5.1796080697094; Mon, 30 Nov 2026
 15:18:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
In-Reply-To: <20261126024337.4168845-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Mon, 30 Nov 2026 15:18:05 -0800
X-Gm-Features: Aa3M54pPJu481EhMotLOQxh4wBrjvQFhydC4xQ4N3L_fXBmLR2QMVAxHG5IIBrs
Message-ID: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:43=E2=80=AFPM Siarhei Vishniakou <svv@google.com>=
 wrote:
>
> Some styli can report the rotation along their long ("barrel") axis.
> This is typically referred to as "twist".
>
> Unlike ABS_MT_ORIENTATION (which describes the 2D alignment of the
> contact ellipse on the surface, analogous to stylus azimuth/tilt
> projected onto the surface), twist captures the roll of a tool around
> its own longitudinal axis independently of tilt or azimuth.
>
> In the HID usage pages, twist is already supported as HID_DG_TWIST
> (0x000d0041). However, this usage is not reported to userspace via the
> evdev interface today, since there is no MSC_SCAN equivalent for axes.
>
> Peripheral OEMs get around this today by mapping this axis to other axes
> like ABS_Z or ABS_RZ. This is not a valid way to report twist.
>
> As a result, userspace programs that would like to support twist must
> account for the various ways specific OEMs map this, since there is no
> generic axis for this.
>
> Unify this behaviour by introducing a new axis, ABS_TWIST (0x1d). This
> axis applies to single-pointer devices (such as styli), as opposed to
> per-slot multi-touch devices (which would use an ABS_MT_* axis).
>
> Document ABS_TWIST in event-codes.rst with its value semantics:
> clockwise-increasing when viewed down the tool's major axis toward the
> surface, 0 aligned toward the top (-Y, north) of the interaction surface
> matching HID_DG_TWIST, supporting either non-negative [0, maximum] or
> signed [minimum, maximum] full-revolution ranges, and resolution in
> units/radian.
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> ---
> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 23 +++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 25 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..4f03dcacbd55 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,29 @@ A few EV_ABS codes have special meanings:
>      An event is emitted only when the selected profile changes,
>      indicating the newly selected profile value.
>
> +* ABS_TWIST:
> +
> +  - Used to describe the rotation of a tool (such as a stylus) around it=
s own
> +    major (barrel) axis. Unlike ABS_MT_ORIENTATION (which describes the =
2D
> +    orientation of a contact ellipse on the surface), ABS_TWIST reports =
the
> +    tool's roll around its longitudinal axis independently of tilt or az=
imuth.
> +  - Values increase for clockwise rotation and decrease for counter-cloc=
kwise
> +    rotation when viewed looking down the tool's major axis toward the
> +    interaction surface (e.g., from the eraser end of a stylus toward th=
e tip).
> +  - A value of 0 corresponds to the tool's neutral reference orientation=
 (e.g.,
> +    its primary barrel button or flat edge) facing toward the top (-Y, n=
orth)
> +    of the interaction surface.
> +  - The range reported in struct input_absinfo may be either non-negativ=
e or
> +    signed. A non-negative range ([0, maximum]) covers [0, 360) degrees.
> +    A signed range ([minimum, maximum]) is centered at 0 and covers
> +    [-180, 180) degrees.

Probably nit-picking but It might make sense to explicitly state that
the physical ranges [0, 360) and [-180, 180) only apply for hardware
without a restricted angular range to better dovetail with the next
statement.

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> +  - Unless the hardware only supports a restricted angular range, the
> +    [minimum, maximum] range spans one full revolution and wraps between
> +    maximum and minimum.
> +  - If the resolution is non-zero, the twist data is in units/radian. If=
 the
> +    resolution is zero, userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
> +
>  * ABS_MT_<name>:
>
>    - Used to describe multitouch input events. Please see
> diff --git a/drivers/hid/hid-debug.c b/drivers/hid/hid-debug.c
> index f44e6e708404..2e9ff8a3b2cf 100644
> --- a/drivers/hid/hid-debug.c
> +++ b/drivers/hid/hid-debug.c
> @@ -3518,6 +3518,7 @@ static const char *absolutes[ABS_CNT] =3D {
>         [ABS_HAT3Y] =3D "Hat 3Y",         [ABS_PRESSURE] =3D "Pressure",
>         [ABS_DISTANCE] =3D "Distance",    [ABS_TILT_X] =3D "XTilt",
>         [ABS_TILT_Y] =3D "YTilt",         [ABS_TOOL_WIDTH] =3D "ToolWidth=
",
> +       [ABS_TWIST] =3D "Twist",
>         [ABS_VOLUME] =3D "Volume",        [ABS_PROFILE] =3D "Profile",
>         [ABS_SND_PROFILE] =3D "SoundProfile",
>         [ABS_MISC] =3D "Misc",
> diff --git a/include/uapi/linux/input-event-codes.h b/include/uapi/linux/=
input-event-codes.h
> index 4217950e5d16..d4ed115fdeca 100644
> --- a/include/uapi/linux/input-event-codes.h
> +++ b/include/uapi/linux/input-event-codes.h
> @@ -892,6 +892,7 @@
>  #define ABS_TILT_X             0x1a
>  #define ABS_TILT_Y             0x1b
>  #define ABS_TOOL_WIDTH         0x1c
> +#define ABS_TWIST              0x1d
>
>  #define ABS_VOLUME             0x20
>  #define ABS_PROFILE            0x21
> --
> 2.56.1.911.g883d8bcb20-goog
>
