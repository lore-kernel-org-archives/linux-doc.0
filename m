Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046661;
	b=c7/Kv/O5La1Oi1G5c1RNVF5LZtTWq1Z9o2/k11PeW4bVv4hBezbPJvfjg9BtzeAR9Hdb
	 /bQosQYKWGR5GxDR9RAXJGMn9Orxx+vaLDtDyc3crpBCe2A0he/zQEYjASJGeKdoT2G0m
	 D5ccdD87xOpIH40piPr9As68QHHWJmYVpfo8p+O2YPE44CqG5ZIwIJG8/qjLMkOHB2+Vn
	 UtNti+M1Z53Bvo7HR4tn8dEBaDkc8NLRxsTjlHno7LnLvyt44RWeaxxKl/7c1tB/4wbOs
	 3toNK9Rcf+ZkjExNbbvXrZaLrGQIIaRXUma8Ffj2LZjBgPNYFEKjQPiVYS8mJpqU+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
	b=1I6yUEg8XXO5p3uQtHV3JbSCdZMCIXoM8NZM+H2wPHzhwrVp2WefnWR6ySSlywpQcJ/K
	 rkG4PFetqhqGnKQkEchHSPYP9aevWWh5E7FMpa3ZdtmjwYITFM+qsBWWvh37olspfFc5A
	 0b21El/ZU7nH//9w9Et29Yuh6gdJvLYH2K8z6LAythoC2lSXdgi7Mqs75Pwu96wVERVgW
	 Ha92zjOyzW+euphKACmFO6qsLHXyJNFDXfPucaaCDRykxqf+bEHiBc/+znjZGY5DGHEgk
	 u+1dckpJBITj4ADnOplYfJPNG7bZuGcd+VmJ+UtVN9V+stjbrwO47cRvFtNYuXPts9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15E5606A31F
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 17:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso15519465e9.3
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 09:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046659; x=1798651459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=p8ZIwtoB/LN7tt5ztoY+pJMA28VulmqalkMCz1PWnWXBlwBPjj/COL9wk6ge7Ydc/6
         X1ZlIuCfXkkFCES3wJNdXBd1E2ty5Kr2QdQkLfqmROH43Rs/SPxKr4wqS5tZz8rjQ/dN
         4eB0HX6oYQTa/+Vp4/bPetwuFRQl+5VkOGUH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046659; x=1798651459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=PPSClBtWIak7wJGHX1nl87L4bNOdrpsbaTOe/j7D3mHB0DpIN1upChHFaoEIJD8f2m
         3MAb0mgVizObyg5z1ubU8pdV+jZOh50HbKjXSqKMD7xO+WEU23nT69k3OlgpJ5Nnb36n
         S5fcOgFteoWd3eqXXs0SKv50tIMdBz0KykvrdpKuiyfCV8UtZson5o2v1WiijitK2muB
         PcWwcy+cxYtHyF+X+PxYHekTi9dQ+9PmagKY9KjQSEwOdMbhAH3cIrEkoRbyVO2EcQ6H
         0A+qR4dqwqrJj9Gzagl9Z8rhuyT+a1kd8QokrSop0nk/M5DXPi9QHYvQOBxBmwpJQkJ8
         rUpA==
X-Forwarded-Encrypted: i=1; AL+hErE1edEhleTHVOPc5C1QJRj5f0jj3+6DNgEvcqPQL0q+gWORv8MLTRQj0qJeSMXJ2VJ+E9fcy3yOf40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDGSflAMKOpmtTPgiCzQTeVb2KfegrCXYsJDTYFyFoRctBfqwT
	6bfzeYhYG21ilRchdhmXnZauSg+kmtXueaMmC4ALmT8YllG7OIIqNzK3yqNUdOl9rVw=
X-Gm-Gg: AZFdTZfpmyg3K/kFJJp2l+/9qipzxi8gknWjUrIqbbDvvQMKuEXbOu/Nq9lRcgsYDV1
	zK4eTCI5CNnGSVS9Ej67OEsfaTziw+fQfK+y6LYksMi0mQ9blUj+mvA/cMP54ZyTo/gnpQRcG7M
	zM98qLS77sb8zKtrX94JV6LatqGbyk29/n3DpbkoWTost54NoliR7KFJYaM9B9hYIfuSKac+OqC
	alcl66Q6GoGLnOZ8WICfrcnxggBRiSdseGvL/iqFGibQJ6btnCZvk1Z2ayFI0gjN8Ps3ihRAAgn
	ixG8rZd/pLMvxezzG8gbqBXQ7BQTZtkOiKZZemjQ++i8p4eSET7lo/fAzT8Jv2i2cN7NWFkOTVA
	/MmQeEaoE3xYUAJeQM0q6P8JNmp+mxQYA51ilZy4pfQCoOZKgQBe0qL35Bitarw6nhYikG2ovxL
	z9RdqzSF5w8di1ainrtVIMiUbGeaMd43uwNlPy1daTyipYeRFRdjEr4Oyuk2kad/DNwz5lesgkN
	7dusDTM2mkHqNSlLGUtDe043hvvVsCBq5SWNL4fSV7uv2fFK9P2eodeSxkVdHrgVN01IFJ7SVhc
	u8kMaXZUD2b6K6gu7DFC5lJsEaBI/QSyJH4AOpsipR8lMmKcyEHfgj7T+CRToN9irfUyZ+4nKMp
	8eTFga9yl6z3gI0N2UwaZ5OfEAp/XflAX8b2Tc4WhUo0YdO2UrSlOKxU+rBzWeDmfkb1EH73q4H
	Lj9eLl7aI/gJOW6mK3IqDzPCQKeDFMi0HzjkN0pNc3R+Tis6nSMw==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr127006355e9.19.1798046659210;
        Wed, 23 Dec 2026 09:24:19 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Simon Budig <simon.budig@kernelconcepts.de>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 0/3] Input: edt-ft5x06 - fix report_rate sysfs handling
Date: Wed, 23 Dec 2026 18:23:57 +0100
Message-ID: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The report_rate sysfs attribute is exposed on controllers without a
report rate register and accepts out-of-range values on M06 and M12.

This series hides the attribute where it is not supported, restores
the range checks and documents the units used on each controller.

The value exposed through sysfs is still the raw register value, so
the ABI is unchanged.

Tested on i.MX6ULL and i.MX28 boards with the following controllers:
- M06: values outside the 3-14 range are rejected
- M12: attribute still available
- M09 and generic FocalTech: attribute hidden


Dario Binacchi (3):
  Input: edt-ft5x06 - hide report_rate when not supported
  Input: edt-ft5x06 - restore report_rate range checks
  Input: edt-ft5x06 - document report_rate units

 Documentation/input/devices/edt-ft5x06.rst |  6 ++++-
 drivers/input/touchscreen/edt-ft5x06.c     | 27 ++++++++++++++++++++--
 2 files changed, 30 insertions(+), 3 deletions(-)

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
branch: edt-ft5x06-report-rate

-- 
2.43.0

