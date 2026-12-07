Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632450;
	b=y3FMNlsJTPqC26p6SAxYk4s0fW/yaZlXDXcJmV1d9m8pC8PMc5Zq4FYT48ToBzbmHqPd
	 f57ZeYPUa9oDm7kqjMJMggauzwKJZYIAfeV4zSN9VR+BENoS0Ah+7CyZL+ofFPWc61YYW
	 S164iiWK3KOwEtZx67yeplJO4EwOv86rW/6jxJrADxZnRsSYexQDrc+2ZQ1o2P+cKy+gY
	 ke45Kjliz/psTxArRTVrpubNDl1tn2Ef/3YTZDhM2BmogN3unaWPDuFGOJZZ5IJjo6sjB
	 ldHZ6y3xgK/OxSSu2sDsIRAWYK552YdXhl/2LbqMGXx6LgV/BMqEtPwSGpuStjtxNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IoSQnOp5qwDJyu5MC+Zlq6pzBKJZHaF3VdSpsSH+/9o=;
	b=O4aFMNzhQ89ceo0p2xX+QI6M3QsacOlMN8rTR/9++wIyHjICxsg2qd5tcA/mYzcf5hZz
	 HuQzDc0OYyQs8fQHoCDo2p/F/t5yeekk+dMnuDBJEF+GNsZC8vYFWT7A/m8sZeeDFTlzm
	 k6jW4rAhwEaI8RUPBEoCtvnIQUDbuMnggv2Kgt7/CEx4esjfb6vPrq6IOacZPogkWb/TW
	 CTluZ70pc6LULDuhiNDFFJRYt3oQCZTDO10dVVbK0fCRukounTcG+FIjXGVDTvNkZ9gEV
	 Wfo7dpJtnE5Hh3mGM+1AQjSHDySrtuS3ZpsX+yLreeFgGju2rxo4CDdBIoCIjD60oDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmFl7haQ;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF3B606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 08:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmFl7haQ
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1522660b3a.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 00:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632449; x=1797237249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IoSQnOp5qwDJyu5MC+Zlq6pzBKJZHaF3VdSpsSH+/9o=;
        b=qmFl7haQ+q7NsXyeULQUrzRKCwQPtWZ1EisBtKjIvCk2kONc9xEwEhYvrceLNGOFW+
         6vy0qQ6CrgBqL+0NcYYCylAHSlp3yZpFooRq9OftvMwBZiMzCNwFtkadTBl7jA8dQgG0
         YJXNeAahX2/sk3T5bHJYGXyWgTNPDXzt9PjnhTRUdYQKMI2leYQCJv9fCPDfzkyt/+f7
         VYQeCh+YWOKswCMcyVdIsqZrtJB6pEneho+dM0QvdVZ/NflBNYs5YUUDlxYcRepvj4Lt
         Xsff90AIjHKiJH3M3PFjQASYZtK1HsQQaqn4psiDQwcwIJRlZ+7udjdqdJxuBd/3upzD
         +dGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632449; x=1797237249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IoSQnOp5qwDJyu5MC+Zlq6pzBKJZHaF3VdSpsSH+/9o=;
        b=XrQQD5nPb6a4ne0AuMo4GN5onitDc7X+H1ucSbUS7is0GL3oN376b5sRWhzYHZz5iq
         w/EA2IjWTRoquWigLFpPFiq+fiztQhIrqhRlIKWXDYTmq7tLWdEOilDACrhvky7tYxwP
         NyEI5hQ2DjDGbG+deDSmKiywb/LQI4LkTwlRwluTQ4BGSziWFvYJki4A6lgq97mFX73H
         YLRFn0yNSWgnD2VDMLduCgUOG9eomMlWR+ZJY9WqBXPRt/3WsBhhjbLM7ZyXmeQ9cv/D
         EX4TEqumgPMGqgDXaRHSEkADidz5yQmgdQy8zGG2CdNcMznGrHci+YFptLB+6i8bp4PT
         1+dw==
X-Gm-Message-State: AB4q+uFULBCsPagyDqfdEFLYJkiQjeEX+qfLisJHmPvw2SwI42YAqUGe
	U+qH0ojLhT0zNIaUNpjdq3uPSEsRmBqJxdPiHotaFgxrmSdzmQD6SutUteJyHw==
X-Gm-Gg: AZFdTZdZAI+BimbdpQ/cet855RVq/DXvtiqAFz4pg9tANbpLezB0Jwmlo5YXk79rHNa
	ynxByUAeQQCKQzfYnP/LbN1jtzmg1k29jWhP0JxTpfBhoIpahhWJcqPA+/yBZLS8Uf8+NLgci9G
	eHo69ocfyeJOq63vUlrQ8Xe/SpVmg+U0ERn3TAUpwaPjOZ5fIaCzsjpKHwiK0UkOurOFK3ehTFe
	p8XsGwHnwssur0u5d74kPnCq3oPcpf7eXY1OSFZfjsPNO0r13pLCqyqB2qGRC4v+EHKmCTiUTM6
	EdZztwCoRz2aGT/UB/SMHpJPYYlFpN9/MFytCBvDdeZIJhOicfh47B2KuY6TnG/bHdRwhk74u6w
	eGScUSzxwLpbhwmyfaQdtvpdQWy5oJ6mHZmHHMPlqqfa2kKL/fA/W8fxsXYmEWNmAJGL5Ji44RZ
	gHsBCmyieAxCQfoodaP+3PhJbGxwHpKCUIU0WxHzGM/QmBMOTv5SQVpUocljFN32AYkm7ndvJ2n
	WY7fOVOq9L0Hgm4dXn+uBSj76sCo799EzaghxMgTzoxBibgGyPNuI1HN14OZEJjTsnuM0PY6ePN
	h0DRduWPoDn4icQPWnN90THgopqLSVtFnJopjEfSR5ORbNB3locMEQAzMwfjCXsfNBXx2zdF
X-Received: by 2002:a17:90b:4cc9:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b5e06241bcmr8944303a91.41.1796632449045;
        Mon, 07 Dec 2026 00:34:09 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm22149014a91.7.2026.12.07.00.34.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:34:08 -0800 (PST)
Message-ID: <d8993f79-9b17-46ae-b7e0-92fbe80148f2@gmail.com>
Date: Mon, 7 Dec 2026 17:34:07 +0900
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
Subject: Re: [PATCH v1] docs/ja_JP: translate submitting-patches.rst (base
 tree)
To: Akiyoshi Kurita <weibu@redadmin.org>
Cc: linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>
References: <20261204122459.372971-1-weibu@redadmin.org>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <20261204122459.372971-1-weibu@redadmin.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dropping Shuah and Randy, as well as lkml from CC]

Hi,

See below for a few comments.

On Fri,  4 Dec 2026 21:24:59 +0900, Akiyoshi Kurita wrote:
> Translate the sections on explicit In-Reply-To headers
> and providing base tree information into Japanese.
> 
> Preserve the original command examples and reStructuredText markup.
> 
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
> ---
>  .../ja_JP/process/submitting-patches.rst      | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)
> 
> diff --git a/Documentation/translations/ja_JP/process/submitting-patches.rst b/Documentation/translations/ja_JP/process/submitting-patches.rst
> index c98ef4b5b527..383f2212e739 100644
> --- a/Documentation/translations/ja_JP/process/submitting-patches.rst
> +++ b/Documentation/translations/ja_JP/process/submitting-patches.rst
> @@ -892,3 +892,87 @@ From 行
>    ...
>  
>  適切なパッチ形式の詳細については、以下の資料を参照してください。
> +
> +.. _jp_explicit_in_reply_to:
> +
> +明示的な In-Reply-To ヘッダー
> +------------------------------
> +
> +パッチを以前の関連する議論と結び付けるために、
> +``git send-email`` などを使用して、``In-Reply-To:`` ヘッダーを
> +手動で追加すると役立つ場合があります。例えば、バグ修正パッチを
> +そのバグの報告メールに関連付ける場合です。
> +
> +ただし、複数のパッチからなるシリーズでは、通常、古いバージョンの
> +シリーズに関連付けるために ``In-Reply-To:`` を使用することは
> +避けた方がよいでしょう。これにより、複数のバージョンのパッチが
> +メールソフト上で管理しきれないほど複雑な参照関係を形成することを
> +防げます。
> +
> +以前のパッチシリーズへのリンクが役立つ場合は、
> +https://lore.kernel.org/ のリダイレクターを使用できます。
> +例えば、カバーレターの本文に以前のバージョンへのリンクを
> +記載することができます。
> +
> +
> +ベースツリー情報の提供
> +----------------------
> +
> +他の開発者がパッチを受け取り、レビューを開始する際には、
> +そのパッチがどのベースコミットやブランチに適用されるものなのかを

Probably:

  そのパッチの基点となるコミット／ブランチがどれなのかを

> +把握できることが不可欠です。現在は多数のメンテナーツリーが
> +存在するため、この情報は特に重要です。前述した
> +MAINTAINERS ファイルの **T:** エントリについても
> +再度確認してください。
> +
> +メンテナーがレビューを開始する前に、提出されたパッチの品質を
> +確認するため、一連のテストを実行しようとする自動 CI
> +プロセスにとっては、さらに重要です。

Not easy to follow. Probably:

 自動 CI プロセス（メンテナーによるレビュー前に提出されたパッチの品質を
 確認するための一連のテストを実行しようとする）にとって、
 これはさらに重要です。

> +
> +``git format-patch`` を使用してパッチを生成する場合は、
> +``--base`` オプションを指定することで、ベースツリー情報を
> +提出するパッチに自動的に含めることができます。
> +このオプションを最も簡単かつ便利に使用する方法は、
> +特定の作業用ブランチを利用することです::
> +
> +    $ git checkout -t -b my-topical-branch master
> +    Branch 'my-topical-branch' set up to track local branch 'master'.
> +    Switched to a new branch 'my-topical-branch'
> +
> +    [perform your edits and commits]
> +
> +    $ git format-patch --base=auto --cover-letter -o outgoing/ master
> +    outgoing/0000-cover-letter.patch
> +    outgoing/0001-First-Commit.patch
> +    outgoing/...
> +

This and the following literal blocks in the original have recently
been updated by commit aec75188eb36 ("docs: submitting-patches: use
git switch to create branches") which is in docs-next now.
Can you incorporate the changes into yours?

> +``outgoing/0000-cover-letter.patch`` を編集するために開くと、
> +末尾に ``base-commit:`` トレーラーが追加されていることが
> +わかります。これにより、レビューアや CI ツールは、
> +競合を心配することなく ``git am`` を適切に実行するために
> +必要な情報を得られます::
> +
> +    $ git checkout -b patch-review [base-commit-id]
> +    Switched to a new branch 'patch-review'
> +    $ git am patches.mbox
> +    Applying: First Commit
> +    Applying: ...
> +
> +このオプションの詳細については、``man git-format-patch`` を
> +参照してください。
> +
> +.. note::
> +
> +    ``--base`` 機能は git バージョン 2.9.0 で導入されました。
> +
> +パッチの生成に git を使用しない場合でも、作業の基点となった
> +ツリーのコミットハッシュを示すために、同じ ``base-commit``
> +トレーラーを含めることができます。
> +
> +この情報は、カバーレターまたはパッチシリーズの最初のパッチに
> +追加してください。配置する場所は ``---`` 区切り行より下、
> +または他のすべての内容の末尾で、メールの署名の直前にしてください。
> +
> +ベースコミットは、公式のメンテナーツリーまたは mainline ツリーに
> +存在するものを指定してください。自分だけがアクセスできる
> +内部ツリーのコミットを指定しても、他の開発者には役立ちません。

Thanks, Akira
