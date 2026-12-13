Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150742;
	b=UftUxYjUKwU9ic5eW6dwWEttF+5p094/IXK7JGFoCoSRYCkfzRoiTA8ugKJ7W5jBAL+H
	 4RHIakFJ012Cnq0icDxiGCBkgeFrcUe5YPgqLId/x+vlzjrOO5/HtqErZrWejCv06Wyae
	 bvAUCMEPAsUCVys9dCwJgAM2bWnjH5j0HbySsSnmo5w/qJOCTmP9fb0ZoDBCq64GrGJtO
	 u3iXnN8Et6sh8YXEDilYRkUUC386k2wsBH2XGpNU+UK4ryp8E8c6nwuPqT7JHbIEGIPR0
	 kpqirMrzlak+ue1o3nJCmeZP4vyc3mP3a50piNklITK87QfF8UIH5Y3c8hd01F60Qtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150742;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FZST4xfZvhe0bHNXOu2IgzGGO1IyLnMRgRrmTFDsZPg=;
	b=5jBDpnw12eIeX+SDcuAKceZXYWLSU8th1Q3vEGel7yE2w8dQq+6zvBlk0+zgTgOQYV4d
	 I/j7QOScFuwUZfot2CAfaiLHCZtUQUTNPf9ADuKngEicghK2VysIKPzKh+55K+HOXC3Ip
	 EnvotqipDn0wrQxKpNUOqNxTM8OLoBwvQSFmE3rt2z/t0w7EiFI/nHHTRQpuw6SePjDG3
	 D4YY6NEbJJjg8aJab/pk0CB6KMo0MiGxeDNVgfEmjd49rVuRDJQQDV/YMkqK2XR+IFa+S
	 AapsGUGzNv4/MPog0ehLAMcSvgWELhjxAcFKYXveysIajUjdK/Y2AicLSLe2JRopbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=abOoC09u;
	arc=none smtp.remote-ip=95.215.58.83
Received: from mta1.migadu.com (out-83.mta1.migadu.com [95.215.58.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444B7606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=abOoC09u
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MWMi7j+mjgnGgaacamN68hAkfz1W5igIKhB5qyuQGgU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150738; v=1; x=1797755538;
 b=abOoC09u8vjh4D272WZEvMfp7LCU8DIZOfrDE/W/kebbLAdDrWFZC7JkFQYRYogIc6dw1qrT
 fRejLREWw3UnibntyOi4oeV67KsuYU1y9rVyKQnziSlrrVvnSXOAdBhPqJBX96/8HPQQG3qLjio
 ygbNV32M+obKat6zhIMgC/K6KiPmAt+8O03JCrPcOd3feVqjH9jZeMgp3zSGZNPPhEQWnAZxgDk
 hdsLceD8YKm48uALZhuvJM2O4tyWio0rT+O1EClW7LZqoYEpQEE127R7bgS6wWueRoxzssibHd3
 Ff1i73rBADrWUsO3+4ls67W/oY1u74ZMObTHeWQ2aOieQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d29c20d4aa1a32b0;
	Sun, 13 Dec 2026 08:32:18 +0000
X-Mizu-Trace-ID: d29c20d4aa1a32b0
X-Migadu-Flow: FLOW_OUT
Date: Sun, 13 Dec 2026 16:32:13 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: Alex Shi <alexs@kernel.org>, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 0/4] docs/zh_CN: Add four process translations
Message-ID: <ax5XQjaKTkFrF1py@wyuan.org>
References: <20261130103148.3774-1-YikunWei@126.com>
 <20261212073757.4-1-YikunWei@126.com>
 <20261213082609.4-1-YikunWei@126.com>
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
In-Reply-To: <20261213082609.4-1-YikunWei@126.com>

On Sun, Dec 13, 2026 at 04:26:09PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Hi,
> 
> You are right: v4 was never posted to the list. I prepared those changes
> locally after Alex's first review, but did not send the series. I then folded
> them into v5, along with the follow-up fix removing the ":翻译:" header field.
> 
> So the "Changes in v4" section in the v5 cover letter is misleading: it
> describes locally prepared changes, not a version that reached the list.
> Sorry for the confusion. Please treat v5 as the only version to review; it
> contains all intended fixes.

Sure, that's okay for me.  I'll check v5 soon.

Thanks.
