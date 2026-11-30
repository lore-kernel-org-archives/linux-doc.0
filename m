Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008958;
	b=cnYpTuX70ZZSzNgkO/X9ZbciB9RnrfEtQRCQ3CN2L8UgxKodzKv7DcIpsVHARrsICl/0
	 +9EAWAlzB9uS6swCL8bQ3sv2bGv7TW5zMhbOcZK8aKC3rKZuiby93Bm9eI2IZxuySggOw
	 84XnLEU9lnu5keRh3gzFqkJrzNEYzEIP6blrUzY6V8dlidAhTk8exC9W069ODWgpPtivf
	 luNO3yj+fprnUXtTIGz1mJUPupQOHd93JcaAemomAWb1Mnx7lQYRsDcLEwBeJHami+lrw
	 OAD9dScEwY0gS5hruGKNJcWQlXiQm5ECs7OPXmBD55Zg8wGHizb04Yd9S3vo29ru7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
	b=Y7b80FkVAo4mhryTrDrUl4rwxIv9SFDQkE5rhRKcrZQpi5H9RMsdPAgo8hl0EHukf3KX
	 EokUmvPctLzVyttkgr/1kH0KhlJIPeUhQAPcImgmybNFrCYzH2itbZVhduzDZo2XLtjnt
	 IaPcrOQxL2e8DBRC9sF1cUUWqGhT/w+72GKMR2xCV/aKEuXiO2FiSRJi9K8ZJXIaspXQ5
	 /EI3kf87gZLrtJ+/pY6L3G5Q2P3wempBis5oDDmKq0s1KdUoNioLP4qbVKC69WW8qr76I
	 2IVwy8DgdrBy/P/Ii3LGffwTRo8Kxj+2GJt1f2C335oSQd6TSA4+yDJmMCojIbKHz1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrKttf7x;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6C2606A32E
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 03:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6C2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrKttf7x
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so85178015e9.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 19:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008957; x=1796613757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=jrKttf7x7cV9JNzjDfywxC/Rxt+m+NNhjdiX212Q/Col9lgWHqnjZftI/BG45OeT42
         5gZpip5kpTiDaxFwLSo4spHDdCIKd6vFqHjTw4Ggg10+3GQGfJkPk63zBjgfjMvTZoA5
         tsYGoldVCvE1PrWCX5vzDHVorvXPJc/7C7L994PExWlG/5CuLyshfG4CPnXa0YaD3PN2
         UhaJFfZ81dfe1PRmd4SsWRomrbnX68ucaZsdFRFmaSqZ2Q3p+cj//6ZSUoxlbZm5rDKv
         r1qQnRzBcFEhI2YdoO6sOqHJ2CxwKu5sRlBqfvLtVX5YEwUaDxQ8xMjogFJNYUMVoips
         YpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008957; x=1796613757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=vszDxCybamiBxeptemDxkV+MHfKVLX/jeOa5IzpbVorJZxM11nn8ksaTT41sMIgzDf
         8cXqi3slaFq9xCng26HhOud7m//0kbd9MTRxIp40wNPnn+RrC2GCFtWlrPY+Mu+Pj3WK
         aWtuaMrOXCEJc7jiVXSFaiBGErHvJQWPd6dDKlJt1K57fn1WR15N9x4+yoN/s8eAyrCJ
         FYGgAop2dWe9/iacPlYqz9ANY2OXq9LhwBnvdsAruH4BI2IyWvOC9zPawusccPT+vWd2
         NkF/Ec/bo0ZngZDdeD/w8ukkrGribS+/U7/6lpjYA0e1SHlni0sNt0qOdz1SDpw2GTi1
         4jAw==
X-Forwarded-Encrypted: i=1; AL+hErGHs3tvUOov2FFGfwhFEqsquglYaAIkdI7QZ53huIEAbZZE+/LUyU+Uc7XWpKGqSU/s3SoBxD//9QM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qUrzCtF0xA3syJKmuoMBRxhdUYLR18H7E4YGCKdhdzo16iiuI
	v5sRaCAKhvdem1EWRM0mb4iG26UqohLPlxricfboDHwfYGOmd3GtP6/G
X-Gm-Gg: AZFdTZf5BMDDyuzlM9NuhcI2rGyxQIHakiry7TqGeRR8VLo1hw7Ttoz8HvkTne8u6p3
	4DngwNXzM/MjP0aASespFEjz3qeolsslOuvV8NB008twd4pdu+WDLwC51vfac3wtK+XhoDuC6cf
	kxAuMzZ5UMymOUgTI6gNoPRQCacF690e9KCZ6lu49Ex8/0LVHhpUJzuooAteTM+evjwJUYjemZo
	TViMZRabmFC0v4qHgEtJoUALLD0rI3+O9/o+LNm/wFFTzIhhq7zJKu5+c67SImu6yDhW0mo62OK
	7GCYCtKiHnwlILsFFuZajlhRl51z8j/OC6FukTLibeQMpp7KvJ4FfRd9L8pxzLGP3H7p5ckL55y
	Sepm3tiBq9h4HFXz1bgw2eA5Jt4Ne5sGPA5kq6K/pjEn6o5yEmGVowZZlPfEHyxto5LBwk5WkfP
	CFpuB4A8Cg3z4dX8exhxRg3+NKI32RdSRvwSbYh4gzQYkJvijcC19Ijl+nC/Mnh3NcEI8nHdcoH
	JRvxFY9VpL8hj5d6rgefh8tgWNJ5Z8cl1iA3u5p+ifUDu1yFSaICGstZMqa/94GuiBn7JtSgier
	BIVNKZWeOuxdFcX7RZ7iaAHUlg==
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id 5b1f17b1804b1-4bb88807909mr712482085e9.5.1796008956584;
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
Received: from localhost ([212.73.77.104])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884911e3sm1102537545e9.6.2026.11.29.19.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: jarkko@kernel.org
Cc: aleksa@amutable.com,
	alex@amutable.com,
	alexei.starovoitov@gmail.com,
	arnd@arndb.de,
	bpf@vger.kernel.org,
	brauner@kernel.org,
	containers@lists.linux.dev,
	corbet@lwn.net,
	dhowells@redhat.com,
	ebiggers@kernel.org,
	giuseppe@scrivano.org,
	hughd@google.com,
	jack@suse.cz,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	kees@kernel.org,
	kpsingh@kernel.org,
	lennart@poettering.net,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	luto@amacapital.net,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	safinaskar@gmail.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	viro@zeniv.linux.org.uk,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v7 00/26] userland: Userland containers
Date: Mon, 30 Nov 2026 06:22:22 +0300
Message-ID: <20261130032222.3688140-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awqkft-e6Tbj7dbJ@kernel.org>
References: <awqkft-e6Tbj7dbJ@kernel.org>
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

Jarkko Sakkinen <jarkko@kernel.org>:
> We all have things that I like but let's talk about facts instead.

Let me clarify: I don't mean that we necessary need to have
embyotic state. I meant that we should not have time window, when
we execute code of container manager and in the same time we are
already inside container. This can be achieved by different ways, such
as embryotic state or (somehow) by atomic fork+exec.

Every time I say I like embryotic state I really mean that I want
any kind of mechanism, which prevents that window.

When I first learned about fork+exec in UNIX, I thought that this is
very ugly design. Later I learned that this is needed to adjust
state before exec, for example, opening and closing descriptors, etc.

So I started to believe that fork+exec is clever design.

But then I have read "A fork() in the road"
( https://www.microsoft.com/en-us/research/wp-content/uploads/2019/04/fork-hotos19.pdf )
(disclaimer: this article comes from Microsoft)
and I changed my opinion.

Now I again believe that fork+exec is bad design. This is UNIX legacy.

Proper design should be what authors of this article proposing. Here is
text from that article:

> While a spawnlike API is preferred for most instances of starting a new
> program, for full generality it requires a flag, parameter, or
> helper function controlling every possible aspect of process
> state. It is infeasible for a single OS API to give complete
> control over the initial state of a new process. In Unix today,
> the only fallback for advanced use-cases remains code executed after fork, but clean-slate designs [e.g., 40, 43] have
> demonstrated an alternative model where system calls that
> modify per-process state are not constrained to merely the
> current process, but rather can manipulate any process to
> which the caller has access. This yields the flexibility and
> orthogonality of the fork/exec model, without most of its
> drawbacks: a new process starts as an empty address space,
> and an advanced user may manipulate it in a piecemeal fashion, populating its address-space and kernel context prior to
> execution, without needing to clone the parent nor run code
> in the context of the child. ExOS [43] implemented fork in
> user-mode atop such a primitive. Retrofitting cross-process
> APIs into Unix seems at first glance challenging, but may
> also be productive for future research.

I totally agree with this. And this is exactly what Bacik proposes.

Note: I don't mean that I agree with Bacik's design fully.
I just want to point out that I agree with his embryo design.
I also have a lot of objections to his patchset, you can see my answers to
his patchset.

Bacik wrote in cover letter (about existing containers):
> and a task can be half way between two sets of
> namespaces at any given moment, which is where a depressing number of
> our bugs come from.

He meant here set of namespaces of container manager and set of namespaces
of container itself.

And I agree. We should not have that half-state. And this is why
we should have embryotic state.

There already were a lot of attempts to finally fix fork+exec. Namely:
- https://lwn.net/Articles/908268/ (Introducing io_uring_spawn)
- https://lore.kernel.org/all/20241209234316.4132786-1-krisman@suse.de/
- https://lore.kernel.org/all/20260528095235.2491226-1-me@linux.beauty/
- https://lore.kernel.org/all/cover.1784204592.git.me@linux.beauty/

> CVE-2019-5736 was also not a sibling process racing the pre-execve
> window: it happened inside execve() itself via binfmt_script resolving
> container-controlled #!/proc/self/exe.

Okay, my mistake here.

> CLONE_INTO_USERLAND rejects CLONE_VM, CLONE_FILES, CLONE_FS, and
> CLONE_SIGHAND, keeps exec_state->user_ns in the caller's outer user
> namespace, and resets exec_state->dumpable to suid_dumpable (0) when
> installing userland->user_ns. Until execve(), ptrace_may_access() checks
> CAP_SYS_PTRACE against the outer user_ns, so processes inside the
> userland cannot ptrace the child or access /proc/<pid>/{exe,mem,fd}.

All this sounds like kludges, instead of proper design, i. e. embryos.

> I mean just saying but wwanting an embryonic task state in Linux is
> backwards architecturally for any possible topic.

We should break free from UNIX legacy.

Please, read this: https://prog21.dadgum.com/74.html .
Especially this part:

> Enough time has passed since the silly days of crazed Linux advocacy
> that I'm comfortable pointing out the three reasons Unix makes sense:
>
> 1. It works.
> 2. It's reliable.
> 3. It stays constant.
>
> But don't--do not--ever, make the mistake of those benefits being a reason
> to use Unix as a basis for your technical or design aesthetic. <...>
> Use Unix-like systems because of the three benefits above, and
> simultaneously realize that it's a crusty old system from a bygone era.
> If you put it up on a pedestal as a thing of beauty, you lose all hope
> of breaking away from a sadly outdated programmer aesthetic.

Next.

> The build phase on struct userland (USERLAND_INIT, before any task
> exists) lets clone3(CLONE_INTO_USERLAND) stay an atomic copy_process()
> step and execve() stay as it is.
>
> It fully lives in the *pre-existing syscall paths*".

Did you actually read Bacik's patchset? Know your enemy! :)

His changes to clone and exec codepaths are susprisiongly small, too.
"copy_process" stays. Changes to "copy_process" are minimal.

In his patchset we first do full-blown kernel_clone. The most
significant change is that new process has no (userspace) MM.
But it has kernel stack and can execute kernel code.
New task immediately starts executing kernel code (just as kernel
threads usually do). Then it calls kernel_execve and executes userspace
binary. Everything is very similar to user-mode-helpers.

So effectively (in Bacik's patchset) we keep usual fork and exec code paths. We just do not
execute parent userspace code between fork and exec.

Also, "It fully lives in the *pre-existing syscall paths*" is not
necessary something good. We should not be afraid of making big changes.

Also, I just asked Claude about your fork and exec implementation,
and it found a bug in your exec design:

> One exception: if the process has no read permission on the binary,
> would_dump() [during execve] moves bprm->user_ns up through parent namespaces
> until it reaches one that is privileged over the file.
> In that case exec_state->user_ns after exec can still be an outer namespace,
> and dumpable stays at suid_dumpable.

-- 
Askar Safin
