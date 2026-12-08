Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704906;
	b=jzp1sOzvma5rWZUQzv9kQ9GEe8TCaMmEjwbWRnKgYcIc51d+Yh1Jk1wLa3S4ZYIVDyGg
	 LOOdQ43XlHU1S02Of3IHtmrTi2t/F+j1jn4aOm/y+hrnPqK1gWYj0ptQ1MHoczzqRmQFW
	 npsdne/Au6Hh75qx/mmxdYg6OrxojYZxzeDqt9xCUxSzmsrli7BEQyLpB621nB2JpH9dd
	 QTzfGRfLbjG2y5CHiR004w4n0sxma0nLmpf1S7/mhWTP7AAC+DI5bStLLZRJqvZO24bps
	 6N32TZ3ZGh7JjlnV+4J3Bg31tmTHteN0jQmePQ4FvL7N3UNXcMGUx6aLzvUSdrxvYyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
	b=KMdjJugZGnVMHvb4vSsW4OYcYlgOgL5SQqCEZU59Jw434f4MMxylTrGU/ahG4RFP8BD7
	 x6wmJ1bBgi3BguGH4Cd+RCMQcDM7ELuPIYr8vDUHWTI8XGrewIqVuDrrPqbMwR3zUVxJ/
	 LFkqHLVgSCV/RuwsGogqaXEAgRUJ7F4RXn2IKK8NsTwTWM2a6mnFcLfYoHG6UIOTNw6q4
	 piVkDd4GWp/1WNxZMbmClh8pOb3x9eKnIOIjCg7tZjimuYohGrMsFggthZSJ6NJ0OPq8N
	 bFkAYVnXlRGgVwp2U2J2ZkVmWbJxNp33a8XHPNjIftfAnsakyyf4RDMNut5cQK/xmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E39606A32F
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6798eb0d190so3082882d50.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 20:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704905; x=1797309705; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=ONCd639d15fF2CHfBnUxzfwBzhlSJtRp07ImuGO4jGvRRWzHrh+12phvLTluAkYqJ7
         U/wPh+zCJnSSSur/ysCXThoSUpuONrtxNFSQNyWek1AQoDo7XHdtdKlFFcYl3jUTebKz
         Q7K0oI3kqaIby3qAHNarfzzocMzkCKDXK3Bk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704905; x=1797309705;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=AdvKv/TCwOuA5zdb8hGDYhX+IdCXImudTc53nKdjaapWMPcuSsU04a4nBZP0Z3izOh
         EgZlbkQuUip4YgUC8xaSTCRfqAMK8tP3YGjuzXabT0eFq/uXbiyLnGgm1InpCNSptymL
         hzo2UzisYbr8cLcQL8cloJ+Ada1VKWiSVqVDsyscyPFp8piznjnlltDmtNQ/xRnEtVeg
         4FLdVqWOcQBn593ktRqDhB+/SDRF8UA9eIqqL54ADGDdsPQNaFCwI6EyKzo3KCapqQSf
         f9XVonamDfOpJkj+mD9vcKIMUa+KVN1NIRB2OLUmw3QdWJ5itKPT7PoX11vmkscCS5Js
         aaCQ==
X-Forwarded-Encrypted: i=1; AL+hErFI+AthsjAjgGQ8VaFBFRXEEfGgHH3B+ocj011p2dabtU6pYNohQgF4DhAaGFcUcm7wm11pEvRwjn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnnYalJ3hCpaCD9EsWJnK05wL1Zgh4O26112FgDRwYU6h+Sjl/
	e1QMZlSdYlzZVMHWywD4YLzR6UqOvBgHmE+VwUz/P49l/IgmiCTfSmgzps17OzyNRe8=
X-Gm-Gg: AZFdTZdDXPi4My5mJIhuVvG6wMXmsWwP8JwKLuyLZ9Hle/5rzzCsetnEkFFiMZ+oetY
	JzYvTxKMw6P4bjNbL6pEH0sfLxWPmxlNNv3J6Dl4B2Z7CR/q18JJzokLOAMa32H1CCn0KNgyRGV
	GZnsNAfdrmlawRxmZYi+zXNa062qNDl+9bSHRz2dq58Pq90Hbf7irPz7qg7RnVt8/fhy4XM520B
	jVradzy8dWQLBUHNZ3I1A/nlBTFHDh9qeJ42Gsx0Fkqs4uW7C9meqzuJ65SHjr7eWsY+hlL/IS+
	eWWqNkgu1rAt7U6VXNYR9iWMS0SCEkZUda8C1b+u3PCRPWPacjEJ+cu1UWrTsvNGt9wMKiJalaQ
	M3oRO/2Q18vXx+dk74mP6J9CArvqBRUz30oGsoqInDKcZd45hGk63KarYUa7om9QWi/Ms+Ppg5f
	I8FAiNH0eg6R3DM4S50geWigCTeY5XL5EuQwTspm6JhDilZ6Ri3qICJ+aNP19H+f38u+QSjEMJl
	vp8nIerUpGjFe8BbUKsXE6jzrSBbl5U13e0jB3zyjV5JkxbiwfTDm+c4BtamKWmVKt5D4Rb0o7j
	zIhVofhIfkYzW8jxHk0J6bqR74+ID8C8UK2raWX3d2yQUk6CCgomSVoMVNq9oW6gVCskB5DL11T
	YKicNQr4Qm2yvJmvwHQv8cH0J4zZL69I5GsxvY6c8lrD6I0xiC37Qr0RRDdWIym/tKrzqilH5+o
	7+JsE10OXVx3YO7dFL3qTw7j/79Ia5sVf2SzRLQrECSl0vPMNuXk0N6X997NsUJlUPAx5GP7mS2
	2WDyPFkVIUbgAAIa0RDWlU=
X-Received: by 2002:a05:690e:4790:10b0:67d:af72:dc1a with SMTP id 956f58d0204a3-67f72441a42mr3290915d50.80.1796704904621;
        Mon, 07 Dec 2026 20:41:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm5777413d50.10.2026.12.07.20.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:43 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:40 -0800
Message-ID: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] docs: coding-assistants: Tell assistants to search the
	lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change. If
you don't like this for some reason, let me know and I can drop this patch.

Patch 2 is the real patch to tell the assistant to check for prior art.

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 27 ++++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

