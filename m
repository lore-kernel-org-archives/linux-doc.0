Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436263;
	b=4AGSGaCCcY5BFQ1DdRtNjpk4T0NOrqpRSv1eBCd0W2Wi124tIlNdutqyEHC+WP1TJY46
	 vLiqn5yDDMSyPBjz15EodB29U6Z+fTo/U74eyKyMyuPXvwX19AZLbdUh9frdjZ/X1AlrA
	 g8XouSJz4EH7PcZ7WJG1m6IH296dt7XWlZFSjn5FbPzTFBOqR/pBrirSVcdCHTCryQXm3
	 bpPcFLf8dpvoe7/WmB1qSoU6Il0EMu0vRVPOscpwwDwYkJQkafxXWMrDP1cUkfRoZyM4W
	 t1VFkXvd6026pPt7xK3usJQDuTjiXBOz0T6dbMHsUZkNN9c15M8KhE8nQ66V6q2bmKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
	b=eIpB0mFXzWcPkJP1Xz4LLveLZwd6ngm4axGbMdC3q8QLsJvDgylDuCK3uf0JnN+Ujweg
	 rrNE1V29b5yP/hOFkY+MVs0nJqBn9L0GCEtCv2n4ZR2iUJq6/xAY3h4xJJ/w2f6SOZFOm
	 DVPF4cqN4neuiAfVT2Pz67TSc/G/Jtw1aRAALDAlsWobGNC/906hDPAB48kz2GQ4ussuJ
	 ZzJYZNAqAjLcgtba7ApbvdRFl8fP/5/xlIeT30Hm465CGjHxhMk49uqPl0s5HWOtymDzF
	 ibtKWvfF9m3yqrfOvnScow6PtfzV5icMc1URYPiaQKgSryI8CpRB1ZGZ5zVCTpD5j5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7y28TlU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S1yHKH/e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262B2606A682
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7y28TlU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S1yHKH/e
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p46R4046443
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=; b=X7y28TlUWcPX3X8N
	2fy4dfquprzAqWcB+akdFwYcoe26EJhBhMvvYznJtj4kCWr4a280yUVwXc+thVfR
	JmLpRIpjdhlRqwANtnkANpvETGOMX9WJrKhq3nmkeTfOzXZQ5g/JPa2YQFiQHO2Y
	UadUBFZfmmAcj2JjYnDr0aQD//mqAHpgEV2NNiEcbnZ1RMFHDP/hn8jCG6ufM/8y
	U0of5UfehGNSNeqeDW8QQCehz3g3LtmyszOW7/6QjLt8ulMIpA5u1pQrSQqunY6A
	gEJ/PS3da5Is3/7KaWWwU1xYOFPLfvIw7jKociD5opiKSqt6lIWZ7HLRULIO8z9q
	0wbRYw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns40u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:37:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7b17fa68bso44735295ad.1
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 21:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436261; x=1799041061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
        b=S1yHKH/eots+DjqFaH5GIQjVYhr2r53aV8x3jo8cmgz1oIG1MlLd5Lffr3XchtjGm0
         s6kuf3RFNqp2iCIFshc6gnv5VRKdUdCzCLaQo82UnhuMBhD/ChOWCaSOoE7BkS7DG8NI
         /l3MuscHreMrcgN5gU5RTuWuaW1/eUOymnVd+BfO+vLpEdhiZ6IzweHg/PAJJfxlTYua
         wBTdYeoJCJ0F2Xsy4gvJvvSCiJUv5DYuiN/ZnlQc8ek05L1YkVRc4smDv0OeiqS5EgoA
         a5th/5zj+HYeoe28HnZuKRow197bPgVJdQ8aL3l3kFt6dxe4hJzso7sNGJVAvIqutceO
         2KJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436261; x=1799041061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
        b=eKcuc/dCDPqycq08qVQZAM+OfB+UFsC3wxL1f2HuVN4N1z/SDlvQa3R4cNEbHkghV2
         koG1XSgTYQmLcpqUwTG9zuMwhpmhVMmE/7edVBW9I5Ay6R92y4rVZ+7Zg9fd8u6zsiRP
         camCBf5svkERd118+1ggntfw16bPXY9pxWniq2cj5gY/TzP4ecLHC/wVDmy/AODlK70N
         C0qefZGyUeebtztlYOUTsQptT9w/MZJ7FjyNVJGtZRV2/mz3aUUR5wwE/pkxwR6CWT4B
         4WniNhazOd6Ss3rVfgDSp6Q1UZStlg2diIM6WrSoRz+GPmvNaZpAcvPf2SXpTOhqSTlB
         AElA==
X-Forwarded-Encrypted: i=1; AL+hErHMmP6RRwLRioBtHTw2gfTScWxFXsSkxMFY9UUL3/Y6PkogNCQGM//IArY4jG7pPVI3qxtZf/g2+aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWbyS8T1N6IQfkyVcgVil5JZmjQkcZwyPj3auMFoRUeHrWH/nD
	P84bpkCQqUYvwYzWpCrD1odAfwLRp5kDqCAqx+Q/jWRiX0ejJa2VJ2nKln3UDX1DNyVxq+2T0st
	jNF8LOMljz3XWmDhfXZ9pHeg661bgoSgSDADpcaSaBuUyG7996QZ926fMvhLgMSI=
X-Gm-Gg: AZFdTZfIcBfrgbN8NKlnBvEkjpuyRevx6CdSCUTSLQM3XfrU4qrU6pQUmCjFybs3gwF
	Pe/R3pNNp0Nd5t1c8ttjq4dMklw6ud7FeUfSeEkZMG+hSsKn7PBJBCgZ0eBotMPm0SVI5dVWILi
	vMMNXjJr3Z+D0q+pC8/5zdqwc1vGYVUI8Jx3qa4KVF8CnPVEZVu6yFst8YMyUGT6bHE5cmpQsBJ
	ME9jqYpDmVV2jJizQsHsleQlAIo3LFmbdwOYPMNQ5tfZmqa1xGO/XMM5n4OP7eO8N/HqGuVzICb
	XoeODo3ThYzV8HLvQBtH25GGpa3CMyo5SReAkJrS+Nj6FXcKUTn4Ovt4TLr4dJ/tHwtKZgG4TdB
	5dV5ilnaST15huuIyysnGEXX3Ag95mbaunhmVpIuJQNG6zaR6QziklLrZ6OtMj7Cs/hOpzoYCxa
	8VPKbyRSUSsC1mb9M=
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3bbbb7d4a2emr15137128a91.43.1798436260871;
        Sun, 27 Dec 2026 21:37:40 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3bbbb7d4a2emr15137106a91.43.1798436260312;
        Sun, 27 Dec 2026 21:37:40 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:37:39 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:44 +0530
Subject: [PATCH v5 13/26] accel/qda: Add the invocation ioctl and teardown
 on unplug
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-13-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=10289;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=ko/8Q8yzQxDHZu+L6bVPiLHjc+ATRAWffWZpQJh+iWM=;
 b=C5+ov8WaCam8ck4lzMjLw5rIgYEDSYbUA2Ho7tMHNHbxSh+vBewDddUJRTM00YZ4j2VGG7zHl
 fksSTlFkJGNDqbBgC2uB/jZ8xe9eBavRRtYqPTt72ORdOMXkk7B5q5D
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXwRFN4iZs5P/0
 0bgZ1VvavX7g0MCLrnyzT/BTMJNdtMfx875gpZ4a5uSHcluqYvk2SOuoY8eKahBylae40LstnqY
 05vBvvKx6S22o3V2eRJojvbifCEsYjQ=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b31f5a6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=vY38KJAGt4qQ9b-F3R8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 9Iht7tJOYhV1og0loNtLqI0zTmHaHib9
X-Proofpoint-ORIG-GUID: 9Iht7tJOYhV1og0loNtLqI0zTmHaHib9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX04u6znN2x1V6
 tNascln3RnqJPVtH9GBIsOvbaEY9iDnHikMpAiHs1Vq2tzIKcZfC5RnL34YhdXS1PtFvxsBRkOX
 gb/2CexXn5fRgGsilYMQYClpGdryAMp0TKwBTmDHx4cAU9Y8CMRlJtg/ungVAHGfnEj7zpYYdsb
 Gkuxbs951FM/IyM7TVHoFjH5IaBjCAXl1FXYGzdl27kElQcNKfl9wQfqWssOpwCr0bLY5cZ9LyY
 RMZOSFZqy6ZFopgFkNK9zlNoeyJelOdBXFuAH3wCseLfVYyizU2EVfoMgxz0cbOzk8YOqo4T7Bt
 OeRYzCoMmp26JUfQfrO8hds4y0KsfOVNBX5becpgqPBKFZ5s8KITMukuV0ycnHf23erq0gDxn/G
 JkrnZEW162GN6tbIoUg/x5sei1VyDgGiB434OILcONt/zr6gAwBOoOjhcxO7adyAJBhvjZIcUwe
 ioS0F77q8nPTbsENVsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Tie the invocation pieces together behind an ioctl: allocate an
invocation, take its arguments from user space, build the payload, send
it to the DSP, wait, and act on the answer.

The wait is interruptible, so a DSP that never answers does not leave
the caller unkillable. An interrupted caller drops its own reference and
returns, but the invocation lives on, because the DSP still owns the
payload buffer and may write into it. It is freed once the DSP answers
or the transport goes away.

When the remote processor goes away, invocations may be waiting for
answers that will never come. Those waiters are failed with -EPIPE and
woken so they can release the buffers they hold. The flush runs after
the device is unplugged, so nothing new can be sent while it walks the
table.

An invocation is findable from the moment it is allocated, which is
before anything is sent, and the response handler may already have
answered one whose waiter has not run yet. Neither holds the reference
the send path takes for whoever finishes the invocation, so the flush
does not assume it owns that reference: it and the response handler each
claim it, and only the one that succeeds completes the waiter and drops
it. Without that, a DSP crash racing an in-flight invocation would drop
a reference nobody took, freeing a context the ioctl is still using.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |   1 +
 drivers/accel/qda/qda_fastrpc.c | 102 ++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h |   2 +
 drivers/accel/qda/qda_ioctl.c   |  36 ++++++++++++++
 drivers/accel/qda/qda_ioctl.h   |   1 +
 drivers/accel/qda/qda_rpmsg.c   |   1 +
 include/uapi/drm/qda_accel.h    |   3 ++
 7 files changed, 146 insertions(+)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 2bc9fc5ab0cb..a5a87f4074cd 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -110,6 +110,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 8badcfe513f5..b460aa5c7985 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -12,6 +12,7 @@
 #include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_memory_dma.h"
+#include "qda_rpmsg.h"
 
 /*
  * The caller owns the returned reference and must drop it with
@@ -612,6 +613,107 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
 	return 0;
 }
 
+/**
+ * qda_fastrpc_flush_pending() - Fail every invocation still in flight
+ * @qdev: Device whose invocations should be failed
+ *
+ * The DSP has gone away and will never answer, so stand in for the response
+ * handler: wake each waiter with an error so it tears its invocation down and
+ * releases the buffers it holds.
+ *
+ * An invocation is findable here from the moment it is allocated, which is
+ * before anything is sent, and the response handler may already have answered
+ * one whose waiter has not run yet. Neither of those holds the reference the
+ * send path takes, so the reference is only dropped by whichever of this and
+ * the response handler claims it, and only the claimer completes the waiter.
+ *
+ * Must run after drm_dev_unplug() has drained the response handler, so that
+ * nothing new can be sent while this walks the table.
+ */
+void qda_fastrpc_flush_pending(struct qda_dev *qdev)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	unsigned long idx;
+
+	/*
+	 * The walk restarts from the beginning each time, because the lock has
+	 * to be dropped to complete an invocation and release it: the final
+	 * put erases the entry, which takes the same lock. Claiming the send
+	 * reference marks an invocation as dealt with, so a restarted walk
+	 * skips everything already handled and the loop still terminates.
+	 */
+	do {
+		ctx = NULL;
+
+		scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock) {
+			struct qda_fastrpc_invoke_ctx *entry;
+
+			xa_for_each(&qdev->ctx_xa, idx, entry) {
+				if (!entry->send_ref_held)
+					continue;
+
+				/*
+				 * Claim it here, under the same lock the lookup
+				 * ran under, so the invocation cannot be freed
+				 * between being found and being completed.
+				 */
+				entry->send_ref_held = false;
+				ctx = entry;
+				break;
+			}
+		}
+
+		if (!ctx)
+			break;
+
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		kref_put(&ctx->refcount, qda_fastrpc_context_free);
+	} while (true);
+}
+
+/**
+ * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
+ * @qdev: Device to invoke on
+ * @ctx: Invocation whose arguments are already prepared
+ *
+ * Packs the invocation into a message, sends it, waits for the DSP, and acts
+ * on the answer. Common to the accel UAPI and the legacy shim, once each has
+ * prepared ctx->args and ctx->gem_objs by its own means.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx)
+{
+	struct qda_msg msg = {};
+	int err;
+
+	err = qda_fastrpc_invoke_pack(ctx, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_send_msg(qdev, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_wait_for_rsp(ctx);
+	if (err)
+		return err;
+
+	/* Ensure the results written by the DSP are visible before reading */
+	dma_rmb();
+
+	err = ctx->retval;
+	if (err) {
+		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval);
+		return err;
+	}
+
+	qda_fastrpc_cleanup_handlelist(ctx);
+
+	return 0;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index c82ab1cf89ff..3f612510f5be 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -230,5 +230,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
 int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 			     struct qda_session *session, void *argp);
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
+void qda_fastrpc_flush_pending(struct qda_dev *qdev);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 3f1415177ce2..e7993c3ae7c5 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -6,6 +6,7 @@
 #include <drm/drm_gem.h>
 #include <drm/qda_accel.h>
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_ioctl.h"
 
@@ -80,3 +81,38 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
 
 	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
 }
+
+static int qda_fastrpc_invoke(void *data, struct qda_session *session)
+{
+	struct qda_dev *qdev = session->qda_dev;
+	struct qda_fastrpc_invoke_ctx *ctx;
+	int err;
+
+	ctx = qda_fastrpc_context_alloc(qdev);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	err = qda_fastrpc_prepare_args(ctx, session, data);
+	if (err)
+		goto out_put;
+
+	err = qda_fastrpc_invoke_common(qdev, ctx);
+
+out_put:
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+
+	return err;
+}
+
+/**
+ * qda_ioctl_invoke() - Run a method on the DSP
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_invoke_args)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	return qda_fastrpc_invoke(data, file_priv->driver_priv);
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index d1cbbfb6d965..3bb9cfd98370 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -11,5 +11,6 @@
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index a99ca8fc28e7..7cf522b42afb 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -189,6 +189,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	 */
 	drm_dev_unplug(&qdev->drm_dev);
 	qdev->rpdev = NULL;
+	qda_fastrpc_flush_pending(qdev);
 	qda_cb_unpopulate(qdev);
 	qda_deinit_device(qdev);
 }
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 8149886cb56b..13a702a28afe 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -15,6 +15,7 @@ extern "C" {
 #define DRM_QDA_QUERY			0x00
 #define DRM_QDA_GEM_CREATE		0x01
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
+#define DRM_QDA_REMOTE_INVOKE		0x03
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -22,6 +23,8 @@ extern "C" {
 					 struct drm_qda_gem_create)
 #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
 					 struct drm_qda_gem_mmap_offset)
+#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
+					 struct drm_qda_invoke_args)
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1

-- 
2.34.1

