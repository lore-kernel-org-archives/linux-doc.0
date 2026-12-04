Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421065;
	b=fZC5zTIrW1kZCANXt6qJ6IG+ahUj2YZ2QZcB3aOAEECmFY6kDD218YA9xXiX+QC11qvz
	 9xGHb/n16vvZkF401yGfau9cDjAWcA6/60yGxKzc4cIgiFZ0fcwJkB7j/sY7bjXgQO5iQ
	 Nh9nhCh9rz7sHLocrBbTwUzpE0SPzqvt3eqDTysAYZq0YwwtoqBH1Zj+YUz0NAUcZ9GtK
	 agi3cDLo8m/cgMoGvtEF7Y4HAk2HAKhFfuDNGa4m1ybBUfweCtzQVRSAywZNagBx8sbNL
	 OxnzlioJSFQDe2lVbbmSiUrozWCaLtQiRzmPqJOT5mFeZT5W08fs90xNV3bm7a9U5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421065;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=1qiEM+dvZOK4cKjpPtdFBzpcAu96lAGIiFsnlcxkylg=;
	b=4RXOKYkJqD4HVLQadi3NdDEqj3TL1z4h8HuDHC2m1WanPjM0P/pyU20LWc4r09yE4FYE
	 8TeueZi5Gc1f5j/I6Piy2sTHMpiWVbfxwRbwU4fhMotBUYrCqyeZ9nUvgSaj8KXxXvkBO
	 0cSeqkE/XD2HWulWvh9DPoxH69/sI6RgyM1fhCiRnxBMUpbe8W5NfdNvEjhQhobp56XxR
	 50h+eE71u/CrYSCEYIROPgVJl5oGY+upGZXoPWOh2a89SIIAUQUFNy3O386CcK0dUq6Us
	 xc/tsHH+Xh094DkHl3Kzj9mWXhFMs0baLxJOsGxspgSUexG4s/EpwPs14Vfnge0ObmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=25gYxOGL;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE48606A333
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 21:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE48606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=25gYxOGL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C13A61A1969;
	Fri,  4 Dec 2026 21:51:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E09D603C4;
	Fri,  4 Dec 2026 21:51:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F244311EA17C9;
	Fri, 04 Dec 2026 22:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1qiEM+dvZOK4cKjpPtdFBzpcAu96lAGIiFsnlcxkylg=;
	b=25gYxOGL5Yq3Pv3IuXZF+pPdfeoJo5KhrXv4Hlu+WEG2WmBF94cOEMws3Vt0y0ndwcrb3W
	RUlqTurAaDeyGvA8rr7XQonLGF8kqaROc2h/IuZ8tYLARJk9Ao33EkdjwSh8skx1SBm1EF
	WbN+WGJLIdIiQvw1qCWkdRaHS9HsQNIisBhaa5X8NtPvrQbnf/kuHY8i6WyvzuDSihHu7M
	5UGbyZPFEkCF3Y/LMlip6Pf9YRfR91tFOCUTBJTZ1N7dqJzu+zD5+l0F3gdwEzGezpYSeY
	tw1KwWeKpnI9nkPp7J9fLNRtf+0Dtkf/vFhBshyut2gdnWaroiIHquFFlcKzwg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, tsbogend@alpha.franken.de, 
 Orgad Shaneh <orgads@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linusw@kernel.org, kaloz@kernel.org, 
 ulli.kroll@googlemail.com, john@phrozen.org, nico@fluxnic.net, 
 dwmw2@infradead.org, corbet@lwn.net, linux-doc@vger.kernel.org
In-Reply-To: <20261126085906.814373-1-orgads@gmail.com>
References: <20261126085906.814373-1-orgads@gmail.com>
Subject: Re: [PATCH v5 0/4] mtd: point() for cfi_cmdset_0002, on simple
 maps only
Message-Id: <179642105879.1389060.5208384239146225230.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:58 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 26 Nov 2026 08:59:02 +0000, Orgad Shaneh wrote:
> jffs2 scans a flash in place through mtd_point() when the chip driver
> offers it, and copies every used eraseblock otherwise. cfi_cmdset_0002
> has no point(), so an Octeon CN6635 board with a 100 MB jffs2
> partition on an 8-bit M29EW spends 15-30 s mounting it at every boot.
> 
> 1/4 lets point() through only for maps read through the simple
> accessors; cfi_cmdset_0001, lpddr, map_ram and map_rom point today at
> maps whose own accessors swap bytes, switch pins or lock the bus.
> 2/4 adds point() to cfi_cmdset_0002 behind that gate.
> 3/4 gives each Octeon flash device its own map.
> 4/4 lets that map use the simple accessors when no eMMC shares the
> boot bus. 3/4 and 4/4 build alone, but 4/4 only pays off with 1/4 and
> 2/4, so taking all four through mtd with an ack from Thomas seems
> simplest.
> 
> [...]

Applied to mtd/next, thanks!

[1/4] mtd: maps: only point() maps read through the simple accessors
      commit: 916a23c3ce2d0d1ab48dd57f3c1962600386e752
[2/4] mtd: cfi_cmdset_0002: implement point() for simple linear maps
      commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
[3/4] MIPS: Octeon: flash: allocate the map per device
      (no commit info)
[4/4] MIPS: Octeon: flash: use the simple map accessors without a shared eMMC
      (no commit info)

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

