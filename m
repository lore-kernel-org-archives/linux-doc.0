Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848705;
	b=x+eImj4A4wUpggKJprgiAdqpXBElb0+6GoVs5IXb0edae63YBxdv+PY81e1UTp2FDDhg
	 6OnZlKUqnecquKT5fQwNWBHtIvwRGHrIis8tbg01LwZ3rb9UQalflbH0X31pzgVzIcb8W
	 +M1g8hZ3QdfUuaLFgd/UtqaMjzitZfkWHZ29ZYvR1GXlh2OSbtcesDGpiONd78qIN675H
	 LuO4UKT5VmNqBXqyIW6lZQ61kGTmeZ0+MHWGXY/QzcqtdowDLYQcvOdAiMW8ut+jaPeam
	 HxgzwZNMQKGmjdqcmqb8tHi38u211VkOyW2oQrOCDXtzxKYmdqHFgVMLN/yghUZWnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
	b=epHerf/pp+qbk2ZNWBkS06oPFnZ1c/LnTUIzh9nLaDWtFLacjstWexp/fNT4WtP5zF94
	 e+IkFCK2oRk29Lm3gS4Cxp06zeFvPefXy5b6KFuOVmBt+LfexnV2OdA3kdq7gSJYej2br
	 nLPDFcmOmU1XCGU73rNO1emVMHVVFrNQXCQ+HCB53FmjXaNYFi0GCMpFGgyjtw2FMA5UE
	 YgOUX/oHvjf8CdDrd0MeaPpzoOnLts3IiaL6GqZEXM9ZHNXmzDuBBnFi6vYtRCqWRtkc2
	 W0xoKQ2fWXZFqubhpsm+d98+MH5Fx9Z/dHWi0ZFlIMSsrhsg9yFeoCsm6Zn456ogXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzMsg4Rv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B301606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B301606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzMsg4Rv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2391677f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 02:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848704; x=1798453504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
        b=UzMsg4RvSb8zurLs9Dz2ExxBwPIHYlB8IUwDKcvhfJ0g/dHmruoG8zmZV9TvARXpRN
         Je8DK519vQ8lmp7u3bmuO8y5VljlLlHUYrTpU5lCoIAmTAQ6d9IrXuPY6k9GG8P2Ts6P
         I4Y9z8DPIJUXX44DLY+zSpoQChRHJg2FsDdfeBUSkU61Ixf+B9HvPhpsW7FKMlkR0AXH
         I37m3JiZqrdO0TcQq7Hb02mG2SlOFJ2B7nbLidrdoa99Ic2VIobnwZyOMWGW7NoIr+Hz
         kSlR6hz0XiyexM5mBQEuRddEjkCrF531I9tjTg+EZhwyL0AgBd4x/YvshgG2p2Gn1Y0b
         ls/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848704; x=1798453504;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoPkopeKwOVgLBXx8TEyEi5jNVqGNFq8XMJh4ekmXAM=;
        b=dt2VzsRCI4GjMEJBaBaw5X9vgK2jExHbPMQDVU2G4p2eWQnGM5hyHi+oGPTvGfVjqB
         33xQzMrOvTV3sF0oA0gFzIsPb20dY3TRPco1JZtthy/xkDOSFuSm6QUnvI+l+YJ7bLtD
         +Ayc+TLvwlXDwWUezBMXgxtcGqVN7ldZCGAgRVowx7AG0tX5+EOXxVNRyJLK+545y4RV
         9te2u0zQUOrz9/Cc/wUOKfzbkoSDvthZaUAXgnR5v/HvrlrcCLA0H1a/8q/6O33vLVHe
         qwTy59uVZ8yIebQ2d1d7K6EX+dr9OATl3jcEVqC/OMj5AiM0Yi2DwTFjxePl3w3cWMVs
         vYEg==
X-Forwarded-Encrypted: i=1; AL+hErHIpeS5M5jQI0nfNqbkkOjDTGadbVmdT0TmHJgT9ERXfvHsXvQ2rDCISFhrWk2AS7/8EhO09irpklE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBqambSZh3RzeUE+OA/7ttdus0WWGQ2zYxd/C5Tz8SplGdeerI
	iNqAsdxmq27/TbyzJyDzhfHDDoyUxM9X1r5ahZlvEvZ5JbcvKzD8Tuqq
X-Gm-Gg: AZFdTZdItyoYFUxanxs67m+imRMZpg+JFa8H1xPKEJpys9d7jlHhuqPt2uzqVrt9kLe
	pK+YKlm6e1j2m04AAuQxFSeDXumvDKqE2wPNhJEOYvoP370LDnx6R9nPcQ4fEBYX5Lh3SqHaTjp
	fHslO0yo6QK1zQhzR1O4Yzvg9WYWNvhviif8jhI2cmfJGpZOqIJl9hdwtuiAlj9ma/GLbdbpMKo
	+ix678VHIiCO9LBZW6iCTEfhwpjlhGEYiDZgSEld5TXos9A+U5lbzZ6kJ9TjgUuxv7Kj0Mc/gI/
	RwdTnyf7HDRp2y1U2tU+Af6gAMjNrgoXqWOFUHzsjNBQgWs2hRbrWakQmITlmvK0AMbBQOQ9ry+
	P/mP96Nv4/Isngiujl/WuXipFHyX/1oa480vRZ1Oz6iNvipqc/i9tk5R/mdih7Qo+jsPmQYzxkW
	dl/6bQUWR1N0ePQufdSdolShDiW7VTCjC/517JqDUZ+orda6iPkagECipv66y+RihyzwncFe2W0
	R4d/HElTewNCB9T9Ld1OtEHYzldMA3ccixDzpOiJRDx+EASJY5YWJuMcXgryaLGFJQz+U8nPdro
	JcnV+/EYlRuJ53UWYac6ZoyrWF3cPKQBbI5N27BWgwdjvHf93wqDHfKQLkRPWQ==
X-Received: by 2002:a5d:424b:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4eee26700dcmr9097318f8f.49.1797848703694;
        Mon, 21 Dec 2026 02:25:03 -0800 (PST)
Received: from foxbook (bfi158.neoplus.adsl.tpnet.pl. [83.28.46.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm15752985f8f.43.2026.12.21.02.25.02
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 21 Dec 2026 02:25:03 -0800 (PST)
Date: Mon, 21 Dec 2026 11:25:11 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: =?UTF-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Nikhil Solanke <nikhilsolanke5@gmail.com>,
 Ishaan Dandekar <ishaan.dandekar@gmail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for
 ShanWan pads
Message-ID: <20261221112511.3c2bf8bd.michal.pecio@gmail.com>
In-Reply-To: <20261221005318.58993-1-tomas.prochazka1884@seznam.cz>
References: <20261220204331.6228ee1e.michal.pecio@gmail.com>
	<20261221005318.58993-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 21 Dec 2026 01:53:18 +0100, Tom=C3=A1=C5=A1 Proch=C3=A1zka wrote:
> On Sun, Dec 20, 2026 at 08:43 PM +0100, Michal Pecio wrote:
> > Honestly, I wonder if it wouldn't be more productive to do the thing
> > that Windows does, i.e. re-read descriptors before SET_CONFIGURATION.
> > Seems to have more chance of being useful for other devices, similarly
> > to how we made the quirky GET_CONFIGURATION length 255 and not 9.
>=20
> Yeah actually, I think that's better than my reordering.
>=20
> I have a v2 that I'll send out in a couple of days that adds
> USB_QUIRK_REREAD_DESCRIPTORS instead: after the strings,
> usb_enumerate_device() reads the device descriptor, then the first 9
> bytes of the configuration descriptor and then the full one, in the
> same order as Windows, and discards the results.

Windows reads 255, not 9, and then everything, only if it exceeds 255.

Regards,
Michal
