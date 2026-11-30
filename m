Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000769;
	b=13xcgMmzfKkQmYKrwkDZXgUqmtWC7j8BXOZER2oZa1yJIc0N3TWiVDOhz6fHyvctlwcs
	 BBFMVXhzZa5c6MVl8PL87DxmnwFVC22igF6qFbeOaSvJn7+6Ki9EmpC9cwlBtHaPnOPpt
	 mKPJXjZZsGDLyPT5CdEArMaQfy5rawCwcbInovgPti+A461gAsLvSgEJQ3GFKkGo2exvS
	 c3+x8D0it9GzQcGm0wyrq7GtNP0fZ6tNzVRmKqFe1F2ITZZtwaKWypnOThZhS/oLHTxFi
	 JR/qMX4sjiKFzXY0FjFninsdJPjqXPhmIJQA1K9ujM9WuiHscBpvSVk7lTnw1IjFQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000769;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WKD0NOGxHFrUf6V5LSPCncSlub2+TKHjbjY8NIXWa+c=;
	b=E+jO9NP8Vw9LHmScWrR5T+9jbMKl/D/flOHOvgeP/nTToFWwyJr6VLhfxySF8oeRq2ET
	 K7kKKw7qqYYroXHtNUv+1UqQp5ch0WReLZF+vYF/C/hkmW9FP/HvoJ2gm8oP8nJwlUqZd
	 QZFvsU+QwGSFcYQnqNm5Cg8hc40F8/ZD461Vj/jfeZQP0vZvq8wQgpBOME8WSOJ/0UHTd
	 Vo09lBa2uwMfrkX90nF6Cyv7tNJg0ApIvWkGnqlv9hKPVpeZWdihP/DdJF3NXXpII3jdj
	 0vVGbNx7C1MKcOq5oGIKO+CrYq9lo6MaC118LaR0HaYy5s1T7BbB5Wjl5H588D6mPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IB8lERjT;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF64606A31C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 01:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF64606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IB8lERjT
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v/zCpwdtrNpLnNRxt9cLxCqzlki3uCBi95/Lhs9cv5A=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796000765; v=1; x=1796605565;
 b=IB8lERjTnX6wBl70E0ByCqqx6+3yMSX7AuEmHd/0lyOqoy3yfPW3Ji60bgTGLMM6f6IFyjey
 kYVbOXDAkDo9f5I7nmS3PzDLuCDEGYFQFbB/ZmXioxTyCdr5Dpcw7vqZtihGU66HdlzPe9Quz/s
 sfoZ1QuRWBdMt/RpLgucDPm1C44hNFpXDR961HXsxKEsDiNnKtZuEqfDTorWCT4jRuYOgQV1Bkm
 c/hpEEOdNmLWXKXR2jMTtW/0Z8Pe2S0ZqshAewNAYBd+s4gP7PsB3Nq5G6eCOrTwB7QkznLgikY
 ai+hdgqDcBU4KU6n/7iC/GavZyRK+bSmJb8HRszCFJb/w==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e0c400a6cda3da1;
	Mon, 30 Nov 2026 01:06:04 +0000
X-Mizu-Trace-ID: 9e0c400a6cda3da1
X-Migadu-Flow: FLOW_OUT
Message-ID: <57b455c3-337f-4708-9048-bb53c4171889@chenxiaosong.com>
Date: Mon, 30 Nov 2026 09:05:56 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: Stefan Chulski <stefan.chulski@broadcom.com>,
 Huiwen He <hehuiwen@kylinos.cn>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>,
 Gil Benamar <gil.benamar@broadcom.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn>
 <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
 <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Please see the email below:

https://lore.kernel.org/linux-cifs/ec609ac9-c250-4e38-a0d1-9f7ff5252436@linux.dev/

On 11/29/26 16:20, Stefan Chulski wrote:
> Hi Huiwen,
> 
> Any update on this?
> 
> Regards, Stefan.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

