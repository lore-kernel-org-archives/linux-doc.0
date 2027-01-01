Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826644;
	b=NUMW6UB8soGwAwzmRhMwXeHjoJgNWg8DwteseV3VMdv6XKXht0lIslBkzKs9WUvuaZ1a
	 uwy0H5NFpiOEE38u8OB+Pq3WgKlNkKXpo/kqICKP9d2nMA2d84H90FPODPKd+gmIb5fhM
	 EhmbgpM3IpMOKSDxhWL1N86AqBuocW2nLwvTu9+jVQzyFMosH4JzOo5bi8SKVFvwFp1is
	 S5cPKWti4n3XkBTjr2uN3NomFdmpjDUtGxEZeEIUbEDLdQxgJKOXLcDEw+u170de+G5S6
	 xKdotXrT8w8hMxxvY9ZqPG9eHwm7Vb88U2rFohRGcT+brfhzl4+uPiTFxLDtXz4g+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
	b=1CWMqZmXcO4V19UVkHJWoA1PX03dcpN2YiW0dHtOyR3CVpFX5Qn6HaHmN/n0IcMieIwQ
	 +/4iuw+lsCmFsWBSWsR4m1c359DoE8/oWi2ZUAPYXg835mQzrxa4DM+v6ppuhvU6llMy2
	 g38TihxSXzPapHvusLOk93QTf1OaN4juybNf0HTRwRuDmGdwraAPVY8hMQuZjF/1871VK
	 Xcyvmd+/EwxA9mmcyW4P7BjeSGZKqOTutwTw9T4+UCt/sMbK05vvQ3Vf4Er/SKuHtFxEc
	 ZPceqFMJUkroGUKYnwJgur1I1IXpHtUvK85It7yMtXMb4uV0pgdI41zMlS04sEBWTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIIGqBi;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3399606A683
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 18:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3399606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIIGqBi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6529264f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 10:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826642; x=1799431442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
        b=XaIIGqBipWmLs6ZkWmPlTdGy+wHHoYhr4eobOarOdZ9ceOu79RHaDK5iiPRnv5lqRe
         MPy88K8nef8V/YbA91Cg4IJhk6wtPbMZfvaP/SCSIXtBj4jeotZFGkSuskS1xVCzdhuv
         SFDWcHkMqoIzpXfyj5vSkXY/Rbx7pJb3vcyzFJB9cvEjr65F+xv/URNyesDs7BS/FBfw
         tNc0J5wORZ7aIoJ7iBGdg9VrEA6ApuJbjH6Rt5aYkZ1t6uxJpo9vht+Qt4g/5fsQKLA8
         zDWmn+4y3asJhYffq6Rk0GUcHHi3Z90tDmZllauOgs6e1RrD8Wrjh4IMaCvNNMCQKKy/
         YO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826642; x=1799431442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdNgSiXMWV/tv/Cm9ntbZG5X6/Nb1lwNyPz70sQyDe4=;
        b=MRSzzEQXhBgzREXGpNfTRZsxXBmGO5NjyDzb0Ehwd/iRWPswLn+zG5iFxBwkI2e2dx
         9S+r4LFJibW0YKPSN8W4OVpDRAMF233h30wKLA9FfHkbY7mro0FOlN1+AI+JzTP6WjJD
         g/iRIPzdvoFisAouBRByGd3vIZ/mxWmfw9EFRlfQMKFSVKytoP8DeaGq5mAO+ngcjmUO
         M0jE4hYYa5w46X7yTnH/od5naLFPDbSmTFwKBzoFPLaZrRSFGYuPRPaakNCReVXpZ8rp
         R56Xq7rrW2HNPZfSKRqAdbtrSF7qplU6X1qlXnhMtzKqkW5iPUIWT6bQEMuopfW6TmAQ
         Hg3w==
X-Forwarded-Encrypted: i=1; AL+hErHKcVDzEjmdmLNHeBvv+6ejr37n3HhpmgwS9cyyUL/ljQ38g7tZPLraswmsPJ6Alqi1z2APguEk0hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGhobzg95HKfNeaBZiE1iNT6iaDdf3geyyO4vjTy4nsYSBwfEx
	2Ho0erJudjQBU4z0EfKzBMU4LcQjkWBXSJl2aMrwGc+fOK++UexeQjY+
X-Gm-Gg: AZFdTZe7N2SttOEcvzBG9tyRmaEVvsuQLiB1I1DZpEv59U189iGxWKB+cHGQsADvQ/Y
	LLSMXAUK9BGxqQ0ywqklR7Q2q4HRxkaAUdLyVoYPeXKjt+Co8cNTc38mJtmegM0YYUWgK8ejLb8
	m3BTV6C3Y/RNhAyY9zBuMdrnFu/QlDJyQ99QbrSEu2k0FuMQnufJIxbHuNhLsUU59hkp+dTQRUv
	DcxIbMdwzmFT/BuzyTOloBsoAe2yBi2WHypRvmpJ/mD04lqguD+DyYQPx1YTBpXBpojDMkNKUaW
	ewdnercyPSLTjTTb0TedbbXD1jrkv/EDtroHKB5hbWl7AuFakHBeLGdFP/R1WQ+sayxAoXlt/kl
	TunEvHPo0kD/ig8xayw3z+Qv4KEz6b+VAWY3lut4/wdmuDSZ/JGACuCluCWwnmV28whhPGf7eYG
	1zpw//jlzUCB9RG+U4MLsRGf+SDzyzajiUwmPZ0Qopg6/1U4ofbTOeM5DDJ4+oHjCq8lQh+popu
	CxGhcaP8OGFmDhF6S8AJ4TexM6oy7wpnklmhuWDa28HNeP8mgC9Qsts/tMbRbJMBOLSpY5jWroW
	vBnqp3KV6n5bKoavpy+yL3zbqkmakKsRqwHCiILHJK6/dgNmCEdMbZlm00pYqNrp4T2Ru/KWzMk
	3vAvFQ7Mz66Ls5h70/N/s
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr53500399f8f.51.1798826642318;
        Fri, 01 Jan 2027 10:04:02 -0800 (PST)
Received: from scxry (mm-173-40-215-37.mfilial.dynamic.pppoe.byfly.by. [37.215.40.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm60576776f8f.45.2027.01.01.10.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:04:01 -0800 (PST)
From: Ivan Yanush <vanaanus45@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] resctrl: Fix occupancy paths in monitoring examples
Date: Fri,  1 Jan 2027 21:03:45 +0300
Message-ID: <20270101180345.42578-1-vanaanus45@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The examples for reading LLC occupancy use mon_l3_00 in two paths,
while the L3 monitoring directories are named mon_L3_XX. Four paths
for child monitoring groups also omit the mon_data directory.
Following these examples therefore fails to find the counter files.

Use mon_data/mon_L3_XX consistently in the six affected commands.

An AI coding assistant helped identify the issue and prepare the patch,
commit message and verification script.
The paths were checked against the directory creation code and tested
using a temporary directory hierarchy. No hardware test was performed.

Fixes: 1640ae9471ae ("x86/intel_rdt/cqm: Documentation for resctrl based RDT Monitoring")
Signed-off-by: Ivan Yanush <vanaanus45@gmail.com>
---
 Documentation/filesystems/resctrl.rst | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index b52795e03..b1110057c 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -1701,7 +1701,7 @@ fetch data (data shown in bytes)
 The parent ctrl_mon group shows the aggregated data.
 ::
 
-  # cat /sys/fs/resctrl/p1/mon_data/mon_l3_00/llc_occupancy
+  # cat /sys/fs/resctrl/p1/mon_data/mon_L3_00/llc_occupancy
   31234000
 
 Example 2 (Monitor a task from its creation)
@@ -1721,7 +1721,7 @@ below is monitored from its creation.
 
 Fetch the data::
 
-  # cat /sys/fs/resctrl/p1/mon_data/mon_l3_00/llc_occupancy
+  # cat /sys/fs/resctrl/p1/mon_data/mon_L3_00/llc_occupancy
   31789000
 
 Example 3 (Monitor without CAT support or before creating CAT groups)
@@ -1749,13 +1749,13 @@ below its apparent that the tasks are mostly doing work on
 domain(socket) 0.
 ::
 
-  # cat /sys/fs/resctrl/mon_groups/m01/mon_L3_00/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m01/mon_data/mon_L3_00/llc_occupancy
   31234000
-  # cat /sys/fs/resctrl/mon_groups/m01/mon_L3_01/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m01/mon_data/mon_L3_01/llc_occupancy
   34555
-  # cat /sys/fs/resctrl/mon_groups/m02/mon_L3_00/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m02/mon_data/mon_L3_00/llc_occupancy
   31234000
-  # cat /sys/fs/resctrl/mon_groups/m02/mon_L3_01/llc_occupancy
+  # cat /sys/fs/resctrl/mon_groups/m02/mon_data/mon_L3_01/llc_occupancy
   32789
 
 

base-commit: 4eda883fd24d2c663211d61c23f9daa8fc8ef98f
