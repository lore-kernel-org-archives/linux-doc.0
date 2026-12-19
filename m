Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689425;
	b=vhQn7SlmFCYI3qYGHDgvR4I1ZE/uGCVGI9X3d8TfpLaa1BQ6WiamPtzDoNV2h5Nh8xNO
	 mSNBXDAB8qIkEHHrHfEr09EbY64fzEk680mfoNWps5KS26Xm3iEJf9bNqCtiLWZL8MUot
	 x/e5H2FE3L00Z/N5S3uuZ23L2rP00NPVl8LJ7Yb6NRUxMxiH9VhcQBI2Y0QVaLojLXbI6
	 zN/wCbxXBfzbvPaqcmRB73gGeTgjNdX1ELhUgpIY+xVO8n0pnOpan2ZawSB9gorM4MvE9
	 s2Ua/53akkTh/aJm0WWaCTQj87vCnVCuoJCbtGcVF26qmLCLfnOR7CwNwRzc+2TqqYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
	b=0wVgK00/IBOLMWO+LZ1tSpC5w/323yTFJ9AheHpmxH9/01AMa8rq7WPgIpjW8BpBuP1f
	 JPGOi724OquyWPYJ88FnP2VROS3+f+nhNKW/ROx7eJLr5a/qDbW6MNC1qWQGcqukSGd9m
	 Q+5S9217SUDD3RwoCdSO8oj+nfbjnjVZLgar1Ls8NF6Y4zoey5nSK+9koFjs27L2EnmVy
	 bUEvX5B/Ly8Y5TcPEVNRjP7qY1FyR16Tq5U+r5r0/mBTfu/V8B2Q4Fs/n8fvJN9iI6pNL
	 MdNTCkqXja9M2XVudPAUA8GINZHtU+0NV1xlZ81Gdk/t5VGSCAPt0conQhcoDE7PfmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C31606A333
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 14:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrLmjrHh
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so89910e87.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 06:10:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689423; cv=none;
        d=google.com; s=arc-20260327;
        b=f2j0rBOI9HPyeY1ba+7y+8RbC2PdENOOs5037VhPqK4/ofFBKAxm+K35j68mwGqeTi
         Yzq5g6FweN0/K5Ha2WlJoVBi+Femdt7RcvYpD2fazCKv3sEWwQ/WJPRDLi/8iqs+s/30
         dJxCK2RC9hsh7UAMTrp9v22BeQZlBwyKMtzIOVx7lHvdbd2xT+vXmbN17hlBUl5a26mv
         6AZ7q1pcq6nBHNEKi/l7r+LegNRFTFFi9PpmIYx8wk98G85ON0xDVUzs5vHH9D34C4aR
         /bMd6LOd/hEX4sI0lIrq3AQ3mXhgzvbu2RTKeDsInZr6JXh9X18rjHhcjX4HgWThLG5u
         GvUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        fh=p5E/6PJDYx06+rCsuRWaESkzWCqqCkFQRL/miU1jcUg=;
        b=mACSI60EnIwg2j0WcJAfn/L3nYjFYia7S6ysRXdAMSJAjd4mPY5vZ9t3sr8D4AMvF1
         eqMBpSzpZdBIpyQN6Vx4LqLLF0LAIBN4eFicfsD+jUvfguDGmYt1GAxlWi8v276Ts3QX
         PWxl5Tiep+eMTn/FlIFqWm7/k26zvoP/Zqj5o/PcnjBIwnkpKG5NqMIeHwjwgrIx9rGy
         ybB47JgTB2Gq6ySoDHYojqBcr792csma9DsNn1LGzEnMEmt5SA0CH95OIBZknucBWwgR
         yW1jxqxsZSn6IH4BqIbGa+l+rSyQ5MakDw0tV9ZuIhdtX0yofsVTcnkt13VNuirk6EOL
         vPJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689423; x=1798294223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=BrLmjrHhB80/JiutDg+ZdrvZSJOz0QwihqL12L8YeYZCRuRtNP8iYMCYPDbcHc7fNt
         KxJ4RvZWcUWKgIvnk59nF67PTQXph5GVZlH8MRiagKhGnZjEeKMVMUWutHQJ5WzD07QB
         UvhHWWpxdPazl1ukL1EsY4l5hajulOj7aRORDKBJ9DBfLapHAwIWwvKmCe1tb0or02s5
         IM2f05vK2aMf1wBbaeYaX5v3z+NVBN/cxprb3CNUF0cxE9nPcsFvL8OBHZMiZ8ZeImzP
         Tgxg7gSE9QS4fCR2khkaVBp+Bam+90tyY1RG6U1Wl92kSm2fw23kti/VafUD+hY6a3lc
         XbHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689423; x=1798294223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=WP3nAf01PmC9q5/vxm9GwwQvI8QI1ew7AO6TXDfxUgGV4obr56fFtye+R0su9RPgB+
         cugTeNEaxhprrrr29t/9WO2JgFD4rovJAOpeAGXk7AV1yamYycEeLN9OxxY369WfQ05v
         ka0WMEZX6u5lR8riuAlrLIuneRsWAP6lOa7XGrKlD7fN/xg9CCBlfbKChFbFdqLBvPga
         +bFxDeqyOPt0HvlaaSKFaMw2+9FIfy7zhtrD10WNw09qATG7XwNuMLMwDo14Q8MOxZAb
         4eifmD7GZjdjcecSVY562SfLFPh7MD4+TFz0x6JkvkSMmrOeMBDEMMfHItQwkuFA1dIl
         OE3A==
X-Forwarded-Encrypted: i=1; AL+hErEkxNjFjrx5EDXE3aCiI42fWDlCNyRJ0RoQfWgsx1r9eLKI151JkqjiJnbhXV84BJhgYMbedjTA+HQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm9kamIqSwwxHKTWyj1H9uYqPNLXQRv5th+pqs4TlDJQTiOAKz
	FvRnIfeIGPBfAa3GkbwbmaKTt0AN5xLPhBpcJINAcxKVMi4LWKFPsEiGxsjpaG2XYlHtj+ZReCa
	4uVNUN86MhmmxpF3Hq2FAkBfy+t7jC/A=
X-Gm-Gg: AZFdTZe+YAFxqbA8brJlWefoao59HvceLdZtDZCSotc71idMRfemL+DdUJ5ahaC63a4
	h5RIobzl1f7UaAEbP+EeAWBn0XmS3A5vJH/A05dGAfKNN8lqbvSZQtxIlQGc14/gfFHHKqhC1uI
	WpVhhhmM7mHJT+CorswL+sxjrK8/g2/YBCdhHQDEZThlbw8ILPhc2phHts8FXXFO3L1ZAZ8h1HU
	goYf2xsQ+ZeaeNBeiFZ7Le1ByBnneNOWrmFXA2M1lWbj+W34vbjvWHfOBLZNYNJYfw2I6PqMvOh
	jdpaOaeNjNez+ukKFu9Sy/vqq0SQv9vDoA+gliMzGzc3juE52WDNmItEWbU213pIaFKNdlk9ov0
	Y1memUvGWmM4GTh9vLQdYH3dvcXB2/gIwNXgwhsFAFEu0reWM9+ADP9jEoHvNSAU9+AiOIdN2Iy
	0nh/0AeCDUY8jtScm/yFC8tgseGF9UbmYfpZFCnjW2ECjPC18sct1+NOjkSkjOpecouZl0sX52o
	davONgZoLJ5JUBjSWHxsAPvOoTxk2YnmzYNmyVpLiNsPCZaDZVEdNGrN4EZL1tZXbTWR0fregq8
	s8WCr/DybErEPl7RQUw0EtzOVH7dy/pI51Uv8wjf
X-Received: by 2002:a05:6512:6d1:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c580aaa3famr400657e87.4.1797689423110; Sat, 19 Dec 2026
 06:10:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
In-Reply-To: <20261219143723.1b5d49f6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 15:10:11 +0100
X-Gm-Features: Aa3M54pOaZKQtMqxlMf5XmjCNnfmoC3JgOkhpCdgMAzdKf-3r_Yd2U0gdQo78t4
Message-ID: <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:37=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Why are you replying today to a patch wrote back in May? You should proba=
bly
> just send this as a separate patch mentioning the previous commit.

Because I didn't know if the change here was intentional or not, so I
replied here and if it was an intentional change, then the patch
wouldn't matter (which is also why I marked it as RFC).

> Please ask it to generate a spartan concise description... Otherwise
> I'll need to ask my LLM to read it ;-)

We can definitely move the alternatives out below the `---` line, but
to clarify: I wanted to keep them in the email at least because it is
a bit subtle why the others do not work (it actually picked one of the
others first which didn't work well in certain cases; e.g. the other
renderers).

> Otherwise, adding a reference for each maintainer's entry makes sense to
> me. It used to be like that, so if this is now broken, it is likely a
> regression, so a fixes tag may make sense.

Since it seems it wasn't intentional, then indeed:

Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascript=
")

I guess Cc: stable doesn't matter much since probably there aren't
links out there to the anchors of stable docs, but up to you of
course.

Thanks!

Cheers,
Miguel
