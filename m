Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879416;
	b=MyG63FYhk8EHtqsV5udr3VrYmo5t59p7ZL1+X+vZzUDlPzaxLedSLIvX8GWToY+m51Y9
	 qg5DTKi0xcLv97u6F5iHiR/dxQ7v0VxlS07ql4NTNj0dELixh/Qag1Y/p/uPtVsL9DInn
	 EgLRQbT7O69rbbQ1Pq2XLhVfUtyQnzpFOmdQYuCdJzVFqLfOzRF8Pn0KIZNkYn3pADYty
	 8o2ML5HN+oEiBzCiFrUe/ah1IhGnj9DqdV9t3LPwYsMQXgkbjoGmlP3GIWp894qeSJjOy
	 LHtIgTH4lb9ocaN90EyUyAoSCZqm7eXdDdjG14gw7SHk/xZKsc9tKjdkNGOfJI4Lhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879416;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zwolBqhWFiONKhC3UQFRPFK0sqP0fOThq4a7odULLis=;
	b=YW0Wyuym8XmQV2A9lT7Iinp2AVOx3iPX58MR15RSIfi4ttthagiUw9iiNJszoL3Pv+hf
	 2S3nd/D0x2HQWY8hRM8506TMC9rEqMHMjFlQVtGzVpBnJJUcT7sP+y3RZwXhj50zE5a5/
	 PYx46r58FRpRUwXNbCmLehTwlSOIVN/+/AUG1akjofBM1fWdooMDdysNJowM+IpvKRNtw
	 r34Hknc2iG9ORRB6y/89DmZQpzQG1b0cXudoowCbXZubGivSO8d5N7FYnQWSjw3zFG1MI
	 7DvwPiPWEZojnfhQAjG5M1G6RW0Z5z3M49tlJfTO6uTY7SFDiVvu+ZIrZXyFw5Ucqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=neKtblZX;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CCE606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=neKtblZX
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=37r3n+lwzf8/icpxZeSLQmOZbaogyEIRK7ak55oToXA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796879413; v=1; x=1797484213;
 b=neKtblZXfdUbyCdRIqxsxlRZASkwls5/Me9eCfGGH9zLqTlZa6V832m1iGNnhIRuXtmDGUip
 rGRUaphMp+2ZEFOnWWFWNSNH3JAUN4Yp3yqGNSFe+Q9s/r1S525c4dz3Js8/fmfgULsm/7hQz5x
 elzPLIqI+FUac66iDx0UL/ShzV02VKdQdOdGZUN2n1ZFpt7OzkxqKsGP324DlZ7nkeXlsuFy08n
 fJK00hljXoESlKo3PRY5JM5wE/Jgp7Op6mjl+CA5dL9aTlap+37LqfC8LXaQlQSLmbbMZpgpnAH
 c1Q/hmUdWlBkIIjI+k8qzXzuwdVeMkxOFtcEhcNMtiKAw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 82ad0cc57d50b13b;
	Thu, 10 Dec 2026 05:10:12 +0000
X-Mizu-Trace-ID: 82ad0cc57d50b13b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 13:10:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: spathjonas@gmail.com
Cc: linux-doc@vger.kernel.org
Subject: Re: Wrong source directory in the kernel README
Message-ID: <axo0KL8_HZOkgiMs@wyuan.org>
References: <CAA4DDzcEYcSKFGgBv8zUBe1PG08Db-0Z7wepyepzcN1=+E3LgQ@mail.gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <CAA4DDzcEYcSKFGgBv8zUBe1PG08Db-0Z7wepyepzcN1=+E3LgQ@mail.gmail.com>

On Wed, Dec 09, 2026 at 07:20:31PM -0500, spathjonas@gmail.com wrote:
> Hi,
> 
> I noticed a mismatch in the "Installing the kernel source" section of
> `Documentation/admin-guide/README.rst`:
> https://docs.kernel.org/next/admin-guide/README.html#installing-the-kernel-source
> 
> The instructions show how to unpack a `linux-6.x.tar.xz` release
> archive, but the cleanup example later says to run `cd linux` before
> `make mrproper`. A release archive such as `linux-6.18.tar.xz`
> extracts to `linux-6.18/`, so `cd linux` does not take the reader into
> the extracted source tree.
> 
> Could the example use `cd linux-6.x` and clarify that `6.x` should
> match the version they unpacked?

Cool, please send a patch then.

https://docs.kernel.org/process/submitting-patches.html

Thanks.
