Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=GEsWrBsmd3+aZm9X77yOGtGh6ks4as2AHERsbJHkM+p2OOx52s4YUEsGEO7cZ5UwPLP/
	 k17zqjuhpx23vyyCQd6aBuoICUAxGWLvFbR17rPLAbznj9lef5AyDd+nkzBQAUSMjkyja
	 NZtxRIzU9lBT9nIzlo7z9NHYCfz+947arJ8RdpNT8yV/eFmyVjHzwgPa9aXbv9EZTd4QO
	 rG5nRIuhaAZVIDCL0Pnyqf009gaLFlp6StYDrSaPo1vfnlQmDaF/XmZf+mucOe0zGzRx/
	 VM1TqolPhGR2agVePJZiy4vOPs4fIaRrjeFpiE0low2ckCJXNRSIccK+mAC/lF07ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=SiwCkFYWpI515BzOQtmg3TfjDV2iXLM77oRr97Wi5EAi/RTewskroDv70Optr6Q1sl/w
	 DIy9ph7ZaaP7mOcEvVIq28FScJngautUdbq2sWtlJtkYYZpUG4sQGNMOUBv8txKQZawHn
	 atu3ta4aHKV602mW7UuqoQHHa+Egj+BXCwR5ptKUyH6loyIqdf4910nVFAGpontMKuVtz
	 SI9l8us7YzmyVH4TIJqZgWNIjy8061K7+9z1noDmIMYPHLT4Ke/IHwmwCOe3GQrhg50OB
	 sxzz6FQbywAya92Q4m1AD7wRo5HAhJ/p6ZJ/iDsK8T/UmLjPfzZtmWch9XAafhwTESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CB6606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04e3bf46dso18134175ad.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=epuweiacemLCbidC/t4XVGE2lGEqcuOQbIcqonoYSVItvAeqpbjd1ib6M+tmhjEVOV
         RFxVpI6kM97xLw1nt+n39F5tchr/baYw+tDk/3fX4CxWsrlUIrQF8xaZplyDHPW6LN4x
         EsuBSL2YHacv1cUBnNnD+E81LE1Oc8r0psL3QE7mj6bNziSWF3aZJOJRzJX31XGl33Fd
         D0HGCEXuaK7Xf9w2gl+zEVRUcadOmOF4U7QSBxZTyTihHQp0Qv2akLts4gQCrJSSBfeh
         gIBeuwj2Il2Ai04M30RN9m3zFSWtsRwXjDwnx5sD77E3yMs/hVcShmaSYwhpWK9x8NyE
         Vjhg==
X-Forwarded-Encrypted: i=1; AL+hErEUdOKGx7ZQcI3obl26AJG/vAbs7SEgX8yX9oiVSZRQ5hqqGzjLRmICqKkh+ejreSHm2hpei2ioU+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzWRTPli0TajQIuBEXNlU6fRarsKnjyCbu0OD6thPijQP+hIyU
	JOZ83Ymd+Ys2oNBEyowjrKRqQtrFQl1GCs07hpfXMb3vlL+TSIE4M0FV
X-Gm-Gg: AZFdTZfqYR7BM8jDH2Htg8q41TyPt8VsTcJpcI/9VBs5KVkhLWQ0rcsDuMR2w4mC4FS
	gHvfjb9wf1mKse+OIEtdDKOvHRB6p+6u3xpuqzrEooLLr33/pDjjPYDEPQiwg6wabuhELKV7F26
	OXOwWjgu1kuLcLhH3VnRSsBBjy49VdC6S47oTfMfrahTTGqjqsRHtA2kbmgeVjQWYqrT4Lr6gH2
	4wB9kxFQuEMWGtTd8KGMm7QUUfkYNqsa2wjRQOGMURqLc3voOlmD6uv1o0gncdJF+YbpnIUFx+m
	a4Al1IITlrLMAmXhgGuBLtWhl7J82A9SHKxIh3fLClOSrxObI2onlJHKa0Fg2m5vXSvqUF647tM
	LBCnq5uJ1MMinX6k+asUMMm6/fEAoZLYP4T84RJMlK8mF6oKRUVMPeDqGs/UIft71R3sxX5i09o
	M28M0wDosdKSsxcMkrBrbM3Ny32zgXaXIDtt62fmt7g5+mpK+8HpBlP3xrbeHd2vMMy1rUT6GoF
	ongLm8pHR24nMH1Lz0+m3YjEC+BSXoB2mI6s5dZOSRG/2u/qm+ozGxN4Xd5KkIunpSqwittTqix
	2lg31G76STQEANqIa4QVQ8q/5kgsH8YLceWGLIrJfBaa0IUL8ok=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
