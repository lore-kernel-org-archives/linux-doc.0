Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=A/y1wb6jWPU5ChX2qRFnfcHBKnSz9JMJQVp9UzQUHGwKEh4I3Iy+25kkFpMWncqvQEth
	 tjImNRLOgqHeJ+pmAUwIHBW3twq9hvyxsYURCknIAd99lby79XqdyOF9/eepQXLI1Rnyi
	 1cwlqrU6UCFDuZy2JQHlaz+4S8pbFqmFH53ooPDvIFr/dG60aiBj9ja4a9/ql3IlGLrWd
	 nQ7jT9Ams/xc9kne2I/DzLFKYR2vxhekwjW+e6l6KrwYkIuyYWUCpkEKX5AhToWlyq6co
	 ldWFub9LXvnv48FAFR812Xd95tehaY9vKMpill+P47CVwXPUgjP75NZhGlboUqSpkaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=SKL3OPAAENiz42GdC+QvUS7TpjZY4pAryLY/6Nuf3+3b4O7q8/78L2mLJirmQS/SR6Dy
	 pknj1pf3oeRADDhlTadVWUlEH/MNuGnoiXfnW4n+RLZheY2FkCpFgFprbyj437zhKfXaS
	 uX1vkILCYMPEGXEA9N32oKCxgi+rB3ij1N1YaQMMayuKdFpMEcj+C0+fdtvXNeDh5Jvr2
	 sYv2aUBwFE6bgRASOx8Q6C2x0u5WDFlr8L4W0JvASyh/LQfefOurzuhC4x9dB/pfiKMhp
	 KLjgDAUuaZB44MtUZRJX/yQ8v0ULFQzu1OwZBWfLt3otObZ4fqpR4jWWffJDKkoOJdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEED606A333
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so50751a12.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=dqhTIk0U1LY0lHNmbGz0ToGQ8Tq4Ws5pn9BA403FFQHgc+0GCGG3i9Qx9FRAUkbfJZ
         4MCdIoJ0txZhjgA3s+Y0GBIbwLX278/wSZ8z9gciGmBefviqeT0SL/ROMxNT0hiI1q14
         3Z30+wqGszFuCiZKPsfERX8vTLGDm/6xHYcaS7nkGMWVYdmjA2PbLy7R4pNoGVRl+/C/
         A/vVcwiIA9FpL9uSxrGhiG5yVXe9F5sDg/CITY3sAHYKEbcYFTgj6jIfkXXDXlOfMFaU
         97T9EaN1+PVvMBVpYYjbavV+d+Ywgbo/TEuzLkMwU4oa+et2P/Rvx0a3gtLudP/Tgsl+
         m1TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=gm4W16MT/6WKElBUNTYtwpWg8qwXsNObY+VU1s1cWeI=;
        b=FQo2msO5go59o0dbUlZOmdXOfqrZWmg1aZ87outOuQNNwNjSMaSiOC4FZ6RsUSif7Z
         KVXAEPzFf4aN6Xr7EUv6HXq/oRPbKMOAhRGJrdzH/bp/n6yNCChoIG37K6VsadLsX7V2
         fz5vbefJZPXPo9V7K4uSqAg7dqEJuYhCJO1MWLrdUjXyq61xQkTrkg3MRQwIC7cOpz3T
         8TvoHSMhosV33inIPZ0HHKbTNH5gDVOKi9jbnEwlbPgy7ew0m865zm9Tz7WRVspv1Z6Q
         slqA1CMUBbn2iyzBu/u3GpSEdquRL1n4lGAmJyP2HJpqVJtNzO75PvcOpycLLWBTIzWN
         rX1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=c6Ah/wMlMOQRbz11N8cYW1n2LoH7eU6chsZWZRJxNdfEzBmQs2IClNrxPeWbADMRhp
         SIECo+bLu0VGte6/+FCWmyHEX9q8Qph9m51xFjCWmXqzbOqD64n8sU3nD+SXtSLwuTFm
         Z9Qy9bnnn7QA53mEUdaCxWHK3+pDeQ74iQbVCcUz8QA6odL7fgc8NkJcU4UBw3TOybV8
         xp+pHPrvTjmPjue+3kc5wFFz/p+86TdhUBbrH65xB8fzZ1X8KWtSKxJJbuKXr2gHlUb2
         HoJDDeD/BvjeKkuLBPYrE7NCRFha7OnYfR/a7K0rRQZFdAZwjNkLY1K7j9DplkZkHQtT
         CqRw==
X-Forwarded-Encrypted: i=1; AL+hErE5a/9wBiwUKRyKYqGxuGN2+rXHK3NScOba8kGXoVeUz0px8m+m7jEZB7Pa/OKcOZ1L/nfM/9oaG6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OYNZnA6TCyuGdNZomtpX3qABwNjjqjABE3vsgUN0Rmxb22axo
	gu4xoncgZhB4TGFJeuJ8ybMi3UkyClFSNs5+mAfgoatSEr6ZZ13HkpEybTSkEu4om/YY623I1yj
	M5Sl/WC5G7eYgXSevOfe355W88ll5c5g=
X-Gm-Gg: AZFdTZfPi1ee4VvHJjpdJD9hbeADhaPri8OihyppApmvge2qsX3hfCxbf5g+Hv1K+95
	I+qakTU3ShcIK13coK22IM7i/9ntEML1GOrgKhpRYyg6A4ZYQEoFoLbgBgHhVpWxCQ96QoRZvui
	/SiBV36a6NRt9Sv6JfEX684Z/LJwWkWxiQA5iJE0F/NsSJS09doFIIYU8npQzi8SJEuGwrHrroq
	BvDei134SYxL92ZZq+8JQyzpEt6N4eYf6z+wn5KFfqN7qUxMaXwuugdwXU0lXCZnpK8snbetXoS
	MGvbHH1uijWL9BfLXPpMQ4jHPCKDRZG/hah0vEFLfSG7KqpepBRjWYpPVRhpGlXEEylMz8V/bXD
	yXG7uwQvnpegEfgeDNYbMFMsq8ddSbp9cMPSth8USLB12dM295TTqy9WkQQ9hUgLfusGeow==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
