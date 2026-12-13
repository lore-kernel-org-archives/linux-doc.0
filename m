Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166748;
	b=wlarsBCJ16VPrsorrmEkkLrYSgzdcbhwDPtsaxSVS4Unxy46ihjccdlpBpAgkrdifKwX
	 PytQ39fgnReU5tXjC/cpVi6KhsFTLR8DHpqnz7e7DliCAirTKp7AyNoUW17eXVfv2o+kH
	 pgAXoF1X7DWVPqRC9aUnBgXLPZNJxEh2yp+IZKGeamcxOaWPgoP3sMd6g308BjZWXT23K
	 Tmfdc6e0Ykdy2bTm3hFL70lXGPjYhXhn999+/l87T259+PrgqOWj8poOpk37CUKz/kpES
	 r+EsEaeozcmcSq1fFUGnno3m4ch2xu0JX0eg5pU+hxOrUfNgkwiGyeetEJjzoQ4slwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
	b=tKrPAe6JD+gBMo6yMrI1BFrFja0Plq8mZJ+5ssCiY+AuzACO5zT4jR35OFPMrFlJAKAX
	 ZEds5yQAkh0hND3EUqY9oyNhoLr/fFj9IARtwhg+5lj2Pz7VsaetRyJ8gamsMrSx65ejJ
	 N8X0GsGiz3kT6ugjfA796EpNhG0dBXWczPCPySig7NY8uyCsijX9rYvMLwJGu8/ZcH7Yx
	 ttIqNmOuMiW3TuESWhzbJojEqwE+98Nm+pXxy/X4pPxmWVFkNxagmMVxjNt96m/Yrgkn1
	 98Uu6rwmVn1WgkitBDx5uCGgL2GGltNkfyR5vcWbK4xi3wi0FVPcv7Wmi4QQSjQR8Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDx6Fh0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0493C606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 12:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0493C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDx6Fh0m
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-923f5ac8741so13925476d6.0
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 04:59:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166747; cv=none;
        d=google.com; s=arc-20260327;
        b=a7WJSUTxuKGjqWp945XBDdUD4P8j6QfzyXg5pvERKgQOiAacBhZzHMZZ/IFYdeBaXh
         3iyKxysHLqCCspDljVqWW2g9Il7l+3lB7uDdZs8+TE9Xt62QdLXlUsu3szV9dfHeNavi
         LJz8l32Iyx5KsgVsVERKMrVuJnYVV7I9yilbl/MxjWt3A8LVbnmj2hQYUUmkUOgp3Ko4
         nMzwTG9Qs/U4bm5TIKvvvecOHt2reN3q/wuVcC+hWZxV4gTz73HIKUamx2Dt2g64aEu1
         yQ2GgT2V3bDr8OZPH4Prs+tgxskstzU6kCu4wtE5TgTFaivDLNEJiCnGiua5/pviVZxw
         IgQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        fh=skvm86KZP2HsT8/xj7yg9G21UgM4I9MGLX6r0+guqow=;
        b=Vdh7bii7BXFqHUMShzLMQ17cOP++tgSF57/pOqoQtOnzxZ/LCqvMy79elEgHmZsUy1
         KTdgG1kc3lQb/igbq/OCeaNhrN8Wr1RHUL+i7CAetCFNpnlLcaQsDqXoDOkx3QamFKBK
         KW7PbhbayfW45VG/8pn+0mfysXYt+PPs58p33pUSB8+aTazXrWeHwUMjbEIkFmzsS3C7
         xZgRw0hX1Xbg9KoSckq1/kdqX5qDXio9jOdoJ8u7GbtHt1kcwNsWA6Fxz6KclKk73v0T
         DAKGH3h2bVow+24vPvVgJlr8/UNZMU7gW9MdBvVJrRRS+g5REpoSJO/63VoKEwrNRGVL
         9ElA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166747; x=1797771547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        b=dDx6Fh0m0ptmkmimNe2MR8CuVflyCPtT0YUxV//LUOeP6q5/Wt0x7Nrx28dCXDoPtB
         HFb1oUilcvnJHBQWECRcjgnPDVfLMj66PqUsLsQXSZj0cmLygEx+3jCMtDeKtWYb/xqE
         YvyIQvyn2gsrz1xAl13orQ5Y4yAPQtpWsGwJ/DYGsiQT0iD/5zdV1523Y/+jqZ0XC2KC
         1TKpKdCpJGjtfLmhT05dzaYEfI+qanRCGXX/1y23zwsZg7gWs1OQzEZ5xuCp2qE+rJ3B
         wdr2AQc2lKOA30dfq1Pg5QBUASk5z1sZb+unRfCzlop1jVx3SiwQ6T88mZyppVnZdYAT
         wnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166747; x=1797771547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        b=mL55ZiZzEZdqkL+yYGErpMXL9fBP0NTB+zHf0Cc+ZsJ3T+SnVYHhYpB/AZSyueQloY
         Y3KrFv/ZED1SLhhIZRyW3suPuU/XI9wrLMavlUyoylHp6/jSGGWzPgf8uRnVhsN7Lc3x
         XWA4j1XILvDpGJRODYCK9F8M5kT/7hg9YqU7Gy9vdup0Jwa61/bBH20Efo2fpd5Al+/O
         wPNI7mj5nzutFZkt/U9iqgGcXKDfLvx4CR0N6PrLlMWIvzioD1o0eASJNhdgyJkLrj7u
         z/zO+QWvYlUw+qxHhEzDaGhtHRDiDo7hqJzxT1aJQkfvuS/KGfjXvY2FdSOPoxGU9ovB
         +hAA==
X-Forwarded-Encrypted: i=1; AL+hErHsqW67CYn1dh9F4J/+2zTACPh3pu6dbN8renXs9RLdpzk6WGVW0vtJVUf3BleEr+5VNzjK58U++aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m9xYurehh73PBYz8v6bYIi6AaJAwsyjKP/MuOrhBU9NhfoAIE
	jcsl1K8IuD/avZS21QdpYnnkVoEjZfZS4R8i7jPMY3eFd1tOztpUvp8mJAKcUPHbNPpFJccBUpL
	PdBdFNl1epV3T2hMt9dtop4Z3s73NOh4=
X-Gm-Gg: AZFdTZemSeOjnhAsYMjHJ4tE/OOo6z3w95MPAu2mOu1mTB4o83YD1ByfYEODokI9qHE
	EmmpDKgfs6uHILWseEzyu3fySLKc6W/arspaM/nDsHCFt4b4F+jR5Oh+Ge5wYPFaLTKv4Rs8GS0
	FSeNDdAQxJUJcPNH6MmrAElFAQLQJNCSOBCuk/8XVQOq+eV6kxTEmpX6X8fAfUbm/IKDeaQ/l3R
	YnY3V07NyFkHCvAY2JjV1OkTOD62+jKhy/SV+P7kTc5wI7S6sDmgJkoS7omdzjKg5DYhTmy+SrS
	Cp2ePWV0i04dFInkwdFwfzUFJhLAEAJoIuFHvaEhllfFs9V9NIjJZzKRbuqx/Uuwp1Hm60RAgn+
	Nh6zz11OedRyhWcWBE9aui+Yyss3YueVeDVucoYhw7EXhSD4Ncto6
X-Received: by 2002:a05:622a:14cd:b0:55b:a8ca:b468 with SMTP id
 d75a77b69052e-55ea9dfbe7amr74623581cf.52.1797166746986; Sun, 13 Dec 2026
 04:59:06 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
In-Reply-To: <ax6LQPkMqt4zK7uH@qby-laptop>
From: =?UTF-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Date: Sun, 13 Dec 2026 20:58:56 +0800
X-Gm-Features: Aa3M54oLsM9VuILmyUmdc4VmYI-oz7GeXGv6WSWKqld42QVv-JPOqsBbQOkMack
Message-ID: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mingyou,

Thanks for the review. I've seen others contribute without using their
real names, and "tsubaki39" is what I go by publicly. Does that work,
or would you still prefer a real name in v2?

Mingyou Chen <qby140326@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=
=97=A5=E5=91=A8=E6=97=A5 20:14=E5=86=99=E9=81=93=EF=BC=9A
>
> On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> > From: tsubaki39 <tsubakui39@gmail.com>
> >
> > On some laptops exposing the Bitland MIFS control GUID, such as the
> > TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
> > implemented and WMAA returns the 32-byte request buffer untouched.
> > Because bitland-mifs-wmi registers a platform_profile handler anyway,
> > reading the profile returns -EIO and gets in the way of another driver
> > providing platform profiles.
> >
> > Factor out bitland_mifs_wmi_invoke() and check at probe time whether
> > GET 0x0800 is echoed back verbatim. If so, skip registering the
> > platform_profile device and AC notifier, and guard the profile
> > notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
> > bitland_notifier_callback() for events it does not handle.
> >
> > Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> > ---
> >  drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++--=
--------
> >  1 file changed, 72 insertions(+), 30 deletions(-)
> >
> > diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform=
/x86/bitland-mifs-wmi.c
> > index e0f7911faad..a7d79925741 100644
> > --- a/drivers/platform/x86/bitland-mifs-wmi.c
> > +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> > @@ -10,6 +10,7 @@
> >  #include <linux/acpi.h>
> >  #include <linux/array_size.h>
> >  #include <linux/bits.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/container_of.h>
> >  #include <linux/dev_printk.h>
> >  #include <linux/dmi.h>
> > @@ -24,10 +25,12 @@
> >  #include <linux/kernel.h>
> >  #include <linux/leds.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/notifier.h>
> >  #include <linux/platform_profile.h>
> >  #include <linux/pm.h>
> >  #include <linux/power_supply.h>
> > +#include <linux/slab.h>
> >  #include <linux/stddef.h>
> >  #include <linux/string.h>
> >  #include <linux/sysfs.h>
> > @@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
> >       bool profile_saved;
> >  };
> >
> > +static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> > +                                const struct bitland_mifs_input *input=
,
> > +                                struct wmi_buffer *out)
> > +{
> > +     struct wmi_buffer in_buf =3D { .length =3D sizeof(*input), .data =
=3D (void *)input };
> > +
> > +     guard(mutex)(&data->lock);
> > +     return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
> > +                                 sizeof(union bitland_mifs_output_buf)=
);
> > +}
> > +
> >  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
> >                                const struct bitland_mifs_input *input,
> >                                struct bitland_mifs_output_head_rc *outp=
ut)
> >  {
> > -     struct wmi_buffer in_buf =3D { .length =3D sizeof(*input), .data =
=3D (void *)input };
> > -     struct wmi_buffer out_buf =3D { 0 };
> > +     struct wmi_buffer out_buf;
> >       const u8 *payload_data;
> >       __le16 return_code;
> >       __le16 function;
> >       int ret;
> >
> > -     guard(mutex)(&data->lock);
> > -
> > -     ret =3D wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
> > -                                sizeof(union bitland_mifs_output_buf))=
;
> > +     ret =3D bitland_mifs_wmi_invoke(data, input, &out_buf);
> >       if (ret)
> >               return ret;
> >
> > @@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mi=
fs_wmi_data *data,
> >       return 0;
> >  }
> >
> > +/* Some firmware leaves the request buffer unchanged for unsupported q=
ueries. */
> > +static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *da=
ta,
> > +                                   enum bitland_mifs_function function=
)
> > +{
> > +     struct bitland_mifs_input input =3D {
> > +             .operation =3D cpu_to_le16(WMI_METHOD_GET),
> > +             .function =3D cpu_to_le16(function),
> > +     };
> > +     struct wmi_buffer out;
> > +
> > +     if (bitland_mifs_wmi_invoke(data, &input, &out))
> > +             return false;
> > +
> > +     void *reply __free(kfree) =3D out.data;
> > +
> > +     return out.length =3D=3D sizeof(input) && !memcmp(reply, &input, =
sizeof(input));
> > +}
> > +
> >  static int laptop_profile_get(struct device *dev,
> >                             enum platform_profile_option *profile)
> >  {
> > @@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notif=
ier_block *nb,
> >               brightness =3D data;
> >               led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_=
led,
> >                                                         *brightness);
> > -             break;
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_PLATFORM_PROFILE:
> > +             if (!data_ctx->pp_dev)
> > +                     return NOTIFY_DONE;
> > +
> >               platform_profile_notify(data_ctx->pp_dev);
> > -             break;
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> > -             if (data_ctx->pp_dev)
> > -                     platform_profile_cycle();
> > -             break;
> > +             if (!data_ctx->pp_dev)
> > +                     return NOTIFY_DONE;
> > +
> > +             platform_profile_cycle();
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_HWMON:
> >               fan_info =3D data;
> >
> >               hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> >                                  hwmon_fan_input, fan_info->channel);
> > -             break;
> > +             return NOTIFY_OK;
> > +     default:
> > +             return NOTIFY_DONE;
> >       }
> > +}
> > +
> > +static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data =
*data)
> > +{
> > +     struct device *dev =3D &data->wdev->dev;
> > +     int ret;
> > +
> > +     if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
> > +             return 0;
> > +
> > +     data->pp_dev =3D devm_platform_profile_register(dev, DRV_NAME, da=
ta, &laptop_profile_ops);
> > +     if (IS_ERR(data->pp_dev))
> > +             return PTR_ERR(data->pp_dev);
> > +
> > +     if (!bitland_has_battery_entries(data->quirks))
> > +             return 0;
> >
> > -     return NOTIFY_OK;
> > +     data->ac_notifier.notifier_call =3D bitland_ac_notify;
> > +     ret =3D register_acpi_notifier(&data->ac_notifier);
> > +     if (ret)
> > +             return ret;
> > +
> > +     return devm_add_action_or_reset(dev, bitland_ac_notifier_unregist=
er, &data->ac_notifier);
> >  }
> >
> >  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void =
*context)
> > @@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_devi=
ce *wdev, const void *context)
> >       }
> >
> >       /* Register platform profile */
> > -     drv_data->pp_dev =3D devm_platform_profile_register(&wdev->dev, D=
RV_NAME, drv_data,
> > -                                                       &laptop_profile=
_ops);
> > -     if (IS_ERR(drv_data->pp_dev))
> > -             return PTR_ERR(drv_data->pp_dev);
> > -
> > -     if (bitland_has_battery_entries(drv_data->quirks)) {
> > -             drv_data->ac_notifier.notifier_call =3D bitland_ac_notify=
;
> > -             ret =3D register_acpi_notifier(&drv_data->ac_notifier);
> > -             if (ret)
> > -                     return ret;
> > -
> > -             ret =3D devm_add_action_or_reset(&wdev->dev,
> > -                                            bitland_ac_notifier_unregi=
ster,
> > -                                            &drv_data->ac_notifier);
> > -             if (ret)
> > -                     return ret;
> > -     }
> > +     ret =3D bitland_mifs_register_profile(drv_data);
> > +     if (ret)
> > +             return ret;
> >
> >       /* Register hwmon */
> >       drv_data->hwmon_dev =3D devm_hwmon_device_register_with_info(&wde=
v->dev,
> >
> > --
> > 2.56.1
> >
> >
> Hi, the code looks good overall.
> Just one problem: Please use your known identity for your contribution
> https://docs.kernel.org/process/submitting-patches.html#sign-your-work-th=
e-developer-s-certificate-of-origin
>
> With that updated in v2, feel free to include the tag:
>
> Reviewed-by: Mingyou Chen <qby140326@gmail.com>
