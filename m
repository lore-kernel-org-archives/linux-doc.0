Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200257;
	b=NWC7CV2Ft1+MEmwvNEQ39ZJxq6p+LwJ780ZleHjSexGil6S7AQsRakrFyX2It1hJ9y3d
	 zWS0Egdm+HQLNgRWVrwpnoFgw+MWB9queQP+ke5mLZ5qewjFT5wwVYeKCVOfmShG4YQMy
	 ijN9j5WAm1S4+rp0u8dEHdlA9MQzJEMQOx1ZXCPDfmbaxB8SJkcb+drRTwVV/LUyWQWBi
	 os0GD8WiiDlBc+irxkKovY9d3Lc85qoJONboDU/Tcl0u75hXJXmTapDtq+Td4YG5SmPcU
	 /GcVFbYgUnca0/n/HY1z9t2h7R4FbWOfC45H85pWlPmT+hBk9SZ/iCqYq6rWCdDRVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KpKy+CfbFZ3BQZdvzoH5BjNE4uKXj8Rta70IMkEq8IQ=;
	b=fUt/DCAKbBz75A1jmP5EHE6EH/BDM8cPTAleJFe4zAkfa+MS2rWDCH+jwS6YlxKNDCJb
	 ImmgTfW4u4l+qsJ4MlNGN7GByucK9wYJDQwO+jxQH5K9HgIy03t6FPZRbirGg3YV4Cdsh
	 kyKf0ipl+7pRouM9kYkhb1B4rE2PGf2pY59fsTNlUBivKhcypE4KBf73hrJqYnPI/2aBE
	 HTU1XUUgQbdPl9NqHn2feF+gs0GAt9nLWSkRNJ4RKg6usLwAQQ48sg/aG53fZRU8++GbJ
	 9ADPAROfvJVXUbnL4ues7uPUrUgrhaoVnq883u47YQoIpKJ6H1EEd5HtU1/TwAHstEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=aaxgFaFa;
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603D6606A337
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 08:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603D6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=aaxgFaFa
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dSZEXRU/egCZ5YZtCNj5x4Qz5yEdypu43B5xzIHU7iU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200254; v=1; x=1796805054;
 b=aaxgFaFaJutOAkfKoyBX6eKwfoQb4QbyQAn1tfdL6rOdBgzbNmFugqKfWj1zAsaEefMbTeDq
 1aST/3lWdiJVTgPlR/2f9XONqlgEtYzx9dkkyl5kGaOg56eTmtQSKDS8ACAzvWck7xxtz/woLvY
 VLZUrZBqMXFOp8N7fei9mh35soDrr2qe5NacXKNiJLqFmuzCjUpUHcX6OLbIU8nQYMwJNxcmj2W
 oTCL52U8+mmMTlxZS3UQDc1kl7Yo2Q+b6MUkYxPvA+hRgDhXWkVzyhIsZcNPKQHDrwISdeabrOT
 pL23lEfm0/TselvToqPzCQEvl39v7EhPddMjVBreLG7+w==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 807e085f014d260f;
	Wed, 02 Dec 2026 08:30:54 +0000
X-Mizu-Trace-ID: 807e085f014d260f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:30:47 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/25] docs/zh_TW: process: sync 7.AdvancedTopics.rst
 with the English original
Message-ID: <aw_XN4qDzEUDzIIY@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-7-chenyou910331@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123110217.170025-7-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:57PM +0800, Chen-Yu Yeh wrote:
> The translation was marked as updated to commit 5ce70894f6ca ("Doc:
> correct spelling and wording mistakes"), but its content predates
> commit 93431e0607e5 ("Replace HTTP links with HTTPS ones:
> documentation") and commit 6e55b1cbf05d ("docs: try to encourage
> (netdev?) reviewers"): the lwn.net link was still http:// and the
> reviewing section lacked the paragraphs added by "docs: try to encourage
> (netdev?) reviewers".  A section-by-section comparison against the
> current English text brings it in line with the full current original:
> 
> - add the _reviews label and the missing reviewing advice: asking
>   others to chime in when a discussion stalls, reviews in plain English
>   being encouraged even when a Reviewed-by tag is given, and throwing
>   in a compliment once in a while
> - switch the lwn.net link to https
> - capitalize Git where the original now refers to the tool, and fix the
>   BitKeeper spelling
> - retranslate sentences whose meaning had drifted (pushing changes that
>   do not fast-forward, overriding that check, moving work into public
>   branches once it is reasonably advanced, ill-advised changes slipping
>   in below the review radar)
> - keep the Linus quote in its literal block in English and add a
>   Chinese translation after it, as in 2.Process.rst
> - wrap the :Original: line to keep it within 80 columns, as in
>   stable-api-nonsense.rst
> 
> update to commit 4a0be1a25d98 ("Documentation: process: Capitalize Git,
> Quilt, and Mercurial consistently")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

I didn't find an issue.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/7.AdvancedTopics.rst        | 49 +++++++++++++------
>  1 file changed, 34 insertions(+), 15 deletions(-)
