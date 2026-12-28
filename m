Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436295;
	b=nLtw43mc4tLRZaSKxjKpDM35U/AhiVl21xmNcisL2W44jP5pDkC8zalseScfvlJA8KLl
	 sZZQZAs2lCZq4WBscQmFy8t0oMvRQ8si6i2SR34v8WjLR0Js7H/YT8NStqjD6d6l2INr1
	 m3VM46tPewXAL+hV4WbPZxmUEyXKtWPf4l0vOgEWP/0vhZI/GmdOv5hXJHqXg4WNPMbih
	 VVdUfgcE/1gqAqtUwrFliSZYxL3RBTHcZ8njveXnKorfRESMUSjeIlXAbP1buuATfFEC9
	 x22oHOGPjPUDroicjrkz4yCQKJ3jppPhgddNyw3w4q5QiUTMRb9HPVb66RzOMsbmRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
	b=rlYAKM39xdf5eMNosTxKjINRfcMyNzqbNQc+sYBLKQHVtpX51FHE/1AhZis6IRlCKBB9
	 BId6CxO7P7I1N17K1c287LuHzAZlSkCd6G1yFKd7crTTbVmFCLcQzpAFEqCWwVmgMvcTt
	 BIJEkMxKFhMAHIVucCeiir0O4C0EsgIEGM4UBzNgOMgiAWMNcs/xnSSkN1qCpNeXP9Xwc
	 m2YK7If7unvXHHWkLiKBBVITiIpX16dWSmwRSayTecwglF11J8e5WuiEyvmW6qN+bLtD3
	 63kF5Blx/3txqhuz5ctkFj5hfXO+E4VdJgGe/CYBdNB1blJIhOlhqXkLfKJxzsWvhnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sp/7ZE85";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxgZyNVv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92254606A686
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92254606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sp/7ZE85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxgZyNVv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pA1i3223510
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:38:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=; b=Sp/7ZE85FbBVZXHE
	PqdCyFwoXqmThtTO1kZUPc5D4w3gNBiVFz9yUDbQ8vjAkgyAC3sA+f/AJuDDXX3L
	Gx+WbDWmfH2/T6cZ/jd8x5BpPBF5wo4+n59WnxFo+3gYFei2PxW09Uw0F7uKKXxN
	40MOWZfxOvOeibq62VXXhuKz/GKLJW5krYe2WATdiyzTqC0JLeejXIYS2TKJ6mrf
	YDqdUnEXQeL4X9wH2HhAxDM1uOow+0exPlVfug+VlS6cjjANwVhtjW/3C3eMICgj
	TGTCaMdAcNTDRJ4TrQnYVDDnwzzZfaLyiYGe4/WVAtnZWlHNznbZCy4/Di1zVHKG
	aXqEZw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh427a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 05:38:13 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f79fd09dcdso39267605ad.2
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 21:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436292; x=1799041092; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
        b=GxgZyNVvnhurRdcSClap0Xfv6/u91VyA2aiJpVUoJ7u+kbwlCfPkVHhLZZmRXgFR6n
         n+BXCYcW2C/7SE44bNcrusPC4QrpvSDmYSZdVSzH1YC9P9TACQSq+j8HcEz1Cx+7DXYw
         7/AI6sR1CJKOs7hDmg6EUN0tFHfw61pscYgOuIbQsMyskSMGSSPWGUzV0pmCPdaTg/Xu
         16SLJwBuLJWO5uTirLOBpic/6YyZa2oqcFcln+ELah/35hKX89JFRmuq4yt+vYlrDDg2
         qSbowC9syslK7jWLrKQ2rjM53FSncz6cL8pqjkWLRMxRWlljlqo4A9p0iwFcbyHPgJPR
         XTcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436292; x=1799041092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
        b=Tp0HGssLZvefxoI8bqafaVGZ1eYTVmsCrQHeuu32gd5QdwNHfMLUzuJMRJMidQis6W
         L1rEkRXxg840zBCaIOnytTe6pWRNRwdtuJCNJy6SsxkLTZMoRrJfFHhNn6W3Bzc7sDPN
         dDw54EXJG4gUfAuIiSdUmMcixLvTYQFXJdUawz1cbinV2JoPu/9Ow9PsTGRo9LIF+/3h
         PLVshs/b6TUymRloPHDroHf6KXN569BdPQBZNr6E3tywJSMTBnuVKrXM66dbHS/jsTKn
         icmnO56XrWhvEXFt+IM88+Gy2cni7iAI2tYgrJ6dSro4acmuZ+QzVREVC6TxqGLa9W2c
         WXTQ==
X-Forwarded-Encrypted: i=1; AL+hErEBw8bkmiCxhhp1j4N0+kekUaqgkaTWd/5G3/zKh34AFZOEU0+YCQVcyR4bG3GcFM5FIR0tHxCPYgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9v+Ii2822WI+Rb/QbiKo8zdnHXZxv4pO1BAbaSnYsQZ9JRTY7
	RV1fJbLq/85lTEH5rSDdnNRg8npNm3QPbJX1E+ZAT38ZvO+3XR93leCb3nMh23scIYyPX9fEn6a
	uz6ujUmA0PAIaSBuZT8nkvbYuUnwo8bZSiC3KIi6L7H/KaE2fo0i0TWK5IZ5MlxY=
X-Gm-Gg: AZFdTZd5YPMwrRZ8qYy46/mnNAFrVtdinAfOQBU586xss8twuB8BszoqwJEyiCrBI/J
	8JwGI06Cy3cVDujRfsB7tXNu9eQMz6uF5IXrhfunpSNRt/nr6ZZZKANiINw2S+e8IsLocGz3izc
	Ckk0GFDHoJc1C/8MHj+HY1g2dlyQQNTsVZs15iELTnb0p8kUyP9vId2acCWG+hH7TGWCyGSsHJQ
	Myp4HJnHLPgByUzNpW27YZK2+XjRdqi5gylmpfmGxVs3jCsTdgQeQDz6SwQF3rk7h+cegAG+xkL
	tdd6od0qDWPJD9zh7xnUJGwDcM8fyjI6KOzxxHjb5DYABMrkFf3OxQCR+k2VDt05CM0HqcdqYbb
	NC6iaB4vSdwSxRbaXBJebTlHoXZL8G+AvUtWcHFHan2LMxWZ7ev+a0w4RO7ocG8QGghcY0qEpJR
	gH7HigRD9DqfEOBpg=
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr15117524a91.57.1798436292008;
        Sun, 27 Dec 2026 21:38:12 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr15117505a91.57.1798436291414;
        Sun, 27 Dec 2026 21:38:11 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:38:11 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:47 +0530
Subject: [PATCH v5 16/26] accel/qda: Add DSP process creation and release
 to the legacy shim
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
Message-Id: <20261228-qda-v2-v5-16-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=16566;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=D/BFcPrUhvYnivSZEtqxqGHQpSH5p3prWOoVDjTSntw=;
 b=oprPLZlpdZpTYV63Pgo2pOXmdTpS1S5DofYCTRSI5kM1AEM47yyFi8IjDeg7YCMWVXzi0u6td
 5vPXH/HGJhsAv18LXA64XNjPkZoK6LcoCCup2oAhvOm1/he5Htp9cbB
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX8pZAMq4kHNpx
 xiziOfi0+ElEKCd/9N0xII7h75LfuXMmFQNKAhExqcQEn2RFzbwbWSXbjPNywEGgwMl8ypSdEwl
 RMFRApe3DMXIj1MZLVO2DiFFbhkytgu82/JBG4zTMdfNX29WwcBOZ9m+QaNkDw7VRId2QNEhKhV
 JIeqIwfRpVfOL/+ghv5q02DKIHLWNGFlP6wqY5IWUaDZUI0qPsuafh1TTQ3aECW0ybGdttM1LpT
 7lWPTWZbyVH8i7YpxAt8Ml5a7sGEMdLsYrkTEvqUp2EPgG2bk8IF00qK+taGg2jnfpvGTgH0QY/
 wTgwKuy9daZaGuf0jlKjSKHGSkcfpGlIDLAO1/gCCjCI6msXG4B4klJUn+LdkcMHKv10I578ts5
 bqKoA4P1CF5zDwbtnAtwHB8MWsYNn/tPadtXlV5u4iheIWKVoOiPpMTV9ouDne+9p1h7JT7oZ0d
 chBYjYycN+lm/IsOO1A==
X-Proofpoint-ORIG-GUID: nhvhs0aoGWOCZ6QeRSrESMjL8CYZkilI
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31f5c5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=bhCSTfS9WDbUV1BpggoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzpahQFEpmVcI
 QmZwPd2cNCJFqTspdqn0ZdStrqdzFjjXKfCIWaxnxO3dPyRwiUmyIlYekP8tGC/A+jkS887UJ4j
 KXqXziIBWdbFkPC+QDgGvp9MHFStg7U=
X-Proofpoint-GUID: nhvhs0aoGWOCZ6QeRSrESMjL8CYZkilI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Applications written for the /dev/fastrpc-* interface create their
DSP process with an ioctl that names the ELF image by file descriptor.
Serve it by importing the descriptor into the session's context bank and
creating the process with the shared creation code, which takes the
already-imported buffer in place of a handle. Closing the file releases
the process, as closing a DRM file does.

The old interface offers a secure and a non-secure node per domain.
Mirror its rule: on a secure channel, a client that opened the
non-secure node may only create an unsigned process, and only on a
domain that supports them. This sits in front of the shared check that
a signed process needs CAP_SYS_ADMIN, which applies to both interfaces.

An ELF image passed as a bare pointer rather than a descriptor is not
supported, as there is no buffer to resolve for it.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c          |  2 +-
 drivers/accel/qda/qda_drv.h          |  2 +-
 drivers/accel/qda/qda_fastrpc.c      | 35 +++++++++++++++++--
 drivers/accel/qda/qda_fastrpc.h      | 17 ++++++++++
 drivers/accel/qda/qda_fastrpc_shim.c | 65 ++++++++++++++++++++++++++++++++++--
 drivers/accel/qda/qda_ioctl.c        | 25 ++++++++++++--
 drivers/accel/qda/qda_ioctl.h        |  3 ++
 drivers/accel/qda/qda_legacy_ops.c   | 43 ++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.h   |  5 +++
 9 files changed, 187 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a86c8d08deb4..c747774fdc5c 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -117,7 +117,7 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 	 * it any more.
 	 */
 	if (READ_ONCE(session->init_mem_gem_obj))
-		qda_release_dsp_process(session->qda_dev, session);
+		qda_release_dsp_process(session);
 
 	qda_session_put(session);
 }
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 0b0dcc62c516..ba9d9f59e282 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -179,6 +179,6 @@ void qda_session_get(struct qda_session *session);
 void qda_session_put(struct qda_session *session);
 
 /* DSP process management */
-int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session);
+int qda_release_dsp_process(struct qda_session *session);
 
 #endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 1eb26e30ace1..390a40dd33f3 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -930,6 +930,27 @@ int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
 	return err;
 }
 
+/*
+ * Use the ELF buffer the caller imported itself as argument 2. It is checked
+ * as a buffer named by handle would be: it must be mapped in this session's
+ * context bank, and the image must fit in it, as the DSP would otherwise read
+ * past the end of the buffer.
+ */
+static int qda_fastrpc_use_elf_obj(struct qda_fastrpc_invoke_ctx *ctx,
+				   struct drm_gem_object *obj, u32 filelen)
+{
+	if (to_qda_gem_obj(obj)->iommu_dev != ctx->session->assigned_iommu_dev)
+		return -EACCES;
+
+	if (filelen > to_qda_gem_obj(obj)->size)
+		return -EINVAL;
+
+	drm_gem_object_get(obj);
+	ctx->gem_objs[2] = obj;
+
+	return 0;
+}
+
 /*
  * INIT_RELEASE packed layout:
  *   [0] remote_session_id	sizeof(int)	IN
@@ -969,7 +990,8 @@ static int qda_fastrpc_prepare_args_release_process(struct qda_fastrpc_invoke_ct
  */
 static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 {
-	struct drm_qda_init_create *init = argp;
+	struct qda_init_create_args *create = argp;
+	struct drm_qda_init_create *init = &create->init;
 	struct qda_fastrpc_create_process_inbuf *inbuf;
 	struct qda_dev *qdev = ctx->qdev;
 	struct drm_gem_object *gem_obj;
@@ -1041,12 +1063,19 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_comm, inbuf->namelen);
 	/* The image starts at the beginning of the buffer the caller named */
 	ctx->args[2].length = init->filelen;
-	ctx->args[2].handle = init->filehandle;
+	if (create->elf_obj) {
+		err = qda_fastrpc_use_elf_obj(ctx, create->elf_obj, init->filelen);
+		if (err)
+			goto out_put;
+	} else {
+		ctx->args[2].handle = init->filehandle;
+	}
 	assign_kernel_gem_arg(ctx, 3, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
 
+out_put:
 	drm_gem_object_put(&kernel_gem->base);
 
-	return 0;
+	return err;
 }
 
 /*
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 93e44835c88f..0bfca2374a97 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -294,6 +294,23 @@ struct qda_legacy_invoke_arg {
 	s32 fd;
 };
 
+/**
+ * struct qda_init_create_args - Kernel-side arguments for creating a DSP process
+ *
+ * Wraps the UAPI arguments so that a caller with no handle table, such as the
+ * legacy shim, can pass the ELF image as an already imported buffer.
+ */
+struct qda_init_create_args {
+	/** @init: Creation parameters; @init.file must be zero */
+	struct drm_qda_init_create init;
+	/**
+	 * @elf_obj: Buffer holding the ELF image, mapped in the session's
+	 * context bank, or NULL if @init.filehandle names it. Borrowed: the
+	 * caller keeps its reference for the length of the call.
+	 */
+	struct drm_gem_object *elf_obj;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index fde9dcf7940b..18f2c63437ae 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -22,6 +22,11 @@
 /* State of one open /dev/fastrpc-* file */
 struct qda_shim_file {
 	struct qda_session *session;
+	/* Opened through the /dev/fastrpc-<dsp>-secure node */
+	bool secure_node;
+	/* Properties of the qda_shim_dev this file was opened on */
+	bool secure_channel;
+	bool unsigned_support;
 };
 
 /* One misc device node */
@@ -29,6 +34,7 @@ struct qda_shim_node {
 	struct qda_shim_dev *sdev;
 	struct miscdevice miscdev;
 	char *name;
+	bool secure;
 	bool registered;
 };
 
@@ -40,8 +46,8 @@ struct qda_shim_node {
  * offload, always get both, so that untrusted applications can still reach
  * the non-secure node on a secure channel.
  *
- * The two nodes behave identically for now; what separates them is applied
- * to the operations that need it as those are added.
+ * What separates the two nodes is applied to the operations that need it,
+ * using the channel properties recorded here.
  */
 struct qda_shim_dev {
 	struct qda_dev *qdev;
@@ -52,6 +58,8 @@ struct qda_shim_dev {
 	 * apart need it per open file, not just while the nodes are created.
 	 */
 	bool secure_channel;
+	/* Whether this domain supports unsigned PD offload */
+	bool unsigned_support;
 };
 
 static const struct file_operations qda_shim_fops;
@@ -93,6 +101,10 @@ static int qda_shim_open(struct inode *inode, struct file *file)
 		return err;
 	}
 
+	sf->secure_node = snode->secure;
+	sf->secure_channel = snode->sdev->secure_channel;
+	sf->unsigned_support = snode->sdev->unsigned_support;
+
 	file->private_data = sf;
 
 	return 0;
@@ -102,6 +114,7 @@ static int qda_shim_release(struct inode *inode, struct file *file)
 {
 	struct qda_shim_file *sf = file->private_data;
 
+	qda_legacy_ops_table.release(sf->session);
 	qda_legacy_ops_table.session_destroy(sf->session);
 	kfree(sf);
 
@@ -141,6 +154,50 @@ static long qda_shim_alloc_dma_buf(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * As in drivers/misc/fastrpc.c: on a secure channel, a client that came in
+ * through the non-secure node may only create an unsigned PD, and only on a
+ * domain that supports unsigned PD offload.
+ */
+static bool qda_shim_session_rejected(struct qda_shim_file *sf, bool unsigned_pd)
+{
+	if (!sf->secure_node && sf->secure_channel)
+		return !sf->unsigned_support || !unsigned_pd;
+
+	return false;
+}
+
+static long qda_shim_init_create(struct qda_shim_file *sf, void __user *argp)
+{
+	struct drm_gem_object *elf_obj = NULL;
+	struct fastrpc_init_create args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	if (qda_shim_session_rejected(sf, args.attrs & FASTRPC_MODE_UNSIGNED_MODULE))
+		return -ECONNREFUSED;
+
+	/*
+	 * An image is named by descriptor only when there is one, as in
+	 * drivers/misc/fastrpc.c: a caller creating a process with no image
+	 * leaves both fields zero, and fd 0 is not one to import from.
+	 */
+	if (args.filelen && args.filefd) {
+		elf_obj = shim_import_fd(sf->session, args.filefd);
+		if (IS_ERR(elf_obj))
+			return PTR_ERR(elf_obj);
+	}
+
+	err = qda_legacy_ops_table.init_create(sf->session, elf_obj, args.filelen, args.attrs,
+					       args.siglen);
+	if (elf_obj)
+		drm_gem_object_put(elf_obj);
+
+	return err;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -210,6 +267,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 	switch (cmd) {
 	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
 		return qda_shim_alloc_dma_buf(sf, argp);
+	case FASTRPC_IOCTL_INIT_CREATE:
+		return qda_shim_init_create(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
 	default:
@@ -256,6 +315,7 @@ static int qda_shim_node_register(struct qda_shim_dev *sdev, int i, bool secure)
 		return -ENOMEM;
 
 	snode->sdev = sdev;
+	snode->secure = secure;
 	snode->miscdev.minor = MISC_DYNAMIC_MINOR;
 	snode->miscdev.name = snode->name;
 	snode->miscdev.fops = &qda_shim_fops;
@@ -308,6 +368,7 @@ static int qda_shim_probe(struct auxiliary_device *auxdev,
 	case QDA_DOMAIN_CDSP:
 	case QDA_DOMAIN_GDSP:
 		/* Both nodes, so signed and unsigned PDs are both reachable */
+		sdev->unsigned_support = true;
 		err = qda_shim_node_register(sdev, 0, true);
 		if (!err)
 			err = qda_shim_node_register(sdev, 1, false);
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 0f97067d4499..a6dfacb6e588 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -158,17 +158,36 @@ int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_p
  */
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, data, file_priv->driver_priv);
+	struct qda_init_create_args create = {
+		.init = *(struct drm_qda_init_create *)data,
+	};
+
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, &create, file_priv->driver_priv);
+}
+
+/**
+ * qda_session_init_create() - Create a DSP process from an imported ELF buffer
+ * @session: Session to create the process for
+ * @create: Creation parameters; @create->init.filehandle and @create->init.file
+ *          must be zero
+ *
+ * For sessions with no handle table to name the ELF buffer by, such as those
+ * of the legacy shim.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create)
+{
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
 /**
  * qda_release_dsp_process() - Tear down a session's DSP process
- * @qdev: QDA device structure
  * @session: Session whose process is released
  *
  * Return: 0 on success, negative error code on failure
  */
-int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session)
+int qda_release_dsp_process(struct qda_session *session)
 {
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index da67f863c03c..b2c7bd25b138 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -8,10 +8,13 @@
 
 #include "qda_drv.h"
 
+struct qda_init_create_args;
+
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 74ee4995350e..0fb52c48e72b 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -10,6 +10,7 @@
 #include "qda_drv.h"
 #include "qda_fastrpc.h"
 #include "qda_gem.h"
+#include "qda_ioctl.h"
 #include "qda_legacy_ops.h"
 #include "qda_prime.h"
 
@@ -38,6 +39,46 @@ static void legacy_session_destroy(struct qda_session *session)
 	drm_dev_put(drm_dev);
 }
 
+/*
+ * The ELF image of a legacy caller is named by file descriptor, so it arrives
+ * already imported. An image passed as a bare pointer has no buffer to
+ * resolve, so it is only accepted when there is none, i.e. an empty image.
+ */
+static int legacy_init_create(struct qda_session *session, struct drm_gem_object *elf_obj,
+			      u32 filelen, u32 attrs, u32 siglen)
+{
+	struct qda_init_create_args create = {
+		.init = {
+			.filelen = filelen,
+			.attrs = attrs,
+			.siglen = siglen,
+		},
+		.elf_obj = elf_obj,
+	};
+
+	if (!elf_obj && filelen)
+		return -EOPNOTSUPP;
+
+	return qda_session_init_create(session, &create);
+}
+
+/*
+ * The init memory is the process heap, which the DSP uses for as long as the
+ * process exists, so the release is attempted whether or not the transport is
+ * still there: dropping the heap early would take memory the DSP may still be
+ * writing into. A request that fails because the channel has gone is the one
+ * case where the DSP is known to be finished with it, so no unplug check is
+ * made here either.
+ */
+static int legacy_release(struct qda_session *session)
+{
+	/* Only a session that created a process has one to release */
+	if (!READ_ONCE(session->init_mem_gem_obj))
+		return 0;
+
+	return qda_release_dsp_process(session);
+}
+
 /*
  * As the GEM_CREATE ioctl, but exporting a DMA-BUF rather than installing a
  * handle: a session the shim created has no DRM file to hold handles, and the
@@ -81,6 +122,8 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
+	.init_create = legacy_init_create,
+	.release = legacy_release,
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index ba1ce3c0a22b..05bd1f806c9a 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -30,6 +30,11 @@ struct qda_legacy_ops {
 	struct qda_session *(*session_create)(struct qda_dev *qdev);
 	/** @session_destroy: Close a session */
 	void (*session_destroy)(struct qda_session *session);
+	/** @init_create: Create a DSP process from an imported ELF image */
+	int (*init_create)(struct qda_session *session, struct drm_gem_object *elf_obj,
+			   u32 filelen, u32 attrs, u32 siglen);
+	/** @release: Release the session's DSP process, if it has one */
+	int (*release)(struct qda_session *session);
 	/** @alloc_dmabuf: Allocate a buffer and export it as a DMA-BUF */
 	struct dma_buf *(*alloc_dmabuf)(struct qda_session *session, u64 size);
 	/** @import_dmabuf: Map a DMA-BUF into a session's context bank */

-- 
2.34.1

