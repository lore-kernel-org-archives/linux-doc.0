Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097380;
	b=SmRn4blsAJTBnYKjH8bFBFtHTj6jLYUly2uoqqljJv0xBHFFjo7H5n6cC05zyQqs+Zz8
	 YNsBbOnIZzRUHJJZGcs/dUXhYV+EMQJ58MmPRMYp/DNWguuOxkg0T9TBahMUmCQHfkE9B
	 R8k8SkFXgQMMHB3j2d8iYOZ3y1RkaHQgFl8VcbpO+Wv2ByqQOo8nVNzWDg4+TOTKycxDW
	 n+MaNoSJl6EZnNhHBSzGN9JoCMHUT1rOvPf7GIH9O4Yb/fKzObhTscDiX0pvLmXFVaDH3
	 TqPs6dZE1k8iTP/8Io/zyGTAUgaQoB8jFkOMaSTj9KFZE9mef6v1Yv1bHO6N7wLsiQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
	b=MM8OZ2qYAIX3gTMZxunm3CHGsedO5fGZF38qlGVWGCRmi4/FysP6AcTzswRVwMlnBaDV
	 CnOjyuFZ49kgVIL8O7FrXXcsGy3KCl/83Z2NA0lVlfuCr3ArvPMNdBn6Dc1Lr/D07Bhw3
	 fyMjOGlHBYv2URUAx2kP4DH8s9uOaS/RwP+T5AxOd3obiN+caEdIoMXJfMaX1NEbJwSgS
	 IGKqZJFAgf6RJ2DU3rddaWdFyCvt5TNIuOTWBZpqT7E/oXg1MOru6sP6PKKaPxU6v8Q3a
	 +JaTIzzZu29PJ++g4axQMxrox9sajbig3wbCeldL+Lh0EF7JWdQExUThH379UVzDKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWGNONUw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7511A606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 03:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7511A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWGNONUw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso15524964eec.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 19:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097379; x=1796702179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
        b=vWGNONUw1k40Hjn1v3/vBvtC12unjCbFOXKbtuJFtFiE/v7r9NaTBBYAW7FAuE8kdB
         lBYtoNRdQh5D3irImtpO5RMyyc+Uq1FTA2Ji3dvdjB1606kqH97RBhrUUNHsGPgyM1ru
         aGDrqMlMDLjHNA9tOp7wYQ1R9eKA7oqT7BdebyrOy/rQ6EUiMVRpGXuh1zBNuawiWHis
         mTAF7qCjf4lmN60COET7A5OQ9Ug50MWC7GaNfjX0e1waJHRexzRyL1uZICkrp/mQe8FB
         mG4gIPtsYOiWmZzoLAwVRBUTVqxIPq3ukCTVvSTV11Hn02SADx5EtSO1ZNngg8n2zQm+
         +wXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097379; x=1796702179;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj4iL4m6WaEX0TfsgFHCGG/m7Q33mPmfnAsog3dby7g=;
        b=N/hUf7qUj5SxzRVAOWj645YW8E4swFz9F6MtKwy9gwRpLvTPexkPzkdP0KB1BxlPDc
         0eErEF2KCDLzT3r87df/U3AbNb/XiNInPew7a4A44aVDvxdfHVjlJwsKIPa0dNk1bFIr
         pCAlQUXakZiwUzdy08xvKkqtDZ9WWTf6bvn4T5DQdcs0DLy5egkeyJBh0e8un2R4wUO+
         WsVoVO17PcU/1Oz5KBcVU1bjhDuCjv46yybOqIgR55TIX74GkxgxiPzo0lOHDx9V9dKB
         ktmaOWcHdj2P44cDKReWltPqomNcW9BqEDlv4ZfS8+KzMEkTtkuVRNJ2medU8gYqapLZ
         QnwA==
X-Forwarded-Encrypted: i=1; AL+hErF/+IUxeYkGKv9Vgv/TjPvxVRVmMXDuVME5wOi0PBn4ZZjKjwJd0A4WknVIGo4D31R3nSBk1uXz9FI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xJoDDQpyyBLqjO0uEhCg6f6HGel16IRzpbDDUTFJPizzVpKLX
	OHO46AjjjdOdTFPbN41n/2K05YcVytKuBcH9KY7211FO5l25wWZuTDXV
X-Gm-Gg: AZFdTZf52rvZ2FpiaouZfs/e1rOWXRW9K3DZBYCqPa0HuhYizTlqBOSsq5Zf1ZUUq6/
	thOhZX4V6I00WW0UDcTJD/5jdQ0vZvQOOuXwtBppzZNiYyY1Hl24/at3pFJUdmf5I6G4rDqh4ag
	pN+OLQAj4RVPcGgqNZ6Kfcbl4mr6s3dEOWUQCSujbZ0ZfaleHVgh8+49yYu+drJsaMTtggtdj4e
	mMMj8DxK7OohDIW7uBAI478uv64IedINMPc8B/ZKAjv9cw5e6vkntXMrwdR/3ttO8FDqTeDtOJb
	TvEb7YeL43iolhJhO5wMG3f0LtPjRdKRMoXY2zaJj1yCw6zS3xIwLH68LB9vxjATrIHJU1IUmFg
	mDMUGhBfBtGrodIEIS6A9j5euUBQ4/HYuesMTAbz6pQ11sx8JozQsNxWv8hOrxh14Xw6NZXZRzf
	86XcfSgn8czZ92CvOY31QL4hDm6xJZM2BWIJ2ZNHTKTM1hisUOnda/TtnivKwpNOBnPMsNfwWA1
	fXTZZ2YpsUFYRHuDQoit3UNZrbCcrcOake8BV05cxELVvtN3jTq+W3dOSB1S3b234aIWf2zZpmt
	ifpNnXJ++1EkahTFz1g1oImMltdL9F5EvFZg51F2suMRnxAC3JMjzFjr9MUZt7LybRRnDW9M
X-Received: by 2002:a05:693c:8210:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-386b0f2fbbamr27919594eec.18.1796097379422;
        Mon, 30 Nov 2026 19:56:19 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm46500319eec.2.2026.11.30.19.56.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:56:19 -0800 (PST)
Message-ID: <24c590d4-96cc-4c8d-ae2d-d6435690d807@gmail.com>
Date: Tue, 1 Dec 2026 12:56:16 +0900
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
Subject: Re: [PATCH v1] docs/ja_JP: translate submitting-patches.rst (patch
 body)
To: Akiyoshi Kurita <weibu@redadmin.org>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261128050834.865751-1-weibu@redadmin.org>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <20261128050834.865751-1-weibu@redadmin.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Sat, 28 Nov 2026 14:08:34 +0900, Akiyoshi Kurita wrote:
> Translate the sections describing the From line, explanation
> body, backtraces in commit messages, and commentary into Japanese.
> 
> Preserve the original patch examples and reStructuredText markup.
> 
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>

Reviewed-by: Akira Yokosawa <akiyks@gmail.com>

See inline comments below for suggestion of changes in the original.

> ---
>  .../ja_JP/process/submitting-patches.rst      | 112 ++++++++++++++++++
>  1 file changed, 112 insertions(+)
> 
> diff --git a/Documentation/translations/ja_JP/process/submitting-patches.rst b/Documentation/translations/ja_JP/process/submitting-patches.rst
> index 49beeee915a1..c98ef4b5b527 100644
> --- a/Documentation/translations/ja_JP/process/submitting-patches.rst
> +++ b/Documentation/translations/ja_JP/process/submitting-patches.rst
> @@ -780,3 +780,115 @@ Linux カーネルに貢献していることを確認できれば、黙示的
>      Subject: [PATCH v2 01/27] x86: fix eflags tracking
>      Subject: [PATCH v2] sub/sys: Condensed patch summary
>      Subject: [PATCH v2 M/N] sub/sys: Condensed patch summary
> +
> +From 行
> +^^^^^^^
> +
> +``from`` 行はメール本文の必ず最初の行に配置し、
> +次の形式で記述します::

In the original doc, there is only one ":".

> +
> +    From: Patch Author <author@example.com>
> +
> +``from`` 行は、恒久的な変更履歴において、誰をパッチの作者として
> +記録するかを指定します。``from`` 行がない場合は、メールヘッダーの
> +``From:`` 行を使用して、変更履歴に記録するパッチの作者を決定します。
> +
> +作者は、``from`` 行と ``SoB`` 行に組織名を追加することで、
> +自身の所属組織や作業のスポンサーを示すことができます。例えば::

Ditto.

And I guess your uses of "::" are the right calls.

Please consider updating the original doc (as an independent patch).

Thanks, Akira

> +
> +    From: Patch Author (Company) <author@example.com>
> +
[...]
