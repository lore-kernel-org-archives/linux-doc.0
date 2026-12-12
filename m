Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087838;
	b=UaG71OetvKyOITThTnSaw73XPvrWG9bc0DvIYmJKoFiv1K/bk/iWIMhneUYXCW8gRyJE
	 gJ5seki0nvmCby6KY0wwBIkpPCTQD8Fw5O8TP5aod0Aqh8oamby3qnV/rjaug6UugDSzn
	 vU5loCOF7g8wq7XhUta60hFiseAU3Ts8xiC64VznHGPobzhSlXKnYD8GeM8AqshzMNP5a
	 0iU8cqpnif/ImpH8unXHvUnHXOhTNiCEcBXQOucDpL3tkObcKWXyRGDALyPDUKiHzjRdC
	 7niV0d7F7O61nw5WaRm0mfI2F2x9sKoGd8O5SXbFRyqq51dAyiDce9eqNJSwRbyAwKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
	b=M+3S0by/KXEAjpk/ar6h6k9L2rOv6JPgFFvao5zPyK2A46irG1OFKK1i8KPW/dhil+Vh
	 DLSIih8vmwXuxL0iHfDvoIs51DuiCj+S00KMtwuFxnViK+e+WsufuQbzlBxQRFM64i38c
	 fIcCE0wCl9EqzEYpXnKlZH6Jo4yJfSCuLXwkqCIO/V3U8ZBb34B7h0UMeP2tU3zDhYEIJ
	 2e9pVqcu5SDT5SrkV9lNQi+KxytuCCWLREriddw6frBhAYJnV3qsWVOu+O/KKxKIfA+pb
	 4Q8MKXIY0J+JorooGVN9BMXtqTubu/wGpVZP0XKDNJwBQUrQH/Kk4UTWsjDsEs+3isg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9F4606A32C
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d07494b0so16714157b3.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:03:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087837; cv=none;
        d=google.com; s=arc-20260327;
        b=LVP4A0G3TRhvWfLarSKY44tH0rtqWUmAHP8s2BHL1KTeQ9BD9cgWLlzE6JmWBcBnRH
         BGSX50MFiqzfAu8YOafe3t9V9gmqcGZPRIsRBHT/g1WVW9lHU63B21q/e6LY8KwoW+WK
         HLygC6JV9ouVaYyRzDgXhaJrgALefbXn5yslAl+80wO7fLrwdeKFonPc3B4QDVs8pdRD
         ce4bKVyTHAUwXVVXBM5+AjgPD9v3XzSMS/zkcAkQULlCIUatAwv8nA0QAuICdwVAc7cf
         /MoC4dAtF69zwQmtzUur9lRaPGhGCFmEm2PZ49pjnF/SHZchXcxX9S9WTj8IDtzvEBgp
         AD1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        fh=jxceEyhu3Z+R/upFyV32U7EPFafiDGSCgjPvIR8kU1M=;
        b=KUHWQYRK1hwDow0cFLtELOaXrzHvYd1LwivKMFjb0gngoCwAxPI2Nou6jrcU0z81xw
         hFcOlEJJaqW9tJDdQvmhMTSRg1jFhs1EFcFw+ye2fdLrd6pQI9bFUYGa0aVS1Xn/vAQJ
         FbLKynDjrqZIGGGGLLbyjjmKN7mOkyuTwdVZrbcMzHvYIVO3n7YU0ztgP8XeALVb2vd0
         tf5Zq5ns1BEb06ckYUjR1YaKkyQ/6l2Ekf4oKT9x5ekUd2kLETz8H+Y7d1VZPCUANnpZ
         xsql/Kvd4Rp2fzvBrtPd5VFEGf73KKz5M5JSDWTkNeDB5dmrEvW25N7t7x1osZdGfv0N
         XdMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087837; x=1797692637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=DmcNosJrTx24jwGQr8mvFFM1vQcW3DYIWQCaE6yDavBKb7yWYA7b2ke2dxmowyuM3P
         bhx+9HfkEnajc/3SubnE5/pLtDiCuVJoH+j8R9ZS2b3k/bspjig88T+LJxkwTmFXQdt/
         rky/8v0cnd0EkGJfuhwOhaZXrl4w5d5VJ9VWKCIGujDpirIcepCRG0wbTiv5zHuxPFic
         HKnaDETo4oDArsj6hQQUde4yGocuvpftSwtBWZ4k9j5SZQr1/apJWg7lee2ux8ZV3dy2
         ZWzfN9b148yYCA7SKJweZMCVVDtUuaskj1IPtoW80N7dOLQG4MhuJrg68aVE1n8LImG/
         kfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087837; x=1797692637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=ZDM/IsXWh7TWny7ypekzrleCQYcWGmJoSsZkvT8WNuwXAEsnPeZzH408QW/+AERYht
         DbmKrfZMEAjEHuYx80sEXv4apRmw2ny2kyu4VFWJGaikxAeRumsv7I0myrMSTgKDbG1e
         stNkXJa0d5GEgFoXMddyOchc8b0lsV+O7QFwuH8BfWe85kb5v20YP+ftPLXaGW/kzC+6
         HnfZFKgGFzGx1Qy1UOLJIMKn9+CYjkWPdazo8Ajs6RHea0AzGdhQppgqWgtoVqPdX2us
         7+vC6unbvE37GOlbOtFz6A8f3WBhMtR/DEyCY4EvL6YxmInP2uHKflr7yUzMJ616dFMN
         YY8w==
X-Forwarded-Encrypted: i=1; AL+hErGJfIfbJLUJtwONAixmFvHhYk/xslN5EtzqgLnzvIV8074Op5gVqWUxXNqDXPUzIsxHSTjlblN0734=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj3wp9cebRE9LcL+PJJ+RvSArIVuJ4KR+hWM2fNckwlT8B9Jk3
	+kv+Us+oOXKXpTWXMNVsJ18O5O5xIEfgR7lKA1fQVKV7WVOKIHrFlQjsmUEjs8oNuYsVTE1PG8Z
	0pp//n5fI47cwdZcEWgr8nMg4c6W1T7M=
X-Gm-Gg: AZFdTZfe6H5wfHY5QaJ24ae6HrSw/rC1RPWL3TgG2VJCNKNWYIvwJCaWov9jgHQ4mJr
	CDEuA0qTwJYedwc7ZuHwHtSypNyuwXrzI41lJi0SYhD3jqcZAiamKRj1J+NpEQ+ir/06pDPn56n
	/cvhkc9+rVeb9/4DB1pgedsadLvy/dfPPPl6DokQd5/9iOlLNLwY6Q4WC0norMoRLgOt1YgRuVP
	H2uofxTbkK56Z3BDccBqLCovixIg085NIVC1k7CAZrJBnI7G1XSngpRrJTDNFtRps4u65oGoZOD
	2Zqzb92Wqpoi3qvgrE2ujDsGDIPv3IvKNz1/0HJm01RFDTr7EijMUyKbQftzVOifMZFeMedCG5V
	ZAhVwiE4ypjuWYGLUTEzfnE6geqzuCHVIWlrEKWLSSLmIueVM+YtMmUzOw815pdKouMZo
X-Received: by 2002:a05:690c:397:b0:87e:645c:182b with SMTP id
 00721157ae682-8b76fd6afb6mr7432777b3.26.1797087837246; Sat, 12 Dec 2026
 07:03:57 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <179685379813.65207.1340494861916028450.b4-review@b4>
In-Reply-To: <179685379813.65207.1340494861916028450.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:03:45 +0100
X-Gm-Features: Aa3M54pglJBo3MosaPJLJhKw3gZ_YWPERcUIOWCjr9w2t82YmrCkJuP1qxYCv_A
Message-ID: <CALcvxfEHg6LO6CHNg5An0tVAuPY8bkbkc0e7k-KwvaPfQVDy=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:03=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:

> The datasheet shows two pins, IN and INN:
> [...]
> which don't appear tied together.

Good point. v3 will keep vin-supply for IN and add vinn-supply for INN,
both required.

Warm regards,

Michiel
