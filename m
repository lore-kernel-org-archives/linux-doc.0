Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436378;
	b=oUGnVpcojUILmlf7v+8XUfzek2oztwnR+eyd142VR7rXkCxEYBW8moA7yM0FjsKBDdRQ
	 +Bykwk0BU1Yh1BvyoCb9AF0VrsRELLbpUQVLbL2vVNRNGJONwWRmo1Hrr+mYpa+V/XyNA
	 lC/96fkbgIM61F94qCBk3VLZSK7lZ3JfAZhkyogubCJLztXTBZYZkaAIeYBrFbutzE+Q5
	 uvtOWnJ65U7YziUEhaltXEINx5j2/ptjlCTO7Am1VxUbkpf3ZPz5wjdCQSD+PqOB38qCI
	 uIsS/utQNsdigFV89KWkMTNlzUUJQaPVtcOJPyJjAdt5+dXfojSP7+DL/IKbfMo4ckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
	b=Gv/9inoGaMYeZPhlDyxIh3iPLYykptzLFRWaKy+PZkzdhN+Kqz2OPCrPeUhIAE9yj6Aj
	 IcxJ6TnycHWetyFsDwsmXEdmjMWxDx5McaDukNemcePfZD8LlvfSZFhxklO8tIGHDoFLx
	 lvcXZ+Xss6vDLWL1PSv31GG2B5rS5O5koEGZUX6qRu0iKD1ygKEZ8of4VUv7iKsPTonNQ
	 4SSMAX10WDEZzeL5Ums56qNhcmflZ0fMCTAqgJ24kqB443TWAgu4CkVStxrU/xuT7ltuG
	 1uErQkjXqUc2222luvR78m7wOPG+FbvD5SKbuC5mgBukVJtnW/PJE+6ea2OYahOGYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrzvQp5u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC525606A684
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC525606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrzvQp5u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pI4V3817561
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=; b=YZ29Yl3QC8DqfWmV
	gMPSuA0VeUQSGQeeRMjppl9O7Fgu66LurI73fWr8PBOjRxkeWhfZXECeFyZXLGov
	WzxzGXa5U4J9f0C3yu1KmeM+LMxtvT2BexzCRqcphtMmGXioYCiioR/LUCiLFLtq
	fPT/A7G9XhLE85zjVzhNxWuI8H1P1ItTeu9JYUpN1Y5ofjxduXCGrPpS7RmxicWU
	uiBSoBMwHQTp8J6ctWVC9V1EX2vyxdrQi3Zc5tX4p6JeGVuXWPWOuc9YHP7Kw8am
	8yCMxLH8IcQgKWfTrl5xH5prOw5Gr24qfJk46TaqpUsOhK+zrjKEHx2LDB3YM3BQ
	oLGUVQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym1yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:39:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1211465a91.1
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 21:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436376; x=1799041176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=IrzvQp5utG/wlwZR6+cB84f9Hnu/oR6HJxC2lD9CYb1hL+BU6+0bbrh/W7Cq89MWU1
         V7UuzMO/6/TBnENRyciO5d1j4y7BCyi6r9k+ATcJCY4zUwm/8kCZHxa2r6Z+GxpEeWZJ
         TPsjsV86hjdV1UdDyjZ2YRBpacG4cO9Yc3jFuQYyG5oQAcPiGT0+iOwiOKBu5Pvgay5s
         ncta5nL4zdsPqvjF+SgwXo1twkXSKJG1mIKJMFStTkIWf3AGvsTS9kFPY0gkpzNT23DV
         23zy4+43GGFIc/R4MPlvOZslfCcPCT2/RL4YJcLHY6byIBl1gOAjgkOUQbdvrfPwHSCf
         o0nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436376; x=1799041176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=2t4JyBr+AcmVdB4oNAk4uBDPPBsF/GCx8ciO5Rled1WRGNUUSv80NlaWvR/U/tZII9
         wWfbxDxh+3ZjCdsXwKO5FIuaS21OjjvGdm2P51EaLlKAGiRRxe/VyJKRqvICeYTLTDxB
         I93BIPqKERFgv/qIkocoRAB0OjTdZP8K6TXLzi4j8hN1nGQbVsLbEQSjBQulwRx4JTim
         NjqD0H7LLxfsJ5yxXrYiVK9nwUmxAdPl+G01j/dZBihtKPr55HHWYi2d+Np2w4LCVZAF
         hCZSDduCptBHughgbWoQzkqvRS4Pb4nDp/rSQHSoYaHoit6Hm0KhGNr+dIvP83+hx3xT
         IwEw==
X-Forwarded-Encrypted: i=1; AL+hErFSczh/+Np7+8Omg7lTloj63FL3VbBfLxeDSW4Zj7Z78JjiHSJ2QoI/OTatkCK/tMMF1N0F4xUQqg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf/najfhekuw6+2OVTZ5dTk8MoKj4Vkjt3Iqx4EviivMcPCDCm
	7xMqFXBsPurtzSRjiu1vKxXaYPxjQcigELuBMwg33nwu78K51BugH/6AxpBBJuZEPQC3HvJ+VOv
	qN2nbUrKHziKP3g5RWmCt+MCzPRoX7pvMtefKU7FIHGpEpUYx1NzyulpHKEcO830=
X-Gm-Gg: AZFdTZeWOCFwrVq67ivTRXlb1PBhZfRGvD4z2IZ5DrEqt95gcBkJjNM6HN4g63upWex
	T4a7rkfN+ufsWss80naHeB8ZjZZnWepLGHqjS7tjlfJSjaLe0qdTJ5+2jGxk0PCxpq7OvTPn9HB
	srpV61U2bCS5d4EPsf+DH4gIYPQ9UmOUA/67g477tj2SoOd8uecX7Od/vVfgUAnF4Zb7HDKhkvy
	hZwLsllVOTPwMyUBETQW3BF/R5z6MpaMyqfi5Hs8KZBtb83b0A9NESI53WtHW9Sq2UDdh2EDTuf
	xR8lZwNWuA4wDdBMZ93QYUPO/MfgRJCHy0nzCQCc6c0kJaGWYGLA4mXofM4pH3m+aysrBo9BomG
	CK+8EXTohDYAcyCmHXsn/dYAH9clCTieJE6L7SxYRjql4NgwYh8TNl9NSokEQtzplY0HCllufe0
	laoanqC/boDrOV2eI=
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190519a91.20.1798436375520;
        Sun, 27 Dec 2026 21:39:35 -0800 (PST)
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190465a91.20.1798436374783;
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:55 +0530
Subject: [PATCH v5 24/26] accel/qda: Add legacy shim support for DSP
 capability query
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
Message-Id: <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=4483;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=UxFM9bZhoRpf44xSdHRlnsEy7C7mErND8gmQe07zzBg=;
 b=qlDarN4BChmPLzA50hoWukLw/iBEUNJGYyboAax4EUiNM8uam9QDM3Daps+SJS93NVB3xUl1j
 iCVxmNdxuJOATTWt2Ft9P0wii3Wx0ZKPx2KdXJClBFk+QgeN3jPzIGX
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX8URDMgYeemNy
 Xn0NsIRV4Udt467rEeqBwObhuNr5VGF/DNmxP1hWNKwIyYmQ2jgRcyNKhxbZXcX++FEy5ZytqIl
 tiFT9+Q1SyPcosHq0AHI8YqtMbLxE7Y=
X-Proofpoint-ORIG-GUID: N-3zmxNCd2hHLJ2-Sk_Fp5LS5sXGB7XR
X-Proofpoint-GUID: N-3zmxNCd2hHLJ2-Sk_Fp5LS5sXGB7XR
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f618 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=U4yWcFW1HpRfxSaVVWsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX3iQoKZFWHtJp
 FaVRuJ+nA5cYJnAMpR8KWLWHrTGAgdnGDOLVOI6cgkDgyc3c+BXg7RUbkdjRCs17B72WPveUtdj
 fjwaZXGuex3qkbVBlW7fc986DKyUR0Qt8CoShDxHvXIdnWgVV7BvAELm394g+8RSPHqWLeegtDF
 oCiY9n/VNuaMZNRlMA3jdJoOvcsN/Gl0YBPTGXGmhxVBkO+7cBVa+TspSbfaO3gpc7CF65CrAa4
 1fOT1z5DZkYqUGSiqpFO6SIa0vRkmb7rknWNDbjKUQPx87QrHBOBVNui4V6DiMxoAPdnKLBhYsg
 RWtBtjhRAuU89B14JwCfCaR5FitqHKuyvZpZHnxkMB3Il3utF0lcUa5uANqMpvSoSSBtPfh6P04
 dd1xG441+kZOhglOtRyH0BwihAngsKeLsvNi0mN2DMeGkD4A4PIFPZeMd2KdJJvyBSnaBi5SJXt
 OACn/BHxWwoKVpvtpvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Wire FASTRPC_IOCTL_GET_DSP_INFO into the legacy FastRPC compatibility
shim on top of qda_get_dsp_capability(), so existing user space can
query DSP capabilities through the /dev/fastrpc-* interface exactly as
it could with the driver this one replaces.

The shim does not query the DSP itself. It calls the same core helper
the native DRM_IOCTL_QDA_QUERY path uses, so both interfaces share one
device-wide cache, one bound on the attribute index and one translation
of the DSP's "unsupported" status: a capability fetched through either
interface answers the other without a second round trip to the DSP. The
shim's only work is translating between the legacy
fastrpc_ioctl_capability layout and that call.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc_shim.c | 27 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.c   |  6 ++++++
 drivers/accel/qda/qda_legacy_ops.h   |  6 ++++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 9c2fd9722fa9..23587fc9cc8a 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -515,6 +515,31 @@ static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * args.unused named a domain in the driver this replaces, which stopped
+ * checking it once the field was deprecated. It is ignored here too: a node
+ * serves one DSP, so the field cannot select anything, and callers that still
+ * fill it in must keep working. attribute_id is left to the driver, which owns
+ * the range.
+ */
+static long qda_shim_get_dsp_info(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_ioctl_capability args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	err = qda_legacy_ops_table.get_dsp_info(sf->session, args.attribute_id, &args.capability);
+	if (err)
+		return err;
+
+	if (copy_to_user(argp, &args, sizeof(args)))
+		return -EFAULT;
+
+	return 0;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -602,6 +627,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_mem_unmap(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
+	case FASTRPC_IOCTL_GET_DSP_INFO:
+		return qda_shim_get_dsp_info(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 7865f16dfc50..f4b68e0954c9 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -192,6 +192,11 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc, args);
 }
 
+static int legacy_get_dsp_info(struct qda_session *session, u32 attribute_id, u32 *capability)
+{
+	return qda_get_dsp_capability(session->qda_dev, session, attribute_id, capability);
+}
+
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
@@ -205,5 +210,6 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
+	.get_dsp_info = legacy_get_dsp_info,
 };
 EXPORT_SYMBOL_FOR_MODULES(qda_legacy_ops_table, "qda_fastrpc_shim");
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 8235944dd35b..468d827e452b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -69,6 +69,12 @@ struct qda_legacy_ops {
 	/** @invoke: Run a method on the DSP; takes ownership of each @args[i].obj */
 	int (*invoke)(struct qda_session *session, u32 handle, u32 sc,
 		      struct qda_legacy_invoke_arg *args);
+	/**
+	 * @get_dsp_info: Read one DSP capability attribute. The driver bounds
+	 * @attribute_id, so the caller does not. @session only names the DSP:
+	 * the attributes describe the device, not the session.
+	 */
+	int (*get_dsp_info)(struct qda_session *session, u32 attribute_id, u32 *capability);
 };
 
 extern const struct qda_legacy_ops qda_legacy_ops_table;

-- 
2.34.1

