Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076520;
	b=ufC7Mkr5Za5OAi1z8zUrqMP5U8Xz8EVjSV+PU/vtXJ0nx1sWw6SiXV4S1bSQrEilDDLR
	 AqzVvgtUqYI/ou52KR+D7Bz8lLualU0pA8QqyIYORXQLjggtrXq5Tg8FZ4uOYjrDIkTDt
	 rV8GXdO4K0Qe2MJrJStiCjfYQIZ1NzAik/pD53w7moJq2G198B7XoNchZM6ojc8n2Scgt
	 DqSN3nTMKY5cXcybI3ZnMMQ6E1iSqjPpaUCtW3UWVtnELci0ync3ENXC7qQz4HdmgDrtY
	 LwLQQ5bHM/YHsS0ugyT4epChAa3I0JZRvUZPhivNtVqmSdiF5dmeOtdDSTR8mwC+gPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
	b=SHYzpvhJIuNPGlp/HDLSSmlc/JWdY/cQo/bQNKnCI9i9wgu8BTcrkmkZkA4IYXzNjWtX
	 5J9UqRvTuflLOr6wCvmXXwOTwUTtuokRPyk/2MULaD3MseVXbI1dLOzIRkAwDcwn9JRel
	 yiR0mcYakK2vrYWPXykh0P0pGsdHcld8CmdNbzGNgEvd8aLYc1KwJTtoNuKqf/Wc6yiHl
	 dg+3zRDKS5BXp8dRzY+f2l869gtJsBDLvxGhd8gbV+rdf/7m7fnvx8ku4ReDONE2FkJey
	 LWU7UpeK+ACqb5VR3ZHdm/rs8uJQztSErjSwkEbI8t7e8/x86NZtBgxLaA/dunVLqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3BEYson;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396C2606A31D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 11:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3BEYson
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2344399e87.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 03:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076518; x=1797681318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
        b=Q3BEYsonWTEPEbFAng7wJ3sTWqOki8+UNJo2Fk68LwAhzakro23FPMGKtMJ0q9OiZZ
         MPWiVnq2SHf3Ox98CQZEgAgBeEYa3GTrozbelAvSAZpdsoxaebjcU8ZwZvhkHS62t+y+
         RP6CUU55DGSh1eispFI2C50nJE/cDq1Egev6bFq2m9x3ZUFugfktnJ4WZZILFmFjd2YN
         adnJInvb9tymPi9RJ5noUGDe866K8lifMo74jaLu+eXV2/MSYgAOR2uO+yqgGzm8B6Fx
         crtRjHyzvBxpeJoWIs9dWvXBsIutBy7NWRWFHzd9s8kIGSLovkiY1nv6SpPb68esYoCQ
         Oh2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076518; x=1797681318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
        b=mULJynqRLYycwAczIz/ezrcvJ+Na24QsfCC5hJ4DOELjg40PJWHIrF7E+38lJU0Xns
         PpMFn+LhloWfDgvRCjgstUZ6D39DA6v+RefHXlPPjLmEmK5pCRxcTnAwBlK7L6qhGLJV
         fYPuJPVNE230nEN53Emw9u+dWwQdWNtTGG6V0MJ4Js/KDlIN8MICBbLBjsWpCMwfJkdG
         XqC5mrYIVbyZCO9Ofm7NHDGapd8FtbxAKrGuYmxepdjs5xKuptndR+bB05TCk4DHymMx
         jq1jnjCc8oSYNpK7bI7LboXzgrUOaGYQ4mWTO5gspVHZCEu9CY8T48cjDhMzNK9Zm3+l
         oYPw==
X-Forwarded-Encrypted: i=1; AL+hErGsT9xwc4v5OQ4IkHshsOKnuhON6PD+YfMwzlWNcM1WZ56iz8rNhmw9gnE1Zl2TjGr2WE5NYXDagyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5r12G5eZF83q6npv0CjYbAaOvBIjh7vnEF9CYqiXcCLvGvRjS
	wPHiai+wUfno3sQciOWaWVkDLjbHO4320FFeYUAXU1MHtSBQj3KnFn3B
X-Gm-Gg: AZFdTZfUBj0cNONPmVdvWrYwsXInXYVGIA3bJJmvvYffyaCb4oA0qfQAH5SrEXip1Il
	5G5xLFfoOBiCOUgJxaK7vLAhWxWFexSV6LN1jdUyltvGjs9EvxK+XmlDzyaEp1XxtBwO8KS65he
	nrl4P3v3iYaMxF1ONTXgwEh9bDpt2Ow0qvYKBQpjhGcTA+xBic2u0Gkp0FwB4h7T06nlZM5Adxd
	6jwftJ5qJVT8f9XHkJzKkl4qnjrVyfZsgp8o7eyrJF0a17uBK1SzVde3UWiaTVH0o1N9VzunDg0
	UIPh+OnKIZStwoe2od0+qV3ViaR1KHynaM3YvH7pfPR/y7nOrTzTs6VsalCEsAwSSppP1Dwi4k+
	Ec6Ht+aso3o8+zkOtlr07tBbFvq6soT96fqbqmQlr8mgrtr7beNCBalTmLKjF4pXEDOVY+MJJP2
	QWjwyutq5fSHAOr8v5ViXc0xN3/5frNfcXcKXLpGBBcZsvFHxfUaUn/wKBYdSpuwqTtawHIgyGX
	5TqPgIDqfumqVC32AtW5UsY9hcwNDLEkuGjX9cknzCZXnQStgd/Pze3oPu+wpPl1GwGwjixpo2Y
	LzS2NBosp1TB/MQzW8nZtyNJmlPhwawqTj9z49q/1+XjdSMAEF7ZsgwKU3MDj4WoWeVoQmHnqWu
	VsSg/RGP3J3Q8iO99El4lBq8zUCmCDWfXE6lFWFI=
X-Received: by 2002:a05:6512:3411:b0:5c1:ae60:9b12 with SMTP id 2adb3069b0e04-5c518980588mr199425e87.60.1797076518145;
        Sat, 12 Dec 2026 03:55:18 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afabb1esm54801e87.41.2026.12.12.03.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:55:17 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: andriy.shevchenko@intel.com
Cc: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sat, 12 Dec 2026 13:55:14 +0200
Message-ID: <20261212115514.163679-1-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax0n1YxSozFGoDs1@ashevche-desk.local>
References: <20261212095408.134360-1-zoone.rupert@gmail.com> <20261212095408.134360-2-zoone.rupert@gmail.com> <ax0n1YxSozFGoDs1@ashevche-desk.local>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 12:54:13PM +0200, Andy Shevchenko wrote:
> On Sat, Dec 12, 2026 at 11:54:01AM +0200, Rupesh Majhi wrote:
> > + * Returns: The debugfs directory of the device, NULL if it has none, or an
> > + * error pointer if debugfs is not available.
>
> Hmm... The last one you mean when CONFIG_DEBUG_FS=y and for some reason debugfs
> is unavailable? Is it even possible situation?

Yes, with debugfs=off. debugfs_create_dir() then returns ERR_PTR(-EPERM)
for the "iio" directory, iio_device_register_debugfs() only checks that
for NULL, and the device directory ends up with the same error pointer.

I'll reword it to "or an error pointer if it could not be created" in v6.

Rupesh
