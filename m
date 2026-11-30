Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032523;
	b=MKHyw0udjWcGCWZkLyqDGkrl9MD76hAvpcsOrQW8edhd9JsddPchCMvGl0UTdcv5c8ND
	 gNlsbf9ueLwT+oiu/7nM+3TfMbgm0hrh8PvJRx4r2RZJz7W6P4RzbxthUMDNUm+JLrEdQ
	 VJ6CDzTZHRftznUV4nXeWJJZacW87sU9qIvNsYk78/ftOLdX1hjWeUMeH0WwZEjA8LgHX
	 h6UCxpsN+5sBMe7X223BT17rEoqmFALGFlsgveaFqaYH+k0I2Y+NcguhuuCd2Cdph3OUI
	 V7tPxNtJmFMjhN3D2AbjbBJpRipsqnlEzZ+DgZijJDs/2phDCEmLlEbdB3VfH3jCsBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
	b=OfEj8+7kvfxRl6zRdbuZZJX0JPLzfmrRVtlJ1vt5XWIdL2x3wjG+/D+VNP4rh949n0+L
	 EsteG4tuDKgf9tjQgCtEyb6WLfDOF86B4YssJHQuhEo9X2Dtc9yynGoEDbgFv6sdeZaWN
	 ST9Cg7e6RUj/Td44YKMVZmThkr9o/6s8ooenIsrgyxRxJUY9/IuwE/DPmprqdv1XP1vGP
	 TYQ1eo4mXbipcO+mcpxNCeJKQSnVkog3QcX+d6BNL7seY3Q3b+F1/Dpg3IsdrlA0KS8Mo
	 /SoDBK1ANiznagQNQ0ZZ0riO8E0BqvpmtS267YDt2Bf7kgn03u+pCSUFHr1aiA6ohlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7240A606A327
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7240A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qo1pxZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so97773085e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 01:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032521; x=1796637321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=M4qo1pxZV/tx+12Vh4FgAFp2NX/SVIvIi9axDY9Vj0dBQGQgKPz1U9AGHcc1/7rOx/
         5ArrxAlsCDpk6VFgb2xdvUhcnX0Gz3KQIzNIbV7iitV9NFwrzCqoAX8TxFfZSa8+AH3+
         lOUXEtuQxYFpF77HOZk8Hh1MgRhIQQf7JbNJOp28+VqC8TsQatuX1RWiFb89IM+edAPq
         XO/arJyPgd1w0XYzYLCHG1rIynlyBgk5s7x0VEHmhtKLFUSXnHmT2BF7Y3Fz0hVyjl7k
         yCdJC2CNbh8yeO3x6ls0Ee4QmZBGW/jC2jLAo1xo5XCcOby1iGJM5bTtVcPGVryYY3pF
         9G+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032521; x=1796637321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6lVFnrGy2vf/KA6Byvu5+MCL7jJOZNEI6SDWyeKRf4=;
        b=bBdOi4Qssmrkzgo5nugxDyraehb4BGxPACaWMkyz/uOJ3Kiky58XyyRc1NaUyY6tTp
         Eo9kZBjRC1W6LdCzR3vL9YfgZD/ATf9sFmguuy8N7RzpTqp81GkCH5fgoi+4o+9MErnk
         VsGFmw4ogjLUlYYII819gZnGvcTEgMONbkb8T/AxVOoW4J8X/mjkVdiAx/Hg7AqG5n8O
         U5yVDSRrBnJ2FPkc53eQcM5h2HyxyatY42Mk3lSal0rM0jDHeZCQ7E0I7AkZr+Z7UiKM
         deyWiUm/N0QMgS1x1kmi+Tqo14VTgis8P4eKpG80Na8ub5ro/NgHThTQHkE6JzqaWUTq
         37IA==
X-Forwarded-Encrypted: i=1; AL+hErET4Smssxjp5shNbT+brb8vgtRy1BMkwix0t2iyXY1q7XKmjVD9nE8yeM0nYwLjb21ajNUK04aeBrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1WuOkM0iejwx3ft16Z5B5/6D0dk8H5lF4ghwOgdYsjGAjyiU/
	wq5VjKIBu6mRM4deHVczbuue4dMex1uNTBJOvi4aQXiXe04nQaPvXOiO
X-Gm-Gg: AZFdTZfvNwDWYRQmU4CHUF04gLDpS4JfJAZUJgFrQcUp32qHC5C4LmwcMGGaKVOhp3A
	zqq0ivRmKj2S1RLgohfEY8W78TPnV7DvsZCPfcf4+qpZwljkycOl95ym+OqI3S8GMFBMEfftVE1
	UesjeMBdSVFdZQwJWa2yMNW4guGcyiaFSF4CyKE2ymIthwvcQCZ8eLzes+RXE7uo4XN+uj1CS0B
	aupfbT7wbKVmSIdOhYyrZGE4vk7tJxHkVXc25vJt2vxlRlWoGEzsRlgtbpWovvv1nocc1c8QyE3
	jO4MoO+b+HHxFZWexDmBwrvHKMztEYX0z4zHeCel0M+Fu8bQHDhadsqQK8mxLnOqjxvvP/rYT9d
	L6CUDsbzV4noOEalVqbGuwqN8pabvHSQotIxpSIFrMg+Z6fQ98pR4Twzbw4eYvR2xJQRlRx31rH
	CbqecYubM1CvJzbJktxmFIfDagp0VsD4ZGqzfkRa57GqnQZqx3tBZ7wrxExxWqzHu6pteSYlNLx
	tuD7qKKBR/Ega1A5KcyybF1tTQhbwcsL6AfqMNpZAMq/OpZnja2Y2s4P/mWKf62QcKCPbB7ry2A
	Ooz+slyn018erhLCBuohreA4oI3ObTgIZ4+OJchiwbOU+FdkscXOZbMljob4wBF9Q4egQ69oktI
	=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr771691275e9.6.1796032520585;
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
Received: from hp-omen (136.red-81-33-191.dynamicip.rima-tde.net. [81.33.191.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm910460675e9.10.2026.11.30.01.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:55:20 -0800 (PST)
From: =?UTF-8?q?=C3=81lvaro=20Mart=C3=ADn?= <alvaromartinrdr@gmail.com>
To: superm1@kernel.org
Cc: acelan.kao@canonical.com,
	bartualev@gmail.com,
	benato.denis96@gmail.com,
	corbet@lwn.net,
	dnaim@cachyos.org,
	driver-core@vger.kernel.org,
	gregkh@linuxfoundation.org,
	kaihengf@nvidia.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	m3rthn.k@gmail.com,
	mpearson-lenovo@squebb.ca,
	pavel@kernel.org,
	rafael@kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH 0/2] Use hibernate callbacks when shutting down the system
Date: Mon, 30 Nov 2026 10:55:05 +0100
Message-ID: <20261130095507.43584-1-alvaromartinrdr@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
References: <82efa7f5-c5b4-4934-a72d-7399ce52496c@kernel.org>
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
Content-Transfer-Encoding: 8bit

Hi Mario,

I tested this series on an HP OMEN 16-c0xxx (board 8902, BIOS F.27,
Ryzen 7 5800H + Radeon RX 6600M).

The test machine has the dGPU behind \_SB.PCI0.GPP0 -> SWUS -> SWDS. The
dGPU (03:00.0) was bound to amdgpu and the Wi-Fi device (05:00.0) to
rtw89_8852ae during both runs.

I built 7.4-rc3 with this series applied and booted the same kernel image
twice: once using the new default path, and once with shutdown=legacy.
Battery energy was measured before shutdown and after the next boot.

Setup note: iommu=pt was required on this machine because 7.4-rc3 fails
to probe the dGPU with the default IOMMU translation mode
(IO_PAGE_FAULT followed by "PSP load kdb failed"). That is a separate
amdgpu issue and was identical in both runs.

Results:

- New default path:
    power-off duration: 97660 s (27 h 7 min 40 s)
    battery energy: 67.766 Wh -> 67.766 Wh
    measured drain: 0.000 Wh (no change at the reported resolution)

- shutdown=legacy:
    power-off duration: 46364 s (12 h 52 min 44 s)
    battery energy: 67.766 Wh -> 62.682 Wh
    measured drain: 5.084 Wh
    average power draw while off: approximately 395 mW

Assuming a constant average power draw, the legacy path would have
drained approximately 10.7 Wh over the duration of the new-path test.

Both runs shut down cleanly and booted normally afterwards. No shutdown
hang was observed, and lspci -k showed the dGPU and Wi-Fi device still
bound to amdgpu and rtw89_8852ae after the next boot. pstore was empty
after both clean shutdowns.

Tested-by: Álvaro Martín <alvaromartinrdr@gmail.com>

Thanks,
Álvaro
