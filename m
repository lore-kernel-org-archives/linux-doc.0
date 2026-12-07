Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671312;
	b=T+LbZM0/EouHWbdt3lIWx2jLw4hNhSZFHRayAglREKw9TvhR5MnHIYsImWF7Vr6+eMyX
	 hKgT3KZ8VPOds+x7Zpff506V01r7oMXluxXaxvQIG6bp86exTFp4iRQq2vqLifbI7PXtG
	 0vTNLFqUQuqAAHm/6b8SD5AewoNDPB5ojZgT5bkZUG6JNOtAAAiucgGPiQIIcVFOb9DQ2
	 98Uv1u5YX7k7VxXi/BHXwX94U5s7odfEOlUX79z10uf0uv4hjdffxYdrE1LrGk37RDsV9
	 EYvG8roanyE8Amkhybp49odMHSYZhybgWV4/GEdz90PQCCpVtoPQ8+EZG/cMeiK0f8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671312;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=tP/WGUp8zmLkelNxq94d+BMCtbBUX5W27M5/oDLCgLw=;
	b=TB8IlxSVgbh5lGUAE2rIKjuU8sELKfR6gKaaZh44SIRyOpy+LTbXhF8P+WFie1DkxzO1
	 n98DHKbELCRmA5ICUNnoIb/xFBnjrhCNYqp7kynlZrwPJ+SDY7LxPNMGYKJ154m4T3GHt
	 PTnw9/YzTF3VX82WFYKxbyQtTt88FRqXJAw/39pBSEVdPu11n6IJqdg6hs2+IUtz7K19+
	 w2V9MGMo8aobFYrcuQ50mOyvz64HP+1VgFw7cg9XWqW4Ox6N5DW+KIT6qwZLUCThaCAt6
	 BI9dOeN3Tk8IUS6JHfVX/SzXgD/m3gRXk3nU9hBUJr3rVkP6r6YxgLENXPTlojmMAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Ilnl3s3u;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFDE606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 19:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFDE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Ilnl3s3u
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 4A6F440662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796671311; bh=tP/WGUp8zmLkelNxq94d+BMCtbBUX5W27M5/oDLCgLw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Ilnl3s3uAA5eusIP0mjl9dnFM+L9JPIJbUA1Yc9O7vagwTQ6wA97SIupeZEafn5Vt
	 Lw6wPGi4ULwt9q52m9KaYtvJC/mG7KCMvQd+YVQJvUqwe7a8nFliMq0t7V2BjPS62y
	 jD6AzcX5tV3yXr4/E+17WipyudvO5subqApUdrdy6rq8mJFVOKgZ8mBdU3/UlM/XGH
	 68jIZJxxasfe9bfVQP2eReoPicEtbtC16z9syN+VHPb/5/BYXgGue5TEKl+F24fN+b
	 OPYbkq0VLxPe181+SHK/ZqUrYj0s6P554B/O7f7yHucb+o5nZYSOL1cyJCwTNmbEV/
	 THt4LXa9Jm67Q==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 4A6F440662;
	Mon,  7 Dec 2026 19:21:51 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Your Name <danielmaraboo@gmail.com>
Cc: linux-doc@vger.kernel.org, Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH v2 0/3] docs: translations: pt_BR: wording fixes and
 plain process index
In-Reply-To: <20261205191901.59602-1-you@example.com>
References: <20261205191901.59602-1-you@example.com>
Date: Mon, 07 Dec 2026 12:21:50 -0700
Message-ID: <874ico3nht.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Your Name <danielmaraboo@gmail.com> writes:

> From: Daniel Pereira <danielmaraboo@gmail.com>
>
> Hi Jon,
>
> Rebased onto current docs-next, v1 no longer applied. The only conflict
> was the new researcher-guidelines entry in the process index.
>
> Changes in v2:
> - Rebase onto docs-next.
> - Patch 2: list researcher-guidelines by filename too; drop the
>   indentation note from the commit message, it was wrong.
>
> v1: https://lore.kernel.org/linux-doc/20261116115605.174735-1-danielmaraboo@gmail.com/
>
> Daniel Pereira (3):
>   docs: translations: pt_BR: fix wording in index, disclaimer and howto
>   docs: translations: pt_BR: use plain filenames in process index
>   docs: translations: pt_BR: use "branch" instead of "ramo"
>
>  .../translations/pt_BR/disclaimer-pt_BR.rst   |  2 +-
>  Documentation/translations/pt_BR/index.rst    |  8 +-
>  .../translations/pt_BR/process/cve.rst        |  2 +-
>  .../process/embargoed-hardware-issues.rst     |  4 +-
>  .../translations/pt_BR/process/howto.rst      | 14 ++--
>  .../translations/pt_BR/process/index.rst      | 76 +++++++++----------
>  6 files changed, 53 insertions(+), 53 deletions(-)

Series applied, thanks.

jon
