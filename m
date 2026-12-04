Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352458;
	b=M9T+rytWxgr7GhIYUdVuDqibmcG3B9aven1nrg0AsdgU/kvQh4iKhsg/YAbjr+glRKao
	 +Ya4r9XJKxURLFsg13PUM1VSvVvk4ryFePCN5r1c0LwhV+BEYx9OXdFPNECx5tvFQ/yCx
	 BDgEUdzQN9X/7WKyu4Kn/Zy193+qmhcbH2fYLKoN5jzMMbv8soIQCcYp9P/W60Pn5d2gc
	 kJTD59W6g2gDcOIs3UEHiDXdZMIbtMhdClUrUih0ccPVf6lbuTSy/Vm5ayAljQuN2Z1ts
	 fbZwzI6YHubifQoYQnJwanopGjEmlDkHhZVZI/f0n4D7VoQffe1zZfM0XBYg9gsVLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352458;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hoiq9rksewXXWjpu8T17neFT7Or2WKvuu40q+r+vQ3A=;
	b=jYuuU2Az4xD3pA1J6QuNnOiOA08OE+vpwuYgh8wZwHmGKXwrwMtaWjlCfmoiYsk/QFSH
	 zfIXzl5s+4XWHvEWLBxZBHZQGAwvR2u4x9KpuyGS7gYb41jWZs5mT5XaEp0TRZt/cDrHb
	 i/gLju8Ru/rh3dCPphgPHpTsfQ0+2ZvlbUFaE4z/546OguI8fORnuYxNiTVa/8jN0fgCG
	 R44wHXwwZm76BfYc1E0fiRRLU3DKOpRHGGfjPycWIf02y5VPGSSdP71oxCpl6t51vuaPe
	 pSCSkUHNbOSVdIqVkd+3IqYdFOBHU+dxknsvwijMkPuXaz0mA1CpvjFcKr/GW9g1wSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkFRaDVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72493606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 02:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkFRaDVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0468D1F000CE
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 02:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352458;
	bh=hoiq9rksewXXWjpu8T17neFT7Or2WKvuu40q+r+vQ3A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VkFRaDVYY1xAjF7TCKvOmLVr9h+ZMRI/RzfBdggM8kxxiWUy1KX4u+Kp6UYNf8Vxl
	 p+fGOuat5IatzhIIF8vA4pZ1wQK0/U5vvzgCIv9PbS+hqkAc2MXP5W5H6UGa5Y2KTG
	 DZ66IPNbHYrgGCxmif21F//eXT5bT3pSY/6MrWF4YBOg8uqx4+TMyd+/plIuQRN/zM
	 Zbj+jpNeo27AN28iYsD/IiCtTH649MK/NgMzou6H3TbYi1lB0rzIrZxlbk7AqI/cy2
	 mGA/llc8EmTHOOg6IXW/yYdK9QZx6DLohZ8apYAaX+JpJxeO35dLjASv+p/3BtphYC
	 wRWEWuQtO7Dug==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso1783151fa.3
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 18:47:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFArkSMNm67ShwXiBVS4k7vok7MYvQXwAq45WlXhlM+bGgJOvadetlOsCdPhzB+P/Z2Ijf/ZE/Vzxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ksuvLCOH4GGmqqcmlFns1IO6Z8+YaQFFHex6MLvfV+b3gW6fL
	SyP2EPxVQoCZEAIM79jFAKgtLPdflGqsJ7K1wU6x25wB6BlGs9kH/wmSqnLPAbuiXU3H7TUkcmq
	2uxFVuujpCQ5heKvmNjQQGToBdOFkgKU=
X-Received: by 2002:a2e:9a0b:0:b0:3a3:3170:5420 with SMTP id
 38308e7fff4ca-3b0040bd51dmr1689401fa.3.1796352456823; Thu, 03 Dec 2026
 18:47:36 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
In-Reply-To: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
From: Xiubo Li <xiubli@kernel.org>
Date: Fri, 4 Dec 2026 03:47:25 +0100
X-Gmail-Original-Message-ID: <CAOuZWzy0M84crdam3nhpX=+cZLsXKM6bt7dxKO1vDRA+5_w6yQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhy4IM4D_9VsBgVSEitEHiIrHjwW79lM171Q-bgGjquMP6j2MOHlZGkKo
Message-ID: <CAOuZWzy0M84crdam3nhpX=+cZLsXKM6bt7dxKO1vDRA+5_w6yQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] ceph: add compression_hint mount option
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daolong,

> I'll send v4 shortly.
>

BTW, I didn't find the 2/2 patch for V4 series from my mail box. It
seems lost for some reason.

Just read and get it from
https://lore.kernel.org/ceph-devel/1796267904.6B10DF80.000.4jg0FX4g0sz30hc6=
@fangwg01/T/#t

Tested against a BlueStore OSD with passive/aggressive compression:
buffered, O_DIRECT, AIO and sync writes, the writepages mempool fallback,
the snapshot writeback path, fscrypt RMW, uninline and the AIO
-EOLDSNAPC retry all carry the hint as the last op, and the OSD
compresses (or doesn't) as expected.  fsx and fsstress pass.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

BRs
Xiubo

Daolong Zhang <dlzhangak@isoftstone.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=883=
=E6=97=A5=E5=91=A8=E5=9B=9B 04:18=E5=86=99=E9=81=93=EF=BC=9A
>
> This series adds support for the
> compression_hint=3D<none|compressible|incompressible> mount option to the
> CephFS kernel client, along with a prerequisite libceph fix to ensure
> uninitialized op slots in multi-op OSD requests are safe to release on
> early constructor failures.
>
> Changes since v3:
> - Add patch 1/2 to zero req->r_ops in ceph_osdc_alloc_request() (and
>   clear op->extent.sparse_ext after kfree() in osd_req_op_data_release())
>   so early failures in ceph_osdc_new_request() or callers cannot
>   double-free stale sparse_ext pointers or touch uninitialized op slots.
> - Always place CEPH_OSD_OP_SETALLOCHINT after WRITE (including on the
>   initial (1, -1ULL) sentinel) so that SETALLOCHINT never creates an
>   object before WRITE evaluates its truncate fields on either classic
>   OSDs or Crimson/BlueStore OSDs. This also simplifies the CephFS write
>   paths.
>
> Changes since v2:
> - Preserve missing-object behavior for WRITE's truncate handling by
>   placing SETALLOCHINT after WRITE instead of creating an absent object
>   before WRITE runs.
> - Rebase onto latest ceph-client/testing (3f90412e989c).
>
> Changes since v1:
> - Preserve existing compression_hint across remount when the option is
>   omitted, while allowing compression_hint=3Dnone to clear it explicitly.
> - Rebase onto latest ceph-client/testing.
>
> Daolong Zhang (2):
>   libceph: zero r_ops slots on request allocation
>   ceph: add compression_hint mount option
>
>  Documentation/filesystems/ceph.rst | 13 +++++++
>  fs/ceph/addr.c                     | 62 ++++++++++++++++++++++--------
>  fs/ceph/file.c                     | 30 ++++++++++++---
>  fs/ceph/super.c                    | 51 ++++++++++++++++++++++++
>  fs/ceph/super.h                    |  1 +
>  net/ceph/osd_client.c              |  4 +-
>  6 files changed, 139 insertions(+), 22 deletions(-)
>
> --
> 2.48.1
>
>
