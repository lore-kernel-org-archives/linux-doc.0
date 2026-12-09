Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828946;
	b=rJPzzrabjda2BJlLh+vPEhc36xGY7LfRD/neoMYt2ihymcxMvq+vq6ijsS39MUKPoRo8
	 GxhwLaJoIXDD9fRBDIx4SPZ4EqqDttO1TIXQcar3cdr8tj6mp7Lye1WNIUPK/BjjpdC2s
	 4Z0s3on4V3GQtQt/Mz6Pre26D3G+inTonG7/bl5ioTn64+Yo5FMEh1fhDr/oSxtaUIqgb
	 rfjUJas56Pd7siIsGNo49NwewzKT7YFWeb2WVsVFrC9e4uDrjXx3uuc/QJ6EHxrN2B2s7
	 Ue2/1DodK89i8PDrBWaSw5bkKgTnBKRJCJg8yaA/EGzOWlENKRM4eTOOI+11tjo2G+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
	b=UT+jSMdRALQa9jocJiahlJRkNQ6dq0yENfkqcKXiY9CddzYIa4ZQoFdCW/P3SDwnX68e
	 I1z2GVyVg9CPayzstrP9Sol+vKHpt8CMT88DKjz7hdfJinVss5poTAdGxhKptWj7dvq6X
	 9kUaMkb8lMDXUjEwpISlK5BYeBwi9RzJ4XrXfghxjqG6z9KJL4SYGiDh7BEQJ4RkeSCTd
	 OXbwi8orxXj9j0ez8AzcovH1sJzG+QG3j1Rkxg77Ka1FvJKrBIZfOs8VgPtrxRnQOwIC0
	 azaaghug5NHYJAknPRKqLGvw2ZUN328EL40IpzwLkCauQNyFj56drzUUw7vVX/tqgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB758606A696
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB758606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlni3088605
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=; b=d+G93CIvHSg2nKcF
	F4lKeNn4UzdGR3083d1zOHiU3deXis1AxfEvQMSMJVG7KXbFTKaFL+xfg/0qRdyB
	uhwPc73PqlWAHwC5OWcbmYH5gquTDlnCJmYTIBeASk18ItyKHw/Hj1bMF6wHA0ag
	jueWI0mG3FV8lnqzEgthvZRnCBhxChqb1aZdXIQbfme6WgK8onSLN13vbNkP2TpZ
	QI5t1nFO0iwLzS8LTPFvgyy7zk7dtQ6q15GAuNkYzmY7D8J0Bg9GaxoWYVlui2jZ
	p4MvB1A8KSyvMnpM7KHiFjWVen9ARAGEcVKgtMSdYIgr3HwCl4opzDGKr83Bd5tf
	42mtkQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6kt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:04 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b35b88aa94so15956197b3.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828944; x=1797433744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=Po5HiBk0IBRNidRnHc3twOSAYZHWsxQGw5tHh5VGEvWTki3SJCzhet1MXjzUfkMhmm
         VyCSAZzQNAsDEi/c6fJA0a8A8XdHfJsxlqGa838cmMXmE9JARYxezRWlRX1o5hGAc8CR
         YEv1pfVxQJT0pC/kmBt9REofCp/NO6VFG6l9y+/Rfs3IV03Yy6OHsJOjHjeGx0xDOEfz
         kHLVbkugiJyrnYH/W76VK8vgH+NtDeQYL3gvMDGS4lX+Lb47HmyRSnqSmdQn1qnlNkLu
         1iVBWJDhopW6Nf569qKLkszeilXxhqLgr4A9r6418ZOGFWLf/hY2C8xf8fJlDBOQ+ou0
         7Pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828944; x=1797433744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=f+a5eJWPOaiSl0yhguY+2vl8+abA6v87q6nVLAek64yw9Gir//tqzcmrzkLPz22yRd
         owbxMlQxrWggLg1TPRJOniKB2B1+1wwm21NQvbHGaM1eFFPSyKgsdZjcZnwUK2DeZ9LO
         IMmqIIfndNjM1joH253C268O0Q2gKv1JAfp4O10yWrL4HY30YfMX9L3Gq6cYgLRdLpf8
         bVZRkqFcPqvGDlPFkNwMhEkZCyB+mGF0EHVHWNvToRgBlGPZx2NQNLShWXtcI6xIWP6q
         Mhu0ITkAJpcTJcDrqeSpGT2Q3Zj0Lwe52QcuS10DTjQ7tEkR+Ohq0CQ7AB2HHjTtq6Po
         2mvw==
X-Forwarded-Encrypted: i=1; AL+hErGf/engqbVDdnkfx/5d4MCWV/vTMgHk8qf1DOAfhInSNvNFCKY5OLpg3Nu6l6EshzRjuEXpe5ZJegA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q4eoJTUZRIVZeQMtaCOx/pYXmNIm/wnUeVl9O9TiJrHcTzXgX
	hUhRZPOjTHARYzDrKNGL7a5v1XjHw7EA9uh2Abr9hezIGsky4EggfEXb+RCxHFOYaTNgVPL0/2s
	Is5TfwAepxsJC/fyCOLEDNa4gsefzKmB5ekxGzD7VZOUSk8XW8I1W2aY7bdR4sAA=
X-Gm-Gg: AZFdTZebSwOLOrfCdRRCTa8Z/rIOSra0EgyMN9OfkI3DGWFHupKBfwtiXFdgCA2sgd2
	3v73TI68cpwxEXsC1DJKlEirqDddGZbcuY/0UAI1gntcw0L0xkDx73yKnrxzrfhXc7MDX2fW3KY
	EIOgdyt6q9FawlpUzcTYq3WR63SC2lASUWvKNn1IiNZwoUz7shCKzPrX6wAy8PZz700t94hLRfi
	ulYb8vSYYCxICXBZDegkTCmbnAlMyvk4VkyDXdOWSZQDmmg/hHHOiIqUnmxuJFDvLIc/8aYngkz
	CpXmI8xbvzCzW8DY6XcW51QExKuuyg6yGYve6GFJATHG4fGvcHyPIgTaV0WqHbE4I3LM6NK4S69
	A6oVQaZYVohingKWWtsG+1StEptx02fDJbnqPUVUbEZePdaXuQQJ+SH4KKtUL9cK+zUCMCIPpjM
	GtZOE8bj5x2lLuDqiv/Vz0w2dJnO8hFEUHZk9FsUEu1513w91ijfw1/z5dhZjhVhI=
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622517b3.55.1796828944089;
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622207b3.55.1796828943462;
        Wed, 09 Dec 2026 07:09:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:37 +0100
Subject: [PATCH v25 05/11] crypto: qce - Include algapi.h in the core.h
 header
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-5-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1296;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jBUyjsGBsFGNSfBSROOJ6JRgfSyXbOjxhaZbU03VvTg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW783vU+RraOaxkhWxylRsEogDZERPIRP+AW2
 7XDooFCNe2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w3GZD/9qhDgVfY55s/8wiCeMeMh+hLyRoX5W9pAIrG9lcoARQNtxqRq28NUTVE+2S/omhp/mkYM
 MAbIlD3y5n22hi/mYbrzL/jAxVlOjZjDSyrFE9vhNfuKRDBtq0ZcHrroUY3bf83hqJI29sSSeTv
 lazcSX9ykhkcFSXmOcZiAozBxFTC17G2ypcDbt9HbbWTBz04U3eYtlBIffN/U2WgXDbBHZdabw+
 5FCyX3OSGw5TiLh/DGQdtJEXuAfMYGkwrol2rcU3xORsTILfkLV2DRdqFA5fNU/PSId33eOMF/v
 WeIhGbA/Y2VPJbC4K4Pe2uolGij67/tfauCWW1cRtK3O1QP5PWzS23/tkgW+4NbyLrRT3PwHiIK
 KVhtNH5MzmUM1oO14Ra5hySKwz6Y+2Q3y32dTkXg57c5b74U8rSR0icEMpE+Cn8Cq9+fNXvy8HC
 Fbq1hjWCPV0KIVOiJOKlSX1GZULRndHxKiRj27BTAvXOlSGYjtKXWdT2jp5UQLIIwAWvL5OAmTW
 dquABXh9ylSU8orn4MQQLhgItUvR7XQDiB/lTdVqAMMXrkRN1UoZD61510O+jHL6ZIbMaelnUs3
 qNgTuypF8uRhZxYZ1+jsKIatgMrJOKa1cXdd+9jqLmMqu1MmLHhsIlAkFQo7hgLditD9Hy7cDeU
 E5IDf68383zQIHA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: A-_4Hu3HqRyx4kTQeRvNLgrPKQfFocXw
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f10 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VbU8e8XfQsasJhVEFiIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8QHN9MhmwMz+
 EolZP4ybfW75/HpGeqSp/WEI4gzfVsbJk24UY5byDY1lf7lwD6Ghf7RfplvL5OSilq83/m7IiN0
 PgScrX5y6Lpgx0jCaO0al3fOxP9GF4Q=
X-Proofpoint-ORIG-GUID: A-_4Hu3HqRyx4kTQeRvNLgrPKQfFocXw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9M9mm/xgGlfa
 LggOLHgK0K6sQ3GB5M5NZY44uUKH7InrtQeIPRHmoeh7wG7g21wUwg655+UVzAlJrC/MpyXU57Y
 3eDHcrKWx4ZXdWp++6xWRjRw8zNUpCzOswGcpsAlSKNg8dmNfGp/cocQCAOeegncp5PhOgiPEQr
 r+magLh8eHQjdVzdV8m+Nl9riyVOAPhWLcROXGuoH5Q5JVj0yUZN2AQJ3lNaROohn49OsZYrcFP
 NQcWO9VuCm+Tx2jfKuIaQdJAImC/fpdAOEasWtPoFnQIJe6UgIDTh5SySGafNmECF+dNYGoWghl
 P+k659x80SlMUYAk0FStKblGauOVfcpfIqqL3sRE9Qj+4Ah3xWEz+oPbmkmqf+RoS7nl8isRYax
 QXO9vD6ErjYRi83P1ipty1/8sv5TJoS2LPWQRh2egF0FjysB0GYbKa+Xk6tJfcXtKU4G28Gp0Lh
 ym8YpRt2E8OnrQQ59oQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

The header defines a struct embedding struct crypto_queue whose size
needs to be known and which is defined in crypto/algapi.h. Move the
inclusion from core.c to core.h.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 1 -
 drivers/crypto/qce/core.h | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index be697ff466b7d366c9f6ae83220463a2bc43994e..2f6ebcc722772ffbcb4e384097800dd63668c51c 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -16,7 +16,6 @@
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
-#include <crypto/algapi.h>
 #include <crypto/internal/hash.h>
 
 #include "core.h"
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..53a6aa0fa71b337f28301c0093c1847e30ddd803 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -8,6 +8,7 @@
 
 #include <linux/mutex.h>
 #include <linux/workqueue.h>
+#include <crypto/algapi.h>
 
 #include "dma.h"
 

-- 
2.47.3

