Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436356;
	b=y/ghSM7QkXX3StAi0bwO11qljiMPI/xMIj6IUMTxrwBIkXJpw7icmXv31HMVSu0mteYD
	 EJjxnYvrUDp7/q/nRfK/ocCuS6DLb5sTxQwvxtmnAYlPUBWRiMfAfRZAqj+UzoJWby+1v
	 j84fUp0aBmCcIsYUjz9+bOQhJbYGtgvKaACAfbGMNTioBEnL8OL/LnXou65kX77HTIhKg
	 0Voc6Yl/0qIrljRcVmBD3MsXXmVb2IEOs3NSz/CAu8AUxM73Vig/iommU19n7N+qj+rEY
	 A4TRoUmGl/o/mtnfxzykqA/cPDQ2bsr7aPpkBLlP0cMnGybWbThkoDdp7m/vHocvwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q6Se6iU9wWiO0H3z6w5jBX6jmoQBAcOr8tjBtpd/tBA=;
	b=OZQr9G9K0sTPpDWUIAihLU3tu5k7Kjaz5S/o4dKjlsn/srz2H1Cc45yk7T6rIT5n7v23
	 BdGbn1hjx2vPrZ7IQ8E4b6n/P8F5o15D6Sr4vc50zeVKzR6UJuz43ezuu8Y4b6CyxsYni
	 YBj30BNCH9LQGcXU8iYTT4XDVgPw3DJsTSRXmkzbL3Gvcl35wDJfVDvijceF0KXE7gDgj
	 qiOLxu22Bw903ON8VTTB+C+0iV6fcvU2vBk7YnCDr8OY1Gm5FGjiFZnMu7kMU+mPmn9u7
	 eNHkNREou0EMBd9HuThlVWWj/f/0/org5d+K4mgiEQ8VcV32V1XJt6UAGGL0jvwYzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUKlfvd5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cAOc/crU";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E98D606A682
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E98D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUKlfvd5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cAOc/crU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3otWj2965659
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q6Se6iU9wWiO0H3z6w5jBX6jmoQBAcOr8tjBtpd/tBA=; b=UUKlfvd5JFm3JAO5
	p5AtDKqPO96oaslQw8p8tNXAYRZN9kQjdZRUvM8IUBvSoNc3g/5Konad8FjhRnqj
	TMwNyqIFV2ISAkOhq899Ge/dhYBtwc/4IyjRHLiKxHPiV0dYIJRZUSLaXAdJHqRk
	/Ee8GPkZ16+O0d9Svcpt6cmwbY+SeQhT6mvz27506Kaiaos+l9W5pciUUjQj/N7H
	TuJPHrPW6+XHu8KEKvTT4TqlXl/Vv5PPYKk009tWBm5fYmcxpHjEupjFg+GuJjF0
	lKYwK/tAtl9I5Aa//zLZFy5GAYOgZqHS9x5OtQ80CYAaKrOqhQ0Nj94UBmM+IZrt
	6eearw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fc60v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4515788a91.2
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436355; x=1799041155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6Se6iU9wWiO0H3z6w5jBX6jmoQBAcOr8tjBtpd/tBA=;
        b=cAOc/crUYM9Jxtv4IOnBpYJWW8XTT0VIRYr5zT1IZRhX4uufaBOWDuhBjZHcbUaUlb
         prtTfudpPVNupZWz8xPYpQHGq3l4HayZt5/zu9Y1edYYYkMYK0S5HvhpeW8pumEAEKkQ
         wSW+FM9pn+zGDrsRfublajD2ppfSiuiv4SiTMe1FrdP73ZOG07CKfOTP63TkECLPlqmD
         Kr9m4vn/tp0+rMv1YXH6K0GmNu3Ni7v0YyoBiUc2NTqXzIYzplrDRSO/8/oNepDvdlVr
         OgEiJeMnsqkg59joOk6Io5LHJJiIZWs4wW+ZFC0XDxPGnSs5Vuyxs3FolBCu+NEA1koH
         wjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436355; x=1799041155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6Se6iU9wWiO0H3z6w5jBX6jmoQBAcOr8tjBtpd/tBA=;
        b=II0TqasqRJ0dB1zGvjS2bOzXA+JiFvN6rEWcMnuAAXF8t2ENv3ADXbexI7+EIRSZkG
         StMiarHPd0aOjefdF5qiXG+rhjJktbo4LNraZUkyvdjZzoJxwCW8IK2GFyRo9VQs8Xuq
         msVQj3aJ5zvgnbB5M8F8pPj90iBuaWlOTdwa4P2Sc9pSxBnSjGGJKT0tFJHmlLEM+TTM
         YcrscXBD77ZfQM3v9ocF3fFLTE2Is899NhhBo2tJ3PsKL6Hh6DzPmOfMFriGQE8EToRY
         ekKED4qy2DI6ruv4Z3qHAmCxaR1zvX1MeGjNBOjFDLW/JXQsE2/2bV6syC+J09DVxnYE
         gh6w==
X-Forwarded-Encrypted: i=1; AL+hErEbr8lraDG3hZgfyCyGcGXhnlwlmQdcaBWIB2UBqx2extF8zNCJFDWSNRnggEiQlZrnozoWSL95EhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr+96qGPm0Jdc2nd0FeMZzSFtN0F4/8aKjgtl9rhhL8h0M+lol
	4zkVMJg+8U3Eb2YlpmYmgMSiE48emDkSBvy3nwoO9gZUoxOWaYyofmaEg9ha4x+QgLUNbEPPUCa
	8J7zpFnrsE9VCgC+2aMB4SlMNwoLELubszlLU9rNZny3H78I1CODNFAfFSFw70bI=
X-Gm-Gg: AZFdTZfGpQq3mr8lz7cGF7P/Kvq6glbaVjW3+fR2uFQY9XRVfjS1iDZl9rNMYUhyj5G
	lQQOHRgkCAFRY10zuXfip1Rk6nFgMfCFp8MOxsKpqqbkc9HDWL3PQimmVoSfMfqJ+T6pLrPJC1V
	8+Z0S5R79mktcbNmAf9pvZA5/Sexz8z0Xq92h+4OMSFbZ+ZK84cdWvlWQ8rcl0nceWDlACWZa9B
	pzsL/UvUHGEFj4Q3aF4BP1yspOV3XCz82It6DXPKQVrh/1Rf/Xg9HhTo+w6VwhZWJIn5o0NLzk5
	fvntuIPfuf6QC8FfCGVHyI4+3OgrWYa6G9rKTgnVLMIxBPLj86moCi6YDVX3E5GAXl5e5bj9Tzm
	BV7u37s149ld1uXW/y7eFocZtbhG7+8hH87NZof+rN8haDdBKZ+/fjeNEVpzkiCTCc66mTDXl+m
	ByoEj6q9QdlYPmPUU=
X-Received: by 2002:a17:90a:da8c:b0:3bc:5223:e97e with SMTP id 98e67ed59e1d1-3bc5223eb62mr4520596a91.43.1798436354666;
        Sun, 27 Dec 2026 21:39:14 -0800 (PST)
X-Received: by 2002:a17:90a:da8c:b0:3bc:5223:e97e with SMTP id 98e67ed59e1d1-3bc5223eb62mr4520585a91.43.1798436354154;
        Sun, 27 Dec 2026 21:39:14 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:13 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:53 +0530
Subject: [PATCH v5 22/26] accel/qda: Add remote session attach to the
 legacy shim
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
Message-Id: <20261228-qda-v2-v5-22-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=10921;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=Ttiuk5eN9fwqXuGz0ttVfVHy514nBzz2NLTXXfDscLU=;
 b=VCp17YEbefF4SpA9z2vWUP00p7Spk8fw1mIpXIbfRpHlhN8cJ73Gr4t5e/xpGnkNX5XAq1OOH
 r3EA6GoTNp4D1kH6MP14r725YmMZzXgUHwzKMAOw3Gn5N/79uPjnkDJ
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: 2ALTaK0IFG-DSe7DkEPdE3dWma-MqqXR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2mq7UlwbmyOR
 Wl+onxVnbeDFDi/iPK2tbTOpNy57tKd/9p3Za3qnbdpKDwBpATnOv13Zv6CG4BndELD6yT+2zPM
 p4wem3mHhsVj3V023yVfT2eCMaTVuzPj2SlwlPX+sNTE/UU9wmZV7B/qPPbTc/IR9c6wjSxjMlU
 Xp+Ll2GPiYTWk9AMP68Ds+80jSUZOzEk2tNntEPnp3vd6Yho1vCns9jm4lsfBSdNFvgC+9lqx6/
 s80P2xk5Eu7vFt3FeL0s7F9dTCvUjzCw/oLkdBqrSeH/K+W/jU/lVNvqrvgcnrtSGaIGPaFvuAz
 Z1etJM7HiIjN++598TCZwYhl1bJJEoYqvdsONOfZraARGEyiSuKsy6fLZfVkx2YKJyjYv35PXti
 XKfbOreilp+4GdJdDhF848YgSDkn/6NtsovrknG857jKdE9ATiCpu2tjV/HUJOSoSB65X3RsiNz
 JXh3kj+FZbZn6u6hQiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXz1Oq9ZmHx+kF
 MbcYEpbUeitiCTXQB6LB0dCK5BR8korkYCJnKH4jbj/fdPfDdkoT296XnCowYPIGCjRUykZM16D
 ymS6SVVh78CjGNCbkIIp4tdJOy9FkIM=
X-Proofpoint-ORIG-GUID: 2ALTaK0IFG-DSe7DkEPdE3dWma-MqqXR
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b31f603 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2ta114stp1o0pAzQ9HYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Wire FASTRPC_IOCTL_INIT_ATTACH, FASTRPC_IOCTL_INIT_ATTACH_SNS and
FASTRPC_IOCTL_INIT_CREATE_STATIC into the legacy FastRPC compatibility
shim, so existing user space using the /dev/fastrpc-* ioctl interface can
attach to the Root, Sensors and Audio protection domains.

Root and Sensors PD attach carry no payload. INIT_CREATE_STATIC forwards
its name and length; memlen is ignored, since the Audio PD remote heap
size always comes from the device tree rather than from user space.

Move the attach logic out of the ioctl handler into a session-level
function that both interfaces call. It checks CAP_SYS_ADMIN itself, so
the legacy path is subject to the same privilege requirement as the
native one.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc_shim.c | 38 ++++++++++++++++++++
 drivers/accel/qda/qda_ioctl.c        | 69 ++++++++++++++++++++++++------------
 drivers/accel/qda/qda_ioctl.h        |  2 ++
 drivers/accel/qda/qda_legacy_ops.c   |  1 +
 drivers/accel/qda/qda_legacy_ops.h   |  3 ++
 5 files changed, 90 insertions(+), 23 deletions(-)

diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 832384325061..9c2fd9722fa9 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -16,6 +16,7 @@
 #include <linux/uaccess.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_gem.h>
+#include <drm/qda_accel.h>
 #include <uapi/misc/fastrpc.h>
 #include "qda_drv.h"
 #include "qda_fastrpc.h"
@@ -314,6 +315,37 @@ static long qda_shim_init_create(struct qda_shim_file *sf, void __user *argp)
 	return err;
 }
 
+static long qda_shim_attach(struct qda_shim_file *sf, u32 pd_type)
+{
+	return qda_legacy_ops_table.attach(sf->session, pd_type, NULL, 0);
+}
+
+/* memlen is ignored: the Audio PD heap size comes from the devicetree */
+static long qda_shim_init_create_static(struct qda_shim_file *sf, void __user *argp)
+{
+	char name[sizeof_field(struct drm_qda_remote_attach, name)];
+	struct fastrpc_init_create_static args;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	if (!args.namelen || args.namelen > sizeof(name))
+		return -EINVAL;
+
+	if (copy_from_user(name, u64_to_user_ptr(args.name), args.namelen))
+		return -EFAULT;
+
+	/*
+	 * The core takes @name as a NUL-terminated kernel string, so the
+	 * terminator has to be there before it is handed over rather than
+	 * being checked afterwards by reading past @namelen.
+	 */
+	name[args.namelen - 1] = '\0';
+
+	return qda_legacy_ops_table.attach(sf->session, QDA_ATTACH_AUDIO_PD, name,
+					   args.namelen);
+}
+
 static long qda_shim_mmap(struct qda_shim_file *sf, void __user *argp)
 {
 	struct fastrpc_req_mmap args;
@@ -554,6 +586,12 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_alloc_dma_buf(sf, argp);
 	case FASTRPC_IOCTL_INIT_CREATE:
 		return qda_shim_init_create(sf, argp);
+	case FASTRPC_IOCTL_INIT_ATTACH:
+		return qda_shim_attach(sf, QDA_ATTACH_ROOT_PD);
+	case FASTRPC_IOCTL_INIT_ATTACH_SNS:
+		return qda_shim_attach(sf, QDA_ATTACH_SENSORS_PD);
+	case FASTRPC_IOCTL_INIT_CREATE_STATIC:
+		return qda_shim_init_create_static(sf, argp);
 	case FASTRPC_IOCTL_MMAP:
 		return qda_shim_mmap(sf, argp);
 	case FASTRPC_IOCTL_MUNMAP:
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index ccb7dfc34aa6..9775f2d724a6 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -247,27 +247,24 @@ bool qda_session_needs_release(struct qda_session *session)
 }
 
 /*
- * Attach to a static PD named by @args->name. The DSP expects the remote heap
- * with the first attach after it booted and never again, so the heap is sent
- * only until one attach has succeeded; the lock keeps two concurrent first
+ * Attach to a static PD named by @name. The DSP expects the remote heap with
+ * the first attach after it booted and never again, so the heap is sent only
+ * until one attach has succeeded; the lock keeps two concurrent first
  * attaches from both sending it.
  */
-static int qda_attach_static_pd(struct qda_session *session,
-				const struct drm_qda_remote_attach *args)
+static int qda_attach_static_pd(struct qda_session *session, const char *name, u32 namelen)
 {
 	struct qda_dev *qdev = session->qda_dev;
 	struct qda_static_pd_args sargs = {
-		.name = (const char *)args->name,
-		.namelen = args->namelen,
+		.name = name,
+		.namelen = namelen,
 	};
 	int err;
 
 	/* @namelen counts the NUL, which must be the only one in the name */
-	if (!args->namelen || args->namelen > sizeof(args->name))
+	if (!namelen || namelen > sizeof_field(struct drm_qda_remote_attach, name))
 		return -EINVAL;
-	if (strnlen(sargs.name, args->namelen) != args->namelen - 1)
-		return -EINVAL;
-	if (!mem_is_zero(args->name + args->namelen, sizeof(args->name) - args->namelen))
+	if (strnlen(name, namelen) != namelen - 1)
 		return -EINVAL;
 
 	/* A session reaches one domain, so it may neither own a process nor attach twice */
@@ -293,26 +290,28 @@ static int qda_attach_static_pd(struct qda_session *session,
 }
 
 /**
- * qda_ioctl_attach() - Attach to a DSP-resident protection domain
- * @dev: DRM device structure
- * @data: User-space data (struct drm_qda_remote_attach)
- * @file_priv: DRM file private data
+ * qda_session_attach() - Attach a session to a DSP-resident protection domain
+ * @session: Session to attach
+ * @pd_type: QDA_ATTACH_ROOT_PD, QDA_ATTACH_SENSORS_PD or QDA_ATTACH_AUDIO_PD
+ * @name: Kernel copy of the static PD name (QDA_ATTACH_AUDIO_PD only), or NULL
+ * @namelen: Length of @name including the NUL, or 0 if the domain is unnamed
  *
- * The domains this attaches to are shared by every client of the DSP rather
- * than created for the caller, so attaching requires CAP_SYS_ADMIN.
+ * Shared by the accel UAPI and the legacy shim. The domains this attaches to
+ * are shared by every client of the DSP rather than created for the caller,
+ * so attaching requires CAP_SYS_ADMIN; the check lives here rather than on
+ * the ioctl so that both interfaces are subject to it.
  *
  * Return: 0 on success, negative error code on failure
  */
-int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv)
+int qda_session_attach(struct qda_session *session, u32 pd_type, const char *name,
+		       u32 namelen)
 {
-	struct drm_qda_remote_attach *args = data;
-	struct qda_session *session = file_priv->driver_priv;
 	int pd;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	switch (args->pd_type) {
+	switch (pd_type) {
 	case QDA_ATTACH_ROOT_PD:
 		pd = QDA_ROOT_PD;
 		break;
@@ -320,7 +319,7 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 		pd = QDA_SENSORS_PD;
 		break;
 	case QDA_ATTACH_AUDIO_PD:
-		return qda_attach_static_pd(session, args);
+		return qda_attach_static_pd(session, name, namelen);
 	default:
 		return -EINVAL;
 	}
@@ -329,7 +328,7 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 	 * Root and Sensors are unnamed domains, so a caller that supplied a
 	 * name asked for something this attach does not do.
 	 */
-	if (args->namelen || !mem_is_zero(args->name, sizeof(args->name)))
+	if (namelen)
 		return -EINVAL;
 
 	/* A session reaches one domain, so it may neither own a process nor attach twice */
@@ -339,6 +338,30 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_ATTACH, &pd, session);
 }
 
+/**
+ * qda_ioctl_attach() - Attach to a DSP-resident protection domain
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_remote_attach)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_remote_attach *args = data;
+
+	/*
+	 * The bytes of @name past @namelen must be zero, which for an unnamed
+	 * domain is all of them.
+	 */
+	if (args->namelen > sizeof(args->name) ||
+	    !mem_is_zero(args->name + args->namelen, sizeof(args->name) - args->namelen))
+		return -EINVAL;
+
+	return qda_session_attach(file_priv->driver_priv, args->pd_type,
+				  args->namelen ? (const char *)args->name : NULL, args->namelen);
+}
+
 /**
  * qda_ioctl_mmap() - Map a buffer into the DSP's address space
  * @dev: DRM device structure
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index a723243c6f6e..4204b275e0a3 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -20,6 +20,8 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_pri
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
+int qda_session_attach(struct qda_session *session, u32 pd_type, const char *name,
+		       u32 namelen);
 int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
 int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
 int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping);
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 1727d7df4dcd..7865f16dfc50 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -196,6 +196,7 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
 	.init_create = legacy_init_create,
+	.attach = qda_session_attach,
 	.release = legacy_release,
 	.mmap = legacy_mmap,
 	.mem_map = legacy_mem_map,
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 288623b21ad7..8235944dd35b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -33,6 +33,9 @@ struct qda_legacy_ops {
 	/** @init_create: Create a DSP process from an imported ELF image */
 	int (*init_create)(struct qda_session *session, struct drm_gem_object *elf_obj,
 			   u32 filelen, u32 attrs, u32 siglen);
+	/** @attach: Attach the session to a DSP-resident protection domain */
+	int (*attach)(struct qda_session *session, u32 pd_type, const char *name,
+		      u32 namelen);
 	/** @release: Release the session's DSP process, if it has one */
 	int (*release)(struct qda_session *session);
 	/**

-- 
2.34.1

