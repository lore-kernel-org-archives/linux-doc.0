Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825547;
	b=jh4MXzHHIny0Du7LLrEfkwG+vnzMuFRofEwKF0OPQZWttXQUoixui6q2ylDWTUj3+1IR
	 NmFt51cevZJuRujR+oKuUU5hGBv2asAqZ25LHlqgM6wFHgG8v4rMrvyL2JIOVCvtUaqdl
	 v/6cJBIsQ7OfrmwxpJ9tceXQlQ3a4+Cl7TzghH7+AbQJzkicosHE2s9gPjEcGc1j+gdOh
	 EdzP8uO6wrOGrLBWGwHcDBkKrW54bpQlyiv18bzIdxVou/Y9+4la1Bn2nKhnRdp/Ok4q3
	 m1526S24Qyy3y1phmXiN9ByAfUjk8deK4b2TnAt1cun93lc8QrGKnE7SebqiSZoAbIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
	b=DUkRmtYqRFjU9efOI0di5DBRogAXuIyljnXbXg2OT4CYpdI1sHXZX1mei5DFkRlylaDo
	 k7NtfQjNVZ3VudxJxRJdAIXjJELRck9r8/PYF29wlWBwvM5OhcL77X+Kt8fkYgHfypFZO
	 JiQm/iqd4pa6GRunCJKChzXGBmLywgB6hjYCR/pS6v4A6FtK1/BspB4DIgRpEYB++StTX
	 Q23/WMYOIVX+pGtlSgE+OoAP6/i1a9t1Y2p8oaFdsy/J5wU0N/ivVVcnOTWs394GGNEqF
	 nBIb+CwzJRk51Z/f3ftG/nlCsBFkHEPRYcnKOd7gGpUHie7ZbAYWSbinHO3guEs3eSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3008BLh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338A2606A332
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 03:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338A2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3008BLh
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so4108596a12.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 19:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825544; cv=none;
        d=google.com; s=arc-20260327;
        b=f8IFNyBbWQsFRFkSJc7ReZBVfbOHwvCov+vldH+ZGXUsqilCKVcV3xnfyy9Gt8CN9b
         kllw38Wi6TZJqTu0y3/xzqDsiuSJhVJQ3SNb0VBuo0xbcVEFrLbugzMRRhliSQbSqq9t
         cAwTBQTpMy6FQc1rlNjv5EQlPQOgc6mk27OikHpfWg2Mv1BJgXTpcj852frzhylFQfxC
         hE8gNBXlllzd3HVljMLTvLu4RJHIY1aCIDQdEArIFWoWknlPvmjv0RwS5gWwk7Tjlsay
         nkx6D6IN39iWHsNMHEN/XJEdHm21DmJmBceO3udsWZ3hbdjSGC+QVaWFfio7UaUBdgmO
         +27A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        fh=nGXD6va7OtlyxAVjzSEFKffWjZiZbVqeLNkzIAdhH7g=;
        b=rEMz5yE8Cl5egVpcKe0XNP25Lcos7O47uIZ60GMp4To2h8/eDHWDUw/DTtEzND9y6n
         MKS/blW7e03HWDm/5ndSHxpfbHFbY/ay0qpZlVFj65HylfCz6lspVgkjOsvWvhpcwYOa
         YnRGvGSCQdF0AQa39inZWf7woc+gXGVG2jz2EW4yB4mQsje19H/gBwkJ5DWRIbePd0oz
         Hui1vJG1RKEMrTYUjLMEBr+O5igrcumPDC1/zMPzXcVPJH1q/6UQedcuJQ19fx/KXOUI
         T47snoQZL6nyvMFzXhNTcamPkpjdB0+lRMRqWY3PdX94/LFwLLMq8SqnpJTSe9TH33aa
         IM4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797825544; x=1798430344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=W3008BLh8XfFdt/zdI7yVb/wJid5Bma1bmUY94ogAvhEqXXwRduseMuZsCU5dZJk+y
         BOhYG6OGA/Y6hqvYCo0zzC5thrgge8L8Ajdllp6ymJR5jJrbrz0l+EAOShsJvo7vqz9u
         J2Fzd7zPG1AI00uKBwYODu22BenyoPe6xr3zo4SxFgk5GNn4dPoWFlOvsmmkm7n0WCwo
         cak3T4ATdx9y52QWXSwshVtueYRAQyA0eZ6VoUq5Pw7U3z8qrlfcojHVGOxCpmXbYAep
         yTy3TkK+pocoIz1r8fWFRwrLqWH+viTI3WtmN1fFdwSfj3EnGMIjv9oE5Kg1RYl2p4o4
         WEhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825544; x=1798430344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obP6kjMDxsqNY+8iivtwHDdp3OpnFlp3bKThghyvT0M=;
        b=S2gPS5ALSEjoXGdXGgRJ4gh+4sOiZycPi1/g4J0HV1bNw0D0G4aqbhZM78RCabQU5u
         LTxk4Vi4SJrvccLrmrZydxH/FoOOW018mqWui5O9YP3FA8zoJN/JclJdO38kpLZYYQ+Y
         MhUi4iUemXJi5N0ez7Rakjztj2wiriyJGd8eDPmuFwYPDSqp3FpuAVyYL+4gDrl68kdd
         98r9xTS8yznuurI7VN8iDqj3W+dVdYhn+I9UDNgWnJCS3CjQXCQ7z4TBNikyRU+EHSa8
         jBTqSKnFhamfqwvMcrjwQmByxJckrqnLgASEJ2r+2IKIc+nXs+Tl2IoVueg252ohNo22
         EaIw==
X-Forwarded-Encrypted: i=1; AL+hErGZCH57OGu3xGf+4NChm7+sZYW4fbVy9LCUbkHfDD5XaVU6iHSY8v3ZpRhiQmdhY0pXqxQIGXAgOF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBD8FJDycCIhkK/O40AvngkvGu1cc9Auk/0GxRGeVFogbJMa7X
	G//jKyp0O+4i84wONwN4aGSzsBoHqOAJssjL31An/0hmruSckATkuHc4rhukmZL1QR8+NI7L6zr
	TbZoVf7k3WLWOH4S+A/jPsSmfzCjStx86MI6fM/Ux
X-Gm-Gg: AZFdTZeaaYJn4F96AJ/p5rbbBfxWu9GJ/9W16gS7wuumKF0sl7X6U97QljQ9q3FfSnH
	zROGABm4S9naLwjm/vfoNmrwEMMuaGuaQ7+YJ9KthBkXomcLT3WeBXtYNCWsBchWwP5UxC5YyKS
	wKSZKdIYwbP0+16fI0oX0M6gULBlVbwG7/IhXtczB0BWLgAoSh0o9HOWt8u+P90qaOl65t09j1G
	HUnIQuFi14tqacjCL8Dh2+ArAL9kHZIfVVYYKIRACPM0JCPHCpx4iz7d3QVSSGDOooM18D1wu2x
	wCKRqD5H4v9mQG1mS953vXlE8Xl4GR7UwgwF+Q8sxCWeMMD/y8RsJ9UpvYtAn3ru2S250kHBM3r
	nZNJU8GteRqqGeY3DjvwZ6MtQyuvhVSW3D7jdzYsSBqZExoyIChGei0eBX4iWywEB6Z/J2V43ah
	GWMmMyjT689Y0zequosnYitx21ciYZCUT+vVDRFmgg6YpVomHg451AJ8khBkyRROdC7omiEBJB+
	3l0LOAW78sYPsfsIytemSmRYNhYr9lHOM/RiDI9EviRuRsttw1g/ANqVik=
X-Received: by 2002:a05:6402:c70a:10b0:6c9:11c2:3baa with SMTP id
 4fb4d7f45d1cf-6ce6498a7b1mr1779163a12.23.1797825544205; Sun, 20 Dec 2026
 19:59:04 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
In-Reply-To: <20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn>
From: Sarthak Kukreti <sarthakkukreti@google.com>
Date: Sun, 20 Dec 2026 19:58:51 -0800
X-Gm-Features: Aa3M54p1taP7QiYUmb9HVmPR_Lpyf7mlRwfOB35rkln_Mo2_UK-JLInpTY5LkT4
Message-ID: <CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com>
Subject: Re: [PATCH v2] dm-verity: document the scope of max_active
To: shao.mingyin@zte.com.cn
Cc: dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org, 
	mpatocka@redhat.com, bmarzins@redhat.com, ebiggers@kernel.org, 
	bgeffon@google.com, stevensd@chromium.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 9:47 AM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> Administrators can tune max_active through sysfs, but the mapped
> device's disk name does not appear in the workqueue name. Show how
> to find the current limit using the device's major and minor numbers.
>
> Explain which work shares this per-CPU limit and when verification
> can bypass it. Clarify the try_verify_in_tasklet description so that
> it also covers inline verification and fallback on a cache miss.
>
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Show how to look up the workqueue by major:minor and account for
>   changing IDs across table reloads.
> - Describe the per-CPU limit on active work items, including data
>   block verification and hash tree prefetch.
> - Clarify when try_verify_in_tasklet can bypass the limit and when
>   verification falls back to the target's workqueue.
>
> v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/
>
> Tested on next-20261204 in QEMU with and without try_verify_in_tasklet.
> Checked the sysfs lookup across a table reload, changed max_active and
> restored it, and read from the mapped device before and after the switch.
> Rendered verity.rst with rst2html --halt=warning.
>
> OpenAI Codex helped check the review comments against the source,
> revise the documentation and commit message, and run the tests.
>
>  .../admin-guide/device-mapper/verity.rst      | 29 +++++++++++++++++--
>  1 file changed, 26 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c0..8669d8671795 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -169,9 +169,12 @@ root_hash_sig_key_desc <key_description>
>      can no longer be turned off.
>
>  try_verify_in_tasklet
> -    If verity hashes are in cache and the IO size does not exceed the limit,
> -    verify data blocks in bottom half instead of workqueue. This option can
> -    reduce IO latency. The size limits can be configured via
> +    For I/O within the size limit, dm-verity may verify data blocks
> +    inline at I/O completion or in softirq context. This can reduce latency
> +    when the required hash blocks are cached. On a cache miss, verification
> +    falls back to the target's workqueue.
> +

Thanks for the documentation fix. Slight correction here: verification
also falls back to verify_wq when it cannot complete without sleeping
(e.g., error handling/FEC), not only on a hash cache miss.

> +    The size limits can be configured via
>      /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
>      correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
>      IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.
> @@ -321,6 +324,26 @@ is available at the cryptsetup project's wiki page
>
>    https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity
>
> +Workqueue tuning
> +================
> +
> +For each dm-verity target, ``max_active`` limits how many work items can
> +be active per CPU on its workqueue. Data block verification and hash
> +tree prefetch queued there share this limit. Verification that completes
> +inline or in softirq context with ``try_verify_in_tasklet`` is outside
> +this limit.
> +
> +With sysfs enabled, use the mapped device's major and minor numbers to
> +find its workqueues. For example, to check the limits for ``dm-0``::
> +
> +  # dev=$(cat /sys/block/dm-0/dev)
> +  # grep -H . /sys/bus/workqueue/devices/kverityd-"$dev"-*/max_active
> +
> +The numeric suffix can change when the target is recreated. During a
> +table reload, both old and new workqueues may appear. Check the paths
> +again after switching tables. To adjust the limit, write a positive
> +integer to the selected ``max_active`` file.
> +

I agree with Eric: the workqueue tuning specifics should already be
covered in the workqueue documentation and internal workqueue
naming/lookup details should not be in the verity documentation
either. Adding it here just adds more scope for drift if/when
dm-verity's workqueue usage or WQ_SYSFS tunables change. The same is
true for dm-verity using dm-bufio and dm-crypt also using WQ_SYSFS.
Please drop this section and keep just the try_verify_in_tasklet
update.

- Sarthak
