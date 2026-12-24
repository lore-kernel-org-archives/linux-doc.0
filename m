Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798148077;
	b=XbUMOSDOcuO1XMf/Dok/+IR0zTVsTTogf1oTuaAhoMjGj+AQ7i2evnyabR0bcsP9h40K
	 94i/WWXaz1FWIzswriBtg106Y6GnBS/tCHk6uulroUp4eoys7ak49oXho42gPu2tOAUmb
	 smidpnPftS7u7ia2Jq35CgivyKhQZPn1FYRVIlWppXTWH5Dlj0HEKzcP2VpktCTCQLdLU
	 6BWYtpfvZVz+kYUiUwC3XIVWxYV2xZWzdVQK66Fe2XiAY/lv5J0A5mP34KVsrhro1lUOK
	 R70Wa09n2M6ThvfjNKlMQoDuC5K7U9MBtNh2VIspLL0O5HRjXHJ/HyPiOnVev2aHgGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=D+OBC4d5Bc7bYiqgBcGt+kWy31wTpQTWVCovjNBygK4=;
	b=N8M26n22AwbQx0Mn48VDbZZ/aFrq3vQRmArTuMP6K8am1djo3ZFe2LwHkuQh7TOhPjMF
	 9QwB27qaQXPF2gWQ9/QWer1l/+YMByKzvG2CXpb0kEnXYD5kmxwMRs9uxi8S2qKb9vKRz
	 D8BY6hNQ9cL9Z6hE4sWDG01551buQr/SnmO61i5dkSrMUCRszIYIyMUIwTQORbDMIEZAl
	 k+bdY99sMdS4TazK3XkvOVEd2lkq9qQEMkOsyMO5du7lj6CCu2s2X3CLL5HWWWUHmTk/S
	 8i7luX1IXlh77wNShOxAt1SEBuyqad/L3iN11Vc6tRWoNkf9KqJi8br1166GxtpfJpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mm3wlkZX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38324606A33F
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 21:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38324606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mm3wlkZX
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59da68672dso482236266b.3
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 13:34:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798148075; cv=none;
        d=google.com; s=arc-20260327;
        b=FN6UQdGbP/PXgZYRfZBi3UaYd2wH77enmvUuw50baZYRd9mAGKhWIYW1pWCDz285Zo
         Q2DdLt4PLIWvYGWdZrUscJwjVWQnUQuuK22jh4Gb44Vjqos44tunaUV0bHAPSxBH8Wmw
         XQRiHKz3iHNv6P8cEf4rvSf3pw/zZs9xANjdAwpGjm0/FiDKKdIcoC61I5AF7oanPRtr
         Jd72AU9162Ar83D7wCNrwEbUmy+MOVVxSk0ZAc0wwEnEE0PBSpXiWYgnkHhXQFLXA/4I
         EzGKJteQwEH+lzFKu2qDDMgiByNFuBRjn2H+q9EKpGo1RHSXU0vJn+ARjItJSAKicl5G
         mugw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=D+OBC4d5Bc7bYiqgBcGt+kWy31wTpQTWVCovjNBygK4=;
        fh=ZbonjbzJJsFV/lWPP+WlMJ1nkxs7eEVT2jwfomzjfAY=;
        b=EtoqEHlMXB6V8Bv7bdmUcdhrL4dGVIS99/2KVMWTHub9i9YErv3B0zozYIgDz96lFk
         q++PKPGuZcSFVuzyaqo8Pthb2yiZwT57ls/B+m2RMq+kY15zsjvHF/izCeu71WDcGm6q
         ll54cVzidVD/lWYXJ71w8qWXbGZbV8rtg+DSJslvtWg35Rshbb+DxM6dShBJ6drQbKc5
         HO3ntVOexAYQD/e95SKDw2N6lF17DGKez0VETTb6HiVgaUL1WqxeKH2v752oWB2rW/E3
         3U+DHW5zQf9U5Nxb4eQgUiYG6TWYtBTRDCtPn/s2PSGYENPeM/Y6jMwjXpi6sOy0koZ8
         jKNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148075; x=1798752875; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D+OBC4d5Bc7bYiqgBcGt+kWy31wTpQTWVCovjNBygK4=;
        b=mm3wlkZXlOqejE4yPDV9COCZQgTTfSzLEIygSbh+FKb4IcxQMxvNC3mejWDmbMIupZ
         5ecQO/bAMzWENgWxoh0Yf9gv6UzdSXxl9Vlprj4cZqVkn+qSTcWx0ERxl0uZUo6jMzJL
         pPuDMGeKyr3HbZiCvIU39nD2h6n9jNWQO+jCFm8kX0d997Oxb/iX2y7XkHFwoiWYeSDP
         /kZy8oplE2PcwOmG7IODZEmD/Pt7F3j1mHH1Mb1vxKCJWnKJeo0qpQZLXWKmTWhP7RZX
         Qw+GTKfYoyzyCWrQYzoMOckR6fU40CUPUsLSWGcMapBaKwJCuRw2Ocddkoczu1LSJ7rg
         GE0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148075; x=1798752875;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+OBC4d5Bc7bYiqgBcGt+kWy31wTpQTWVCovjNBygK4=;
        b=zVZYGOTFkLSLRHgTalraRbWLiVQed5npajS3EUdnS5JWeeM2vT7JE1zHHXNzUYo9cR
         tGPOz5tSlMhC37igvMko0AllerAMGrTn3DKYjpg60xHbEPIzvmrIwGy/5mdS9hzRUl+W
         Y4+ZzoqXJ89a92PBQTf5YYm1Pzkk0HM/0vAzlYRwZc0MYo8GWOZud2xfBQk38lGJhrTH
         cufu5K6LP2mbtjpqM/HOK7bn1ewndxduxfjJuFv5UYNispBHaJmGmgWhOIC82eTlbesp
         GRnl6Rm0vLhqN2Hch2xEcAXNkSjJ6P+xSJ+gAulzVS3ul3AmrkDSiWLiJXj7PVkZy9hM
         dFCg==
X-Gm-Message-State: AB4q+uGDy+ZurAnSsFm17+GBJRQ9exWt6YWCc2Q+P2o2OBlJ3x7bOPJR
	kvT3253L8Z4Tsw9QCmezvVbIq6NMuO2Zhan+aL1Lmz1o4PGQzojySC1ywtC0GtBQwrHz4in74F1
	Ny7Vw9MiOvuwF4hNChXj0jTdeuKNOaOUUvA==
X-Gm-Gg: AZFdTZeasquAUnBBkw72Lfn+mYnRzKbfKdmVBRUKDzP8SJUYOpW9AZF9S0NeY5Q3w+6
	3tPpbmLb7FmZeRRT7EML3Q3D0wIImAZzXcw8o6VYr/PgcONOxE90wptCfyVolluLr2hHuZEKoo7
	RhYHMBOmm7rVovZqIhlDGIuDGJ9ELR35nQiM117RTHYg+jAD7W/ZPV9zRlBBmeq0Q0eQiVtUJHH
	lzzzEVy6yeK5wYkArcdX3RMCFp5NbGWcsWzagNqy7sZBML7dWIF4GEWvqBWnciwDK/q1e/TY3se
	NNMk9a2XQJZb4+LhoKfdtEt4JX1l1sMOBzH9p+9PwyeN5h3KmSEopJA2VOK5+bt9hco2qrlwPjJ
	LB1MrOgWfKmCH0ZGjZU0WlFbqZgLRdNlRmX7g5TpUqhr3KRbSJ2vIATDJCg==
X-Received: by 2002:a17:907:7baa:b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c59ea80ec90mr613568966b.25.1798148075573; Thu, 24 Dec 2026
 13:34:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 16:34:34 -0500
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rajkaran Yadav <yadavrajkaran854@gmail.com>
Date: Thu, 24 Dec 2026 16:34:34 -0500
X-Gm-Features: Aa3M54oFmvmGTjRQflwaa8ZdDMrg10g1xDrmz5HOYDgOvSD1fyO9VJ66Fka9cOA
Message-ID: <CAPVSTghhLyAJEitg_M4oSpUXtL_FAZ84RZ-DuxPsjDJ1AhGdBA@mail.gmail.com>
Subject: Interest in Linux Kernel Documentation and Open Source Contributions
To: linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Dear Linux Documentation Maintainers,

My name is Rajkaran Yadav, a Computer Science undergraduate and active
open-source contributor with experience contributing to projects
including OpenTelemetry, Prometheus, Podman, and Elasticsearch.

Daniel Pereira recommended that I contact this mailing list regarding
opportunities to contribute to Linux kernel documentation in my native
language, Hindi.

I am interested in contributing to documentation translation,
technical improvements, and kernel development. I would appreciate
guidance on suitable issues, contribution requirements, and potential
mentorship opportunities.

GitHub: https://github.com/Rajkaran-122

Thank you for your time and guidance.

Best regards,
Rajkaran Yadav
