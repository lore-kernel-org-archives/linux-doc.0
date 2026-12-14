Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214371;
	b=EwGooZAcm5fHwNNzKX6GbX21d0o7qR9og7ChEcfu4nkyCDjklmDlNQybiJl1qzZOwj6Q
	 jNSdDPjiaKeupQ4XiWdpTwR854IqL8gNXdsFHDhnEo3EncwBfkRJUeneSYXKQ8fWwHmCi
	 Pi3vUS+Au8xP1gPWo8n/5fv5cydM/406NBTJcVSTvhKh/OwYgfnLGSP5FrVfZqKiaGHAF
	 s9NKjfpEc19hnUqT4dUZazrVI2FBUO0MHTyxHUPNtd9RJXolWiKw7QqoNFLtYuTk1QRMS
	 KHL3xR6cREDxF+2k2t9dtebxkwhRjDeFu+BOKRBa04DjAkFKWWCNLgJNhW1nD69yATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
	b=ExLp+FGDzU/M7EwxtKZn84kQ6DmaNUQanteyY9YJgaazotgUnaQKtmSYyCgAlka1097J
	 BSA6Dip5yRAdgXewc2TS4GbNq5G5L8KsRdFPnaqda82axiTj+oc861Quzf4M0nH26Ug8N
	 u7v/ydiyxDQZUCr7Njx7aexqvSDrgLrEkiDn0hGhHK4WLqbaOzotGYYqmA7YBJIc2EPbM
	 Jb38YJ9YCpW6NDBGtPXzXS7Ux1ffAH1ko6pbb4cOlYXCuuApf5veFHEELkoRsP430Pgbm
	 ke/b2148exX67GeLcP8hXRZPyXwny29N1nbtviv9XS5k+kIsuotfpokqncWQByu+oQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=KMLOZF3A;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6448A606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6448A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=KMLOZF3A
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b098d8ce5so57959185a.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797214370; x=1797819170; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
        b=KMLOZF3Atg+GOJ6o2s1nzkAKyBfRev3LSTaT+ExAFFJAyi2QcgwyJGGRjLiSohveV6
         Ot62sDvI3E0Vv1yd51bnftNTZ8R9zkmUvqOCSZQibpuqUYn5bH2TDciVwrVMgiboF7FF
         POx+HmNVDlSdA8wQ2WxEVHvq6K6iMwA+K9OL0rsDs79wHP6iNYBa4eA+SChKsX/NQXRk
         UeMoqSf0cA6rNtE31dfO6T0KrGfT+WAZQwLnwHRjBE11k85yODTVahs7qFkqQEI3c+3+
         Ud16tJpPV+Rnt1QeCJMuuGvjsTY+AMDk7+b5ftCBgA9wHh7g4qiwgoLgO/rC7dePD3IL
         BdNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214370; x=1797819170;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6zd6VSg9YHoI8Fm5XW+0YTr53ycI1aU2rzkMXYZsra4=;
        b=At2DhX1gomdlpTEJVUv3Ndkza1j8ZqzLwltf8vGCv2oKL6dwQpTDP3QqA1on2IJ9W2
         dTLTw+SVSTOdfowHoH+vTj0wgGbmRO64jWcjQvcsnA4TqfDURKW/7kb93qD/NJFiU5pg
         6mAJ4wNXkltQvyQm0nxP8lToCnRx/CjP1fVJ+BFHoDTmkLReIJq6wv/jItRs2R29yYsw
         jpC3mGAPyH9L8GxAMmO+0zbh9tLI3Zc9vBE8eNeSMRxCvCDZrAR0RQs1QK5Ns9L/HWie
         oRGfPrF7umvC0oMfY5l/8nUlnhn+88KhZxQXII7pXNt7nDRhItV6zesWKrmtZF6boivu
         ItYQ==
X-Forwarded-Encrypted: i=1; AL+hErEmtq6lmzK15jszM3bHIOxFnSVBtDKLIiaQ7RxZFwNPdMYQRz5WdI5L48zmKp6Irq+OfpR5PZbAH3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eFZfenshb1nw6qq7xx5RvYjBchooT8NLpXxTIJG+U+2Y5UPVi
	36aB6gado1U2J9bYFp8Q9xh8cwJ3GbadB2Ic3XWB0Xwe7yeMmr7vUZ47g82+1b+O0w==
X-Gm-Gg: AZFdTZcIBeVPzz36rCqmZATyRgy+9SGvaqqmG3bJd5/vsojGijrYgvNiUCJiT8yhLav
	0FANBjDVi1i56M7BMWUE4Lk7CmYkNIMlUWKe1doFRtOTSZ7R5KZFrnuVtjgIR+SIPWS/Gp5llKD
	nDcLps9V+1blj3tZfDty4dBChvhTWbepTa0AuBlUSWHNQwudd4gmqQf22w5xDj5cwh/8SWYIAru
	UaNdlD73uBfhdjsLb1/QDTancM7DiNYd1QXqpNs27ncnC5EXDy7U+2pKi6TxUZF+53POTnLGQqE
	xC+hjvLdyFvigvkyU7G4nXC594PFm9+aAQtfi7h4PPYgxS5vqUYYAvha/w58qvP3FqfSv5HMvk8
	b4ZQDwKIsY4QLmA68TCRNXlv5pnTAW/9P14M5YwxL6e1lwNqsFllN3OO7cUaLNa8dnX3Kku7+0I
	tYRMeecWvkx6Zszf4wYyTBxzm7dj1fHzIHNpsKVnuymOqNTzPQknM4KFmi4LMlilngnm6YddS3H
	FrYpzOSPc2KxXdkbuiAMfyQbbc7xoP4k2r4HkTahyjynEMGMTjYrZf49O5K2fKJvaiFJrt9Dkcr
	gMB7H5Qc2D4UVjb7tCXmZAkRPlbWf9YSzc7Lh7Td049KJ13SOZLx
X-Received: by 2002:a05:620a:288e:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94b00234237mr1059753385a.31.1797214370221;
        Sun, 13 Dec 2026 18:12:50 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4bd112sm281569085a.25.2026.12.13.18.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:12:49 -0800 (PST)
Date: Sun, 13 Dec 2026 21:12:46 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: =?utf-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Message-ID: <f9c4c1a5-a43e-43e5-a03d-fe6d73ed9c85@rowland.harvard.edu>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
 <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>

On Mon, Dec 14, 2026 at 02:12:20AM +0100, Tomáš Procházka wrote:
> usb_enumerate_device() reads the configuration descriptors first and the
> manufacturer, product and serial number strings after them, meaning that
> a string descriptor is the last descriptor the device is asked for
> before SET_CONFIGURATION. Some game pads choose their operating mode
> based on how the host enumerates them, and end up in a mode with
> different features in that case. For example, ShanWan gamepads
> (2563:0575) end up in a HID-only mode without rumble support instead of
> Xbox 360 mode.
> 
> Add a quirk that makes usb_enumerate_device() read the strings before
> the configuration descriptors instead. The same requests are sent, only
> in a different order, so nothing else changes for these devices: the
> strings are still available during enumeration and when the "add" uevent
> is sent.
> 
> Of the three standard strings, Windows 11 reads only the product string
> before SET_CONFIGURATION, but follows it up by reading the device and
> configuration descriptors again, meaning a string descriptor isn't the
> last descriptor read before SET_CONFIGURATION there either.

Instead of adding a new quirk flag, would it be better simply to read 
the strings first always, for all devices?  Would this have a bad effect 
on any devices?

Alan Stern
