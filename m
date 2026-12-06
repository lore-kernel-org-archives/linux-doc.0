Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=wq0FXcw6RlBn2IxHIIuzxHpizCmEzYy58yjY1p54ueowGAIXG5Bl1oaQ/8hES5rVYIn2
	 o3hzzeZDa/mhkWLZhp41mcKpn4lvqQlEhEcaewQ5GfL4QC/GrJXE6+HDbXcAo+ffdpStN
	 SbdhlSHt+1DRKU3G0Th7Fg+fY0rMILFP+dlLaUk0KZ8X/lOHrqmnjtAFxJulAmrJHL73T
	 2/D+WA4eCdydcE8rIIRQTaPoMsHCzxDIKVVzPDt421vdssHB0ISBPkzZRnVnw+5NJLfYT
	 G7g+5m1YNVFXSkWoZXvVQeYNn429xTUDt115Ys+IJRt0NtA+rZ/sjEu7ArIl94HK+Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=4ggeVlCa4PIGSdmHIomDCZ5ZitUisFoctw62WcuR4OYzPJriaWO8amK7fkvqe2uEu97n
	 sllaX0aooaQr7IICDeqE2cpyp/2VZDHc8iwBjJTybjpWiWAOj0V2pNm0y/3lABNPv3IEb
	 hBLk/3rU+ig8KXJUmXs4StCsBoLp7P7olcUTUX4H8yHgEMoEjxZO8KmCAfS4FwVc+Woc5
	 Zn2z3b29RHtT5ZiRs9HSK1/Beih2jekxtiww0kzyj139YESqO/zcuVGf+AvQQDUFC5OkY
	 bWfSbgGA7aELmcLqLOCaJYTZdDQk+vPFF4rudPTtuwhwPna7ovaMKy73X2a3CdsZm0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF31606A32F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3042103a12.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=stfczUZddCmbAN1iiMQA7R1ABvzl5JQbapCoesGBxFbchfzuIORHnpMTjznGJwuZAh
         R0nmTf3Thg7nUASO4xWHmNw7GgBxfG3gk2mfoX3m+ueYgdMu0j3Mu/a5w1JFalkZs6aH
         lzJRLxVEn3ItAnMFDnYTbWhdD656pSpIkqXhpfcKE2OrgHWGEPRQ60wGAZ10fkbIzhTk
         N/ZT1JJd7PsP67Kvfx52IpORzq3Fe6UU/FY4qvhQkzIPjmQ0MM4qDarkZc8RbV8ZtHS/
         b1ZZxomyfYFg4mAkYeuqx/TKLWyr7rPgBIRPcCi34mha/Z4vrk140B0foGH1duOX+FJk
         13BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=92ulm2c1xma4zYnX9xFoF7tK3GEmi9hPceHQ3YF4tTM=;
        b=df2n5XiDB3ixHRuWi1GFFhOPnHLMXtQ3Wd6gmhL3OgQetjp0MTXFbTaMjHlmIhpsDy
         o1vxxqHRAgBhlfVykpnBRZxkwrr1l12umfYa5dQPvsE/B3r+DPvwhCCD3PPbYTdn3gT7
         til4CjD1bb1pVn0w/E4aOpct/bbB5u0d+tea7kKF+H5v1fdf+sOAIq/Cxk8J7W0kEOUI
         FFmYwhs9VsmS4RX2lEdR6y3o+dw/0ZrBR/vZk8hylTvADeoH+6fWnZQMesY0mxd5RSJu
         U9jwsxfm0Tg4m7c9gbI6GKy8RVmUU8vuKgHAfiUJWp1fuN8v1ZwJ42JTz2cqeq5Z+ts6
         NQVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=nwE+YZp7R+wYmM4wyOhC1VSd9MOA6tT+KZqr8tkSYuMYUJixNqb0Jb7Od+Vg0ItTPn
         t9JQypxE+iRo0u5vkknDcuYO7r/Aj/1YHQfnEZOImKBz5K7xgnegAeuwGIfYgg9hazLg
         Sx/kzbY2j6bQsByUef8Wg5IJfKaqN8t15qaUp3EvzwzmJfqURx3EBfccrQr5P1dOjqNB
         CjjENClfeOGL115furwAYIh6J9+d1wcQGmbbLz18d28S0VXmsLgFrHdyC4pL8qil5u3J
         Y3xt8H1WcsHWAZNd4gNqGfJHwNQ/gNfJQ7BXVTRCVAEwYXvd2/xNC70t2iKeIJ6F4NH1
         G59g==
X-Forwarded-Encrypted: i=1; AL+hErE2SQnrVawr9YO3cV1QcSwIW5C/XX4Imn3DRerUSBi0lApwM9nLTf34/zS+kFpMRa/cmJUp0ZZfMRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+jL2Pc+TQUqC+ZfOFzGGOQA9Mq/UwoUl1AICU1DIK/a5LlK65
	4APri6LJz3auCPtfNFDSbsnK5aUVf11C5lEwjpO0OMWP7b9HMo+tEI/9dD3PKt+qAObX8IMb0ri
	4cL/hKMybEbERZMgrM4LQ+JqG6hi8c6c=
X-Gm-Gg: AZFdTZcU1Wa4h4HwwRhscFefH+KaJqg5cZEU0dI9uQ3NdRGa+szjXQkGkbm0qPjyV/d
	nkJn/D3+dK1gsRMsMHwEsb6Nsn+QXmvGZM03oNk1krfGRmqgCKbcHAp+st4Ld8/33pnQDsE9NwS
	pmxERa6yw0Ix5/ozXDn/49R+JdhEHSawO18ayRiDCvNjiQwxfFX2JXfVUVimvs1CZtZBmam68i0
	/R+obiWrT4SC6MhUkcj2sesaGVxf00wNEOlTAviDIip4M5hDiFHH0CTNxjU1i2+YLcF/8k3UnS6
	RM0W9MTi6oVFS039Qt4gQGJjAahcZt0aUsoFonXGRwlbh6cggI6AqE+CbhuLIuJIkA2+cydHiO+
	8T1tbGdNOSph4gwTLjTTwYRM1ohnMfa5JxDkUYDGOWZJ3oTYxeOXnrLIZwp234HzCH6Oz2g==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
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
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
