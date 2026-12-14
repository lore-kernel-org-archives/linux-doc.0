Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260263;
	b=IttT2WDO+ircVW/WmbMhL7XDdCBcsR9ZgqEyxTihVAdgFpdIZNSmWCzIR98EKnutQJbc
	 UrbBQt9HRR7YCyL9lVBYIZLmK78X9RKzI336xlNHMDKfXWn7F/0MK1QWzhN+iwWizt8Fs
	 6SiqvArrpM3Vn7Z36H5H/uWoqmF+oUzjZdf96F7e9QH2zIVdYsljnkwKT8Prii4WRxMZB
	 E+gNYNILKAfRY6YGBNfqWjomh5BLIIps3t3G+KvnWedgwm13se3nyHt9eRudVXvnd0wgz
	 Y6gFyHMlOh1bxTouDPF9wNS2gZSHSJ4Fh3Q0dSUE3oBIWZnlY8wm4QdlSoCVVU62oRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260263;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
	b=LsOKtwo4cVR+k05y6E7F3+I9ZY/k18z5Jvr2A1Sl2imBSTkrhE0dqrZ8d8Ukb968UBq+
	 nd7zpTaQuBsJnaO7IHXs+k03vVXwnJzE1tny2WWMQ7hMJ/gjyUVhLNaV4dJfRLanQKPan
	 nyIg2r4m7d1LceEB2U/YGn2iF5WqoSLz40PmPt4t2eUEKFWbrt6M2b8PD44A654SHBl5I
	 VZjMgUIRnHwRysXOh47Nd39aH1uuzel4tscdTpmgKrRQI12dNlWcZ311M9o9bNrAOPWUO
	 wO5Utz5Xj8GBWGHXThh3iD6WFheYgQEAAfda06ufW1znkmXhtv49XheAvHEb95p5PhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R90yGov7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A1iDbrOH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B676606A329
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B676606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R90yGov7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A1iDbrOH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
	b=R90yGov7mULc2H/71W0De5WikG4WhQkGrkiaQp1WNPsgxUR4An4ym/Shz1Zkv3alzqgDSz
	2fWIqKFcbl8qW+bYasGQ4Vxuiqn5Xq6vX8bQvILa3pbc8a8UClU3A6vPJTZ38DER20gpxW
	slTXm4JChSKNPbAnWZOC1El707ssvBc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-671-QaqAw4N8MLGmOhRN_TnJkQ-1; Mon, 14 Dec 2026 14:57:39 +0000
X-MC-Unique: QaqAw4N8MLGmOhRN_TnJkQ-1
X-Mimecast-MFC-AGG-ID: QaqAw4N8MLGmOhRN_TnJkQ_1797260258
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso1876529f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797260258; x=1797865058; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
        b=A1iDbrOHRlgEBme5fX6hyF2auUNFwrK/5AZRrkh+tzBT1RXoaLZGD8wTxU2si+EnoC
         CdnHf0lL1bE3/SwQLP96Z/eYeVFexF0TxXWzwBiFciL2Y3V8Qy8Pk+3Upw1lPFM5bTjX
         cbWFQEejK5FGad8dBb8hsFkpKz0MBz3/U4jplQ/s+WBr4PtHGtOQUslqgEoN8Y7mO3Lo
         fAiHc9iNzyBmcxDNHhvFPlamg49UKWbqpHmU+g26Cjz6D2obMnNpRMJ1kl6Tvifz6gD+
         6FVu95Q9Gij3ClSxOl4Sf+YLBumj3mH+DDPS/LIdsS+VtMpHUvTRl+WPDJDqa07/lMX2
         tS6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260258; x=1797865058;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0KdWkCKAHsD3Jl/E3pZcCs2kzKY7jSd1JSfefKm0MX4=;
        b=f3KY9sZ9RC+ax+wN0CtRUk9h0F5+7s19fpY1XgZjTfr7KwDt0cDEIVzgPH4OaCuzQ+
         G3NKTfO38KlGkZCtUHOhTWiYlVPQXw4gylHHLDyHqzVvDNSAscy/3nlHUsIO1Fp20Dy1
         CH6uuQVQxiHUwCa8pVxNtDC/QYM7w9ybq9LptSPIW1W7XPd6nfjO4Pu1e5ESb/a1o2Bw
         vCbVJILKN83rfz/03xNoB+uqFVRrNIHWe4HzmwFJnYVlyzNEM7WULQ0A8Dn4Lbbf9sKO
         qDeImWNmy/dhJBh3+5zG1QhFV+yScUgq+WC7Rvk1IbDkrvMLFH8EGmPNvX6vvivLf451
         eWCg==
X-Forwarded-Encrypted: i=1; AL+hErFtUiw4h6iBXMvy/nf3WWyvfGoOSqObaHBA+SXVDojUILoOXOvaPQVRKjphCJdk3G9ju2tApDI4XfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGueac9cEhyBik8/fj2rUZFcFH/+PQ8KgONFPBxGUs5UmnLn/WN
	xRpJbyW7RN01ONXodRfV5IE6DiuXSlC1CZho5BPBkNeBuapbps9Yyx+Oc0U1l54KdfuapY37qjv
	LyWJ0+ng4t9LHPRJTLVIAd3JMPT2SW0M4wntTW89eiYMPUzxiX1E3M6OD0HHi9Q==
X-Gm-Gg: AZFdTZcTHIZhXMPyUKtBarsioAP5OQ4l7K6UjPf3wD6Cla6TQvLswm2u8fjw+8YZzQO
	qclDkn4mfC910aGeglWQVQUWEmjejCCf63yIgzybHI3YOKsf1UzBq5T6ojwCjJPOlmqMl/KUIQ1
	AjcTAEMHLPOZDPTrKP91anZnhTXfOrORbmRLhScDUeCbDKSFVfcQCsU5WCMBRcLAL/4bCwUVA2v
	yxI0yiF58b6X35iiKp0RxxhrbNnVYi91bQjk0CO0HUt4R9uRccHzJKZ42zYXiN6PMRqpdRB0f1/
	/2tJgThfonPlq61Ok9ZPiPXpN8KyhBiPoGtjcUU7uDjJt2Vi5gnusZJfralZgOdn8KcQlSmJIH5
	9w1Uv2FBlCU4XkgJC7Od3+g226b4e+nnnryzkjhK8zGVbqxOJaM0QqthW8cEx0exna+zA4hv0fA
	/x
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr10794520f8f.35.1797260258118;
        Mon, 14 Dec 2026 06:57:38 -0800 (PST)
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr10794480f8f.35.1797260257699;
        Mon, 14 Dec 2026 06:57:37 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm9829058f8f.13.2026.12.14.06.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:37 -0800 (PST)
Message-ID: <40dd2275548480b8ee969c0d40c0f0cf798e0e33.camel@redhat.com>
Subject: Re: [PATCH v2 3/6] rv: Show the mixed enable state of containers
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 15:57:35 +0100
In-Reply-To: <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: 
	<CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
> The enable file of a container reports 0 or 1 only currently. A
> partially enabled container is indistinguishable from a fully enabled
> one. Tracefs draws this distinction with the "X" value in
> system_enable_read().
>=20
> Turn the enabled field into enum rv_monitor_state.=C2=A0 Refresh the
> container state when a nested monitor is enabled or disabled.
>=20
> Signed-off-by: Wei Li <liwei391@huawei.com>
> ---
> =C2=A0include/linux/rv.h=C2=A0=C2=A0 | 12 ++++++++-
> =C2=A0kernel/trace/rv/rv.c | 59 +++++++++++++++++++++++++++++++++++------=
---
> =C2=A02 files changed, 59 insertions(+), 12 deletions(-)
>=20
> diff --git a/include/linux/rv.h b/include/linux/rv.h
> index 541ba404926a..37ca94d3c4a4 100644
> --- a/include/linux/rv.h
> +++ b/include/linux/rv.h
> @@ -136,10 +136,20 @@ struct rv_reactor {
> =C2=A0};
> =C2=A0#endif
> =C2=A0
> +/*
> + * Monitor state. A plain monitor is either disabled or enabled. A conta=
iner
> + * monitor tracks its children, may be mixed if only some are.

A bit clearer: "may be mixed if they have different states"

> + */
> +enum rv_monitor_state {
> +=09RV_MON_DISABLED=09=09=3D 0,
> +=09RV_MON_ENABLED=09=09=3D 1,
> +=09RV_MON_MIXED=09=09=3D 2,
> +};
> +

This is a matter of preference, but technically we don't even need to defin=
e the
values here. The compiler will assign 0,1,2 nonetheless.
I'd say, not giving explicit values might prevent the next developer (/coug=
h/,
agent) from using straight numbers.

The standard mandates the first element (disabled) is 0, but if you want to=
 be
pedantic, you can keep that one initialised to 0 since we are still using i=
t as
a boolean in some places.
(Or change these places to check for enabled !=3D DISABLED)

> =C2=A0struct rv_monitor {
> =C2=A0=09const char=09=09*name;
> =C2=A0=09const char=09=09*description;
> -=09bool=09=09=09enabled;
> +=09enum rv_monitor_state=09enabled;
> =C2=A0=09int=09=09=09(*enable)(void);
> =C2=A0=09void=09=09=09(*disable)(void);
> =C2=A0=09void=09=09=09(*reset)(void);
> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
> index 4e689d4590ae..0cb786aa2961 100644
> --- a/kernel/trace/rv/rv.c
> +++ b/kernel/trace/rv/rv.c
> @@ -235,12 +235,16 @@ bool rv_is_container_monitor(struct rv_monitor *mon=
)
> =C2=A0static ssize_t monitor_enable_read_data(struct file *filp, char __u=
ser
> *user_buf, size_t count,
> =C2=A0=09=09=09=09=09loff_t *ppos)
> =C2=A0{
> +=09const char set_to_char[3] =3D {[RV_MON_DISABLED] =3D '0',
> [RV_MON_ENABLED] =3D '1',
> +=09=09[RV_MON_MIXED] =3D 'X'};

You don't need to specify the 3.
Also, if you run this through clang_formatter you get a nicer:

=09const char set_to_char[] =3D { [RV_MON_DISABLED] =3D '0',
=09=09=09=09     [RV_MON_ENABLED] =3D '1',
=09=09=09=09     [RV_MON_MIXED] =3D 'X' };


> =C2=A0=09struct rv_monitor *mon =3D filp->private_data;
> -=09const char *buff;
> +=09char buff[2];
> =C2=A0
> -=09buff =3D mon->enabled ? "1\n" : "0\n";
> +=09guard(mutex)(&rv_interface_lock);

Sashiko pointed this out too, there's no need to hold the lock after readin=
g
mon->enabled.

Even if there's a racing change, holding the lock longer doesn't really mak=
e the
value more meaningful to userspace.

Thanks,
Gabriele

> +=09buff[0] =3D set_to_char[mon->enabled];
> +=09buff[1] =3D '\n';
> =C2=A0
> -=09return simple_read_from_buffer(user_buf, count, ppos, buff,
> strlen(buff)+1);
> +=09return simple_read_from_buffer(user_buf, count, ppos, buff,
> sizeof(buff));
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -251,7 +255,7 @@ static int __rv_disable_monitor(struct rv_monitor *mo=
n,
> bool sync)
> =C2=A0=09lockdep_assert_held(&rv_interface_lock);
> =C2=A0
> =C2=A0=09if (mon->enabled) {
> -=09=09mon->enabled =3D 0;
> +=09=09mon->enabled =3D RV_MON_DISABLED;
> =C2=A0=09=09if (mon->disable)
> =C2=A0=09=09=09mon->disable();
> =C2=A0
> @@ -269,10 +273,22 @@ static int __rv_disable_monitor(struct rv_monitor *=
mon,
> bool sync)
> =C2=A0
> =C2=A0static void rv_disable_single(struct rv_monitor *mon)
> =C2=A0{
> +=09struct rv_monitor *cntr =3D mon->parent;
> +=09struct rv_monitor *p =3D cntr;
> +
> =C2=A0=09__rv_disable_monitor(mon, true);
> +=09if (!cntr)
> +=09=09return;
> +=09cntr->enabled =3D RV_MON_DISABLED;
> +=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09if (p->parent !=3D cntr)
> +=09=09=09break;
> +=09=09if (p->enabled)
> +=09=09=09cntr->enabled =3D RV_MON_MIXED;
> +=09}
> =C2=A0}
> =C2=A0
> -static int rv_enable_single(struct rv_monitor *mon)
> +static int __rv_enable_monitor(struct rv_monitor *mon)
> =C2=A0{
> =C2=A0=09int retval;
> =C2=A0
> @@ -284,7 +300,28 @@ static int rv_enable_single(struct rv_monitor *mon)
> =C2=A0=09retval =3D mon->enable();
> =C2=A0
> =C2=A0=09if (!retval)
> -=09=09mon->enabled =3D 1;
> +=09=09mon->enabled =3D RV_MON_ENABLED;
> +
> +=09return retval;
> +}
> +
> +static int rv_enable_single(struct rv_monitor *mon)
> +{
> +=09struct rv_monitor *cntr =3D mon->parent;
> +=09struct rv_monitor *p =3D cntr;
> +=09int retval;
> +
> +=09retval =3D __rv_enable_monitor(mon);
> +
> +=09if (!retval && cntr) {
> +=09=09cntr->enabled =3D RV_MON_ENABLED;
> +=09=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +=09=09=09if (p->parent !=3D cntr)
> +=09=09=09=09break;
> +=09=09=09if (!p->enabled)
> +=09=09=09=09cntr->enabled =3D RV_MON_MIXED;
> +=09=09}
> +=09}
> =C2=A0
> =C2=A0=09return retval;
> =C2=A0}
> @@ -297,7 +334,7 @@ static int rv_update_single(struct rv_monitor *mon,
> rvmon_update_fn_t update, vo
> =C2=A0=09enabled =3D __rv_disable_monitor(mon, true);
> =C2=A0=09update(mon, data);
> =C2=A0=09if (enabled)
> -=09=09retval =3D rv_enable_single(mon);
> +=09=09retval =3D __rv_enable_monitor(mon);
> =C2=A0
> =C2=A0=09return retval;
> =C2=A0}
> @@ -314,7 +351,7 @@ static void rv_disable_container(struct rv_monitor *m=
on)
> =C2=A0=09}
> =C2=A0=09if (enabled)
> =C2=A0=09=09tracepoint_synchronize_unregister();
> -=09mon->enabled =3D 0;
> +=09mon->enabled =3D RV_MON_DISABLED;
> =C2=A0}
> =C2=A0
> =C2=A0static int rv_enable_container(struct rv_monitor *mon)
> @@ -325,12 +362,12 @@ static int rv_enable_container(struct rv_monitor *m=
on)
> =C2=A0=09list_for_each_entry_continue(p, &rv_monitors_list, list) {
> =C2=A0=09=09if (retval || p->parent !=3D mon)
> =C2=A0=09=09=09break;
> -=09=09retval =3D rv_enable_single(p);
> +=09=09retval =3D __rv_enable_monitor(p);
> =C2=A0=09}
> =C2=A0=09if (retval)
> =C2=A0=09=09rv_disable_container(mon);
> =C2=A0=09else
> -=09=09mon->enabled =3D 1;
> +=09=09mon->enabled =3D RV_MON_ENABLED;
> =C2=A0=09return retval;
> =C2=A0}
> =C2=A0
> @@ -533,7 +570,7 @@ static void *enabled_monitors_next(struct seq_file *m=
,
> void *p, loff_t *pos)
> =C2=A0=09(*pos)++;
> =C2=A0
> =C2=A0=09list_for_each_entry_continue(mon, &rv_monitors_list, list) {
> -=09=09if (mon->enabled)
> +=09=09if (mon->enabled =3D=3D RV_MON_ENABLED)
> =C2=A0=09=09=09return &mon->list;
> =C2=A0=09}
> =C2=A0
