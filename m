Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912418;
	b=Qz2tUmGtB1okdHYBwipll4MzGt7vZllw/yNGQG27U91eg/UtR3JS/8oDdUkNMVJ56MAm
	 HOKroC6ahUlEBXoME5Oz/4eQRGTAIc3f4/qd0HfqFVLXRDxBLA4WxdjYd6k/QraqBw58w
	 ++gy8bFQ6IrLapL/Dk0q1yUpHiDZyGqxptwHrSjid+aKoj7wzXL1YiiFWjbWviXk+MgZR
	 jTlk5p9A17D6dxLWPUhYGpvc87DREZ9zL2gMn0LQT+kSi9DQw2D7FHn7nhckE7bT3eMl6
	 GT9zPAl5m9d7+JyivP8vsJIuhp9/wiJU1fIfuRn87RNeG+L2sP5N1gnE0KQnzYGArVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912418;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
	b=x+nIUmrQPc8sdjA5chGR6nWO8AWsyR7Gn+pXKgaTvCCn5J6AjTjI73JdTl3qyCVvhvzB
	 qfIxUhtSuratOHosZaBzmfteAXYGm2pA3l/+byHu0Mnm2Yt+CPeSDLptC7mbbOiq21fAN
	 YCE3wkRJsCSFgNGo9G7BzdhMFqNYKVGwMZwziT8O/dCmcIcnqz2YQMxQK/JNqrsl/UejQ
	 MFIw3f5QFvknP0hDgZpJvqjCKIy+6hW7SCievgInlwgRscFctsYVjWSm+V0ukRHPbUhcS
	 rTN/ZMi16eGn2wt8ZYG620qMuH26SmqoGMUt/H+e81mwCeh5PNpYV07o8H62SOi3fgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBFC606A329
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBFC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4877837890fso1157669fac.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:20:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912416; x=1797517216;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
        b=IiZfVZKbAdTrEx+UEjJZL0tAqgveNC1TdvWgYlMokW3gTTYOPWSDb4+UpFJ95wd29x
         /Le8XMo0nDs5od7XYw0Py/M46IXoxyl/C4+o/B+5srg7BGMUW/L9ZVr3VcOcoBjDC2Fg
         7KORBdXJSx4TBK06Va59OU23uZlua+Iulo7wQByg4nFDgjmankJmtZgVnpkAGU6snVj7
         p7FhBeNGpj6XUy8leJW/H8lSwPK8WjfS3HAx52rA4az0Dfx00bhr0/R6tzkQI/dATBqT
         9Ae1DxT0ZrEFVDhIpq0klq61Rmmz3xw0X0OzDmcguGST1pJnPJ7Pr9sDcpni3c8yFeW5
         0BSA==
X-Forwarded-Encrypted: i=1; AL+hErFFXdJkatJWtc9qg9LD1yRfnRmQngpi/Av0vzD2PcoEyYmCrdVlyLkRg8MwDaaQB3m2ld15cIJ30aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGW+MPkkRLT8zNXKKZQYF1vXscSyn6PHAlGcAoc48GzNZALNVH
	P7KHDKwHCtJuQ/VrRhyLdlda6/QY5gePUdtFqpWoPcdy/IbgdMG35y2irEIl
X-Gm-Gg: AZFdTZelirGLwjZ6BBxz6NacaSw2zpQ38Iflcah4Cher1DR1zUxt9d4CyShfcmg3yiD
	0ME6ooZeE5/TTwBkfw5gi3zynJ3huQJFautV3bP8FWl16/fhWAVSv6rJFCGwhink0xZfgJndw8W
	tyaF6hUsDE+kEUhgm16O2zccbuvBntcWJnLd6EI0NmskbA3wfwR6EZFTLQojNlvfNkbNbmd9ZGZ
	UnhdcCMwjD1dyZ3rpzl8vV995p2peHCeCYPjmVZjvzZI9omqdRnO1eR1ljv0Tbg07Z6U6/yu+O9
	LnfUDNqpznOwFHMAD97Y3WNpdsVzXqm00nwYEbvSRqlaCEK390XBRM40+4KPRBO5rZF72ayBcDB
	Tujnis5ocr/lFOhW9E+Wbt9XhDPDpK21gOXwBoAdkbRj9/MVWymk+01VGj4Tt93LqRercBDkKkb
	LXp7aH08Nw/zBDqLUg6UtU5qlFqM0/eIowZ+B6pqiypGdZUeSaBazEy3wz3inlUUMXmOH3YYki3
	eYGQf5WlWfZjzymO4YcvljEyy7vdBhqLDgbB1JknkLwzw9ar9kXpLe6K0WO6M7nTO3WXWpmE2jJ
	S/H3KqzlwcRKLWn+T32xvbF+cMpKH56JLI6ILJ32vDgHsYCRgUvSYvkW8dmE7M0CuCLCJqsRmt2
	7cWXiFOeloVrDv9GEhQ2cXSvr
X-Received: by 2002:a05:6871:10a:b0:4d3:8f03:ebf8 with SMTP id 586e51a60fabf-4f51211b32fmr4879218fac.33.1796912416221;
        Thu, 10 Dec 2026 06:20:16 -0800 (PST)
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com. [209.85.160.51])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm4225960fac.12.2026.12.10.06.20.15
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:20:15 -0800 (PST)
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4f5baa543baso1133577fac.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:20:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFASS8v+GtURKkksdZQKpbhETOmNCK2FmV7d1SINZcxwX02IBehOmcemef4RDNG/7UWz8ciN0Wg3VE=@vger.kernel.org
X-Received: by 2002:a05:6870:f614:b0:4a7:4cd1:6f37 with SMTP id
 586e51a60fabf-4f510c6d034mr4820580fac.19.1796912415708; Thu, 10 Dec 2026
 06:20:15 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-2-fourdollars@debian.org> <87se058qa7.wl-tiwai@suse.de>
In-Reply-To: <87se058qa7.wl-tiwai@suse.de>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Thu, 10 Dec 2026 22:20:03 +0800
X-Gmail-Original-Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
X-Gm-Features: Aa3M54q_hLCpmVq6WTFTGOgmFU-RyrS6f0O7yZAMwNc5ukw5YuhLawGxoTRW89Y
Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering
 and skip blocked jacks on poll
To: Takashi Iwai <tiwai@suse.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, Andrea Righi <arighi@nvidia.com>, 
	linux-sound@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:59=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Wed, 09 Dec 2026 15:34:29 +0100,
> Shih-Yuan Lee wrote:
> >
> > Fix three core HD-audio codec teardown and jack-polling races:
> >
> > 1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
> >    before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable()=
.
> >    Because __device_release_driver() drops its runtime PM reference bef=
ore
> >    invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() =
->
> >    driver->ops->suspend() concurrently with or after ->remove() frees
> >    codec->spec, causing a use-after-free.  Pin runtime PM active with
> >    pm_runtime_get_sync() across ->remove() and
> >    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
> >    case resuming re-armed it), then drop the reference with
> >    pm_runtime_put_noidle() once runtime PM is disabled.
>
> This is OK, but if we do, the coverage of the runtime PM could be
> widen.

Makes sense.  I'll split this into its own patch and widen the
pm_runtime_get_sync() / pm_runtime_put_noidle() coverage to start right
after the ext_ops check (around codec_bind_lock and the rest of the
teardown up to snd_hda_codec_cleanup_for_unbind()).

>
> > 2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs bef=
ore
> >    driver->ops->remove(), unregistering jack->input_dev while codec-pri=
vate
> >    delayed jack detection work (canceled in ->remove()) may still call
> >    snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
> >    driver->ops->remove().
>
> This looks like a wrong fix.  Conceptually, disconnecting before the
> remove is the right procedure.  The problem is rather the core jack
> layer calls input_unregister_device() that also releases the
> resources.
>
> I guess this should be changed in the core side.  e.g. take the
> refcount before calling input_unregister_device(), then
> input_put_device() at the device free callback for the jack.

Got it, I'll drop the bind.c reorder and fix this in sound/core/jack.c
instead (taking input_get_device() before input_unregister_device() in
snd_jack_dev_disconnect() and calling input_put_device() in
snd_jack_dev_free()).

>
> > 3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip ja=
ck
> >    entries with block_report set so software-managed or transitional ja=
cks
> >    are not overwritten with hardware pin sense during jackpoll_ms ticks=
 or
> >    resume.
>
> This has nothing to do with the above two?  Better split.
> Overall, there is no reason to mix all those in a single patch at all.

Right, I shouldn't have bundled them together.  Also, as the bot
pointed out, overloading block_report would break ca0132 and cm9825.
Would a separate flag in struct hda_jack_tbl (e.g. sw_managed) in its
own patch be acceptable for pins without mechanical jack sense?

Also, would you prefer the two core fixes (sound/core/jack.c and
bind.c) sent separately first, or kept at the front of v4?

Regards,
Shih-Yuan Lee
