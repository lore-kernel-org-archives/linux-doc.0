Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478759;
	b=UPBoYAbPdIroNU1T/fZHN9BdCFEfW+Mbt3MGTBtXg0/3YWQtZGgvQdo+pTitTnh6x60V
	 4QYI1MymUa3P0CY7Zv33J/HCAa+jYNrAFv1qWPGYX3TYszC+A0U/uPfi6onG19b+w2gBJ
	 GykKsCcFp9bP73fz8CCGzKV26M7lVO1aRBOYMftNctBK0Y+ZdzYzsEh7h35d8iB459ghR
	 XVLYs3Q6QZ6Nhmo6Qlw2Qzyz+o3XLAs51Wg0chs87Oe9eMMgujT4agk6ekaumRdfjxORw
	 2vyHVJTPOZnj3GKb+Z5RvWlU9qHZVn5LYV2bWJF84J/sU+jqa7e8Un7XMwUczrBQdSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478759;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ:X-Apple-Category-Label;
	bh=9OAI8GMMhx5oLu/UtpbgK11x01YU8ZrxJcJFMQyNcKE=;
	b=UO8bj52VFxj6tqtlyhPgC7ZBRWrQuISEJNkp9yr6n975akmhHxCKAgEDMS6KMXKyySBh
	 etxjH0dpxrPR/w/pD/SCr74xrSON0FtyhnXek3CFlMGYw7c6O42KwOMsYAZYhE9OFPyL9
	 SQdvVp+3tChxB7AVDoDbN7jzepZ1ISnN45U7qAW4Dy2C2U6PkP5x7pkChxRDHFZDm5uWC
	 v4DoPNtE+6aB4o80W60dqHT9X4UFtdCrPg3BbM9oh2ONQOogXwv+9RBWy4aheXJKkbtDW
	 28NM64Y2yy0o/54mj5Z4l5fhfoNCcwSwYS/8996hB5yi9UxoJKI+PV87oF+LkQGdsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=CzRTd3fs;
	arc=none smtp.remote-ip=57.103.70.93
Received: from outbound.mr.icloud.com (mr-2006i-snip4-11.eps.apple.com [57.103.70.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA123606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 17:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA123606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=CzRTd3fs
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPS id 6E07F1800845;
	Mon, 28 Dec 2026 17:25:55 +0000 (UTC)
X-ICL-RepId: 01a2bdaf-f609-7c85-826b-62090ebef437
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798478758; x=1830014758; bh=9OAI8GMMhx5oLu/UtpbgK11x01YU8ZrxJcJFMQyNcKE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=CzRTd3fsCtu7zD49Guzaj6MMZUuiHxdpNX4TyRt7rxi/7kOC8jW3Bs9j9AB76vQZdFmtDwZqCu+7Hl4Nrp50Ue2fm1YAId6s5RDEoJwODStEisgVoFAaQgMPVC8coUEF+RMX/76Udt7InlbmvN5u5nm8OFzCe3ysBJrTqxnIv9j0/XJpuvZqGnI4TKH9W7LCSt3SQ+7/pGDufZhoi6BVzTBqvc/ITs/Z4n7u8rica0oNr9HzdQPLDmGCXaNWsOEi0YCf2fujjHmCLGLVKaxhLOWAT+N/+q8yiLbB2j0YOktALwDYSFaNEKUlxEAH060qn+cHeF/f4XuFWr+mk/y9Jw==
Received: from Mercad-LOQ (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPSA id 3CEE2180085D;
	Mon, 28 Dec 2026 17:25:51 +0000 (UTC)
From: Mersad Shahidi <mercvd@icloud.com>
To: Yushan Wang <wangyushan12@huawei.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Mersad Shahidi <mercvd@icloud.com>
Subject: [PATCH] docs: perf: hisi-pmu: fix typos in HiSilicon PMU documentation
Date: Mon, 28 Dec 2026 20:55:23 +0330
Message-ID: <20261228172523.1083-1-mercvd@icloud.com>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OCBTYWx0ZWRfXzwwUusCx3FHq
 eNEPsyad1VmroSFEWDR1YtJiMG0hPvuf+mhjVP1pgUbhriE44maxOPE97jWFdHYr81uDNT+XvGm
 6VQeQ3+F/xAZ+07Qmfm72NlUyR/1hY9+buiuH1dl2vnkq1xS7LPkFLyC0mzUTj+w6fpiX0qre1Q
 PVfbnwl7VDnOWiDK0KXDtCXwIXWhx1mv7KRGCqyrYL9jjY9M2QsDzGPNDJ1hQTQRq3ZgwUhGoOt
 oirSc1dAJlNiEeoXodpHKMTdfDNB/F1qVHy7Yba/gDRsH+leqcRdrsWVcpiaElDpYEnLx3lJFmx
 2XFg8ksXUF9NPRCN9CvJEGf6DxO++xHWKT40F/WV4OAztSNgNfLK9mijFdEV+U=
X-Proofpoint-GUID: bs9CDEFd6g0U3RX2BRAOSo3t_XXV74VZ
X-Authority-Info-Out: v=2.4 cv=UfrE26SN c=1 sm=1 tr=0 ts=6b329ba4
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=J_htAEvrHoEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=xMDwETJtoVPTnyRVXtnQ:22 a=v3ZZPjhaAAAA:8 a=hi18lvY-3_E2fSJ2jKgA:9
X-Proofpoint-ORIG-GUID: bs9CDEFd6g0U3RX2BRAOSo3t_XXV74VZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OCBTYWx0ZWRfX7aT5Bue3WZSX
 u6D7UVzrEjQmNxMREzZenBcV+euVEwsZzpMczY3pxWmcJ2uxDYpXiyNwFj/WQpnOVLdmfdSfdsC
 kj8A+hgvQbb5g8mypq7NBR29jxiiDMA=
X-JNJ: AAAAAAAB5B6Ef8LMnMbJitfj9jOBsmC/UbX1+AFI/wcRnk3G5NLi8RWA4i09xqTfl3L7qK
 klBD6spyO8UEM2D/smBxIq/UDlQhaZR7Sw2ucYtRP7cyH/2lE3EjDDKY15R9t/AJ/Jqwh3
 8nxJ7HxE51vsvlQ/IIyVjDq44xDXbTrUsd6DGY4bZ64URmX+f59gwsNkkaSXDvcK6FJwIE
 q97xRtm5VDr6ln2F+7is+GCSklc/ZoEZoRG7dr/50JStDwUGKI18Xp+nK+eNsLbe9XN6dn
 8kJ59lEp8PkUyDi8GGpMCPxRWb4KlrZ0o6YVkQrJfwH/sbFKdx0Fv2u2FbKO1WpE3rEZo4
 R9ETxCM/EhtuAc2laWk8eiuqeTHLWRcm2/jR6JxswmRW0IIEveWJhQvB+RdjjTy94T4nV4
 qRu7Tjh7u81hj2XrB9PTyW83BSlxgeh5Bs5R7cyDAMIttHnOI2w8pMnNp1CO0MCaor2ovr
 iTLZjdAJoEPjhxXNSy/G8jxrRyTKAGMxkFGL+N2CR6ODhs4sJnHgy0qIFQyCn1ukELXWSs
 Umk6yCRLKo6rzHL01YOk+WoWRbCmHA7h9ER3SgHPC78HHI8tlkd81QI01UaUTqTuO8sWpY
 7sCOpFz2Pra6edg0ArVOoL8niOq+V0lzlMrrnuwW1TZy1AE/mJux+eKlZxy8DW4rzrp2Yv
 UL3J7NpcKl2bzv8EPMlc1Jn9u7RjrYGbOx4JpxUyJO3t1zFw2/pzj6EJ2rb/NKWCgpDFI8
 512S2B/1eZSXFgSH9fW802b4gfIOcqaeBdm9U79kR6FhogdDVCqpUZ3GiTLnuqaHOxt3lY
 QukSq+wBK3l3cYrhCMt7xYl9Y+tKibkizlp8DWgFHtxA1KFk9lvQJNSpORasvx3WSilkBd
 Wsv4+Ppmffnl9VkOImrB1Fp8WBKOjGnr2q5s/nU2vYMgvSyjGTFlobmRZVIUpziZDFez3T
 cyrOTahIJQDsltoPoUVe/Q8Pmm0OOQUQDTQ9NqMt7FcZzRVtM43s3J1xsvVUOajfjut+RF
 6c52t15vK/glG8enpmvjHewZEDuMGows6VRnH4udJdxm5/8Ib6dk1yvCNutVocYwe5J3jm
 HJ14a+ZrBGbHrWAa24vXZjpusfuNG5S87YVt7KrjbEXMrCXdtgW3m+T+e6FxZnXZZX8y62
 gfbOHT2Gor8iYJREtRVSZwoKjIV09yMQjut6ONiKHVihoS0QyDUIOVd7q9YHitC+vBaNjA
 F7wcsl6e5ggpZCPNViBVo2J3VtI86++wOW/4copVqLoZf5jS
X-Apple-Category-Label: MjEwOTgwMDA2Mjc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Fix four typographical errors in the HiSilicon PMU documentation:

"userspaces" -> "userspace"
"compatiblility" -> "compatibility"
"chose" -> "choose"
"parameeter" -> "parameter"

No functional changes.

Signed-off-by: Mersad Shahidi <mercvd@icloud.com>
---
 Documentation/admin-guide/perf/hisi-pmu.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/perf/hisi-pmu.rst b/Documentation/admin-guide/perf/hisi-pmu.rst
index 8cb4711c9..fa028635d 100644
--- a/Documentation/admin-guide/perf/hisi-pmu.rst
+++ b/Documentation/admin-guide/perf/hisi-pmu.rst
@@ -38,7 +38,7 @@ SCCL ID #1.
 The driver also provides a "cpumask" sysfs attribute, which shows the CPU core
 ID used to count the uncore PMU event. An "associated_cpus" sysfs attribute is
 also provided to show the CPUs associated with this PMU. The "cpumask" indicates
-the CPUs to open the events, usually as a hint for userspaces tools like perf.
+the CPUs to open the events, usually as a hint for userspace tools like perf.
 It only contains one associated CPU from the "associated_cpus".
 
 Example usage of perf::
@@ -67,11 +67,11 @@ specified as a bitmap::
 This will only count the operations from core/thread 0 and 1 in this cluster.
 
 User should not use tt_core_deprecated to specify the core/thread filtering.
-This option is provided for backward compatiblility and only support 8bit
+This option is provided for backward compatibility and only support 8bit
 which may not cover all the core/thread sharing L3C.
 
-2. Tracetag allow the user to chose to count only read, write or atomic
-operations via the tt_req parameeter in perf. The default value counts all
+2. Tracetag allow the user to choose to count only read, write or atomic
+operations via the tt_req parameter in perf. The default value counts all
 operations. tt_req is 3bits, 3'b100 represents read operations, 3'b101
 represents write operations, 3'b110 represents atomic store operations and
 3'b111 represents atomic non-store operations, other values are reserved::
-- 
2.47.3

