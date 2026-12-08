Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796767883;
	b=DTq4MkEhXK9OOe1Fz9v8LA+mRDeM2en+Cwc4eyKzzKhOJ2/ONTxYlai9dxHJIf+ysCti
	 6mWhDRVd+pGlS6/ZwqjvI8rED+AQOs8tF3lyPMnwbu5qUVQPK9KDHpsCTHkWKtZUJiXrF
	 s25B5Jwu6hjr3dpCopm0htqR6ff4DOmBLYpRFnnJJ9hgsVQJ/QknXAdbyfCDTyAznbVp3
	 0YXCD4jLyrDMO0N+Nyv7F/ZEtAVgXy25kjM3hdAeak8dKemzIxpVgzZYp7TwFkRlWIyqR
	 7B+PlcFJkZseq52YxksdY50w2imQ+E73FXBuraasKkZkZpbnDX7Xg4pkW5h27MfQCTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
	b=c6kCiISoN7arE4by3oVEspROD8+SFFGk6YWG0u039o0juHsU5cnQOm9zGChdpChu5eAq
	 YiBXsUeSuBo23xqreM50sDN0DR81hHv6YKcXO0pWTspXhFKMX9buG6j4ZQ8qr8ZJAbEGx
	 m27DkpqK/vC/8GlxpfJtUBtXaGu68ou4s9s5qQNnPSyuKG/b4DDDUqPCcs5BzkOVHPkZz
	 ZxCIMSKfHSMQVm8jK0if5KBmL8luYVbvUWqZclXM/RKcuKCE+iNes1yEQYFsl0R9nfj38
	 bnxbO5/FsY5DCQt6iJrOBHUxjvbHIK7wE/bPeTeottYH7i14vf+dCvp7ZVqBYD0tCfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C83606A32F
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 22:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiLyrF8p
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921e822b7f1so3959436d6.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 14:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796767882; cv=none;
        d=google.com; s=arc-20260327;
        b=WdOmnEGt0DMb4pgJmnETCGV1Qy6yAApebKQb9GfsEHpuvRtHaMrdZULI3qQ54ZJGAA
         DvxU7BNpdNscB+fHk10LzAftx0RUiJln3AVYFd4k9FZ28/2vuNMEgjTAdJC3MGbW1WNo
         5pub7hU5TuEWN7TrqrX/0JBK13gYONeIwV0SiD+J8bESbBArkwSLm7QA5jvsbKB+vcDF
         4y+ynnLUJnRHU0Bc30udDUczG6vKiVY9s4CyF3NfjyMEcbMaPPUH3eiIm773/mLmM5dq
         p/Mjmmlb1givDwotWey4Unq/vkh24sArJpNTd8LSip0+uU5crIjY4RrlR6Sjzs8OM1oA
         kYIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        fh=Lso6ADcegIX4YXTLb+Cwc0P/HNhndAhoGw9wbMQRLrE=;
        b=dOcBD3GNeOP1kGZB6zAL4gokQ99ShXgXLAlRPfi/iF5kOebogfNqTP+XWFfUuk2n4c
         QM549E0FGMCIwIn9rnx7o/W89AyCrrJOIqrRwPPzX8k3Mvv8AxJT9GolGJq6UpE8RXSK
         lOlqqVB9nDuombLjh3SJRQJHm0KxQ0ExEl1pIcIAetsFK7/coZBUUgcHubHcP0JObQJU
         UyB27wXM6aJOaRJiRTc2WEIC0JmGFG0iahGtyEfONP9ONgDjQiCe4wM6oWIu329jo5ya
         ZOHzRS2/4nn6RIv3J3vr4Bdzw6AGtiVcZznS35cNrpnf42Iqbg5qnQOiNmKzX0lkRr7x
         zpdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796767882; x=1797372682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=MiLyrF8p1wA92I50DV132PbEwL7UbU+yBazZ39YVeb9wID6aQA55GpImcEOitQdEVK
         BzYbco4HLdBkteFAzARWhVPGgBWqOpCmRDqNKd3NZ1HcQWeqyWW9XsxgOLU/LYG+OZiw
         P3NOxe3UZ1a15pHSokOMO//afeDja52XkiVKrM5JFFEByjoR1YUO+ZePhNwMfW1KAabE
         vu5/XFcNdq1rGrLucH5Ixr2eMM8xBa0G81inzx1M/gu9p5tG1aMjHuNL8CSIpP2gy8XZ
         9lc+jLW8+FrrczOLWuTXJl37uF29kM02r4ZX3a/BOemGHUGSmJraZ5N8KeBsTjir3SPd
         BlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767882; x=1797372682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCJo2sUWENCYiWYDHolKs1gIVBjTpgl+pHhRKdOXVQ8=;
        b=Lqag4eabfLzrK05mNmWxz0tIdEsvx3YC1K0cwCU30/N5iNs60qGAUSfrajEcEAGtAn
         n7EseHNsEs+naxFH8V6VUf9Y8+el8SoEinhULqu0JgyGiJwEEXmvpDRO7BUB/EiMB5Tj
         eEvHxTaqdKCVpeB3BOmJgyUX2O3JyVH1K9jrRhB3ZTgrdZrC7E7xU9m9c+S8b44a5xBp
         evtyn9S+CnadsYlJe+rxK5FyrnX+hQnOif5cnRqKIpNQ+RPV+50t7SonM6533HVtMw4A
         zJhq5IuIUFTLW7gehG2eLEO5mU2GId+qrv2Tnb/1Vdh5wnUydvpqA9mqpOR+5ag74axE
         K+CQ==
X-Forwarded-Encrypted: i=1; AL+hErGHcgGxPSZEoE4n/LnaBlXFGWJzOPnCnzAMNlvWkZICnpA4FnbnQFlYts7peSGFY5nKoR5ljxGoxm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNGjMVtqS/z64SVFTlHEaeQ/j88a9WX1j1sHFTKGksltChhYLf
	U/ZO4mQaQdUEMXK4FOhGrV4BOWqS7dTq/c3TWd2YtPntSKGy2X2j2ibafGNmHD++aDzyM+infB0
	wk/qXkB28HWhmAIfSZ90VLMGdPjOALyw=
X-Gm-Gg: AZFdTZecJ0LuGAusIJYvh4YugSzDzYLihqlNWMEdKC5IGQvZ8sdBeQxOv0Zc8oyIOFC
	AEA94r5cup6RRea6+2q+3jogE8+pye8B/num6TvV5KNXguxWEAKR1jz90UibwWeunydYR8VDfct
	5F+A0P9bS7TXppxloQonRsjTbHIGOjeahrsqXwc69vNurQTS4SLUrGcJZqYM+REoyYBBgU12F98
	Wukui/twO5mj90OUfBboJsvKozWLWviPH01zKCN9EOlCbtYyMeCVdVZ3TcDZFxxuAm7sDWzbizp
	dgTjBYGODFSz/8hv2+J8tQGAtRpsy+r3wvI0nu6g0f9TC8SlX0j6zK1pnZ/vV+6ZpHymRoy/6xU
	J0YGk/hlaJRws40x5LyW9evEAtZxUmtIxn4BK/A==
X-Received: by 2002:a05:6214:400c:b0:921:d9d3:8136 with SMTP id
 6a1803df08f44-923c3710612mr8327186d6.44.1796767881459; Tue, 08 Dec 2026
 14:11:21 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203021005.1106826-1-svv@google.com> <20261203021005.1106826-2-svv@google.com>
In-Reply-To: <20261203021005.1106826-2-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Tue, 8 Dec 2026 14:11:09 -0800
X-Gm-Features: Aa3M54pXHeZf_pNzNN6OgLV5Gx1k_Qh2e4Qjh7a7e-cezrZw8c5OUp1XWe6-4u8
Message-ID: <CANRwn3RsJ8OiRFCUm8ZEOXhiU5WhNfG_b2Cjt8rLG0S500bzuQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] Input: add ABS_TWIST event code
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Peter Hutterer <peter.hutterer@who-t.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:10=E2=80=AFPM Siarhei Vishniakou <svv@google.com> =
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
> matching HID_DG_TWIST, non-negative or signed ranges (with optional
> units/radian resolution for full-revolution devices and required
> units/radian resolution for devices with a restricted angular range).
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> ---
> Changes since v2:
> - Clarified event-codes.rst on how to handle restricted angular ranges
>   (Jason), and noted that asymmetric ranges are acceptable.
> - Updated commit message to match the clarified documentation.
> - Kept Peter Hutterer's Acked-by from v2.
>

This updated definition seems reasonable:

Acked-by: Jason Gerecke <jason.gerecke@wacom.com>

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

> Changes since v1:
> - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst
>   (Dmitry).
> - Expanded event-codes.rst documentation with precise value semantics:
>   clockwise-increasing direction viewed down the barrel toward the
>   surface, 0 aligned toward the top (-Y, north) of the surface,
>   non-negative [0, 360) and signed [-180, 180) ranges, wraparound
>   behavior, and distinction from ABS_MT_ORIENTATION (Dmitry).
>
>  Documentation/input/event-codes.rst    | 26 ++++++++++++++++++++++++++
>  drivers/hid/hid-debug.c                |  1 +
>  include/uapi/linux/input-event-codes.h |  1 +
>  3 files changed, 28 insertions(+)
>
> diff --git a/Documentation/input/event-codes.rst b/Documentation/input/ev=
ent-codes.rst
> index 77a6c9b3956d..478a38ca7c4b 100644
> --- a/Documentation/input/event-codes.rst
> +++ b/Documentation/input/event-codes.rst
> @@ -247,6 +247,32 @@ A few EV_ABS codes have special meanings:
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
> +  - The [minimum, maximum] range in struct input_absinfo may be non-nega=
tive or
> +    signed (symmetry around the neutral 0 position is not required). If
> +    resolution is non-zero, it is specified in units/radian.
> +  - For devices supporting a full revolution, the [minimum, maximum] ran=
ge
> +    spans one full revolution (typically covering [0, 360) degrees for
> +    non-negative ranges or [-180, 180) degrees for signed ranges). Resol=
ution
> +    is optional: drivers should set it in units/radian when known, or le=
ave it
> +    as 0, in which case userspace may assume the full [minimum, maximum]=
 range
> +    represents one full revolution.
> +  - For devices supporting only a restricted angular range, the
> +    [minimum, maximum] range covers the supported subset of angles. Reso=
lution
> +    is required: drivers must set a non-zero resolution in units/radian =
so
> +    userspace can convert reported values into physical angles.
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
