Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999591;
	b=Nv+aSlRs9Ge7ycYru/IMLKHITTCEL/qAwDw3ByJYih3DCk2zADrdl2+RCKN442eM7DTv
	 70NHbtbJ6FLQxIxuByqpL1yt0BtUHR3p+7Ztx31PGT/KQIeXAJEPJ4xhJyHpVdSRuk0eQ
	 VzIkV9cnB13nN+IbtLvFZdsipcNvU8uBPldeUi6P7Htwl1BuQbxTBWEfeUB4JAXcNehl6
	 l3GEbEuAHFGqXCyM4sSiB8sOV3nfTtAvdmE7XSMmZy5OD6T8JV7lxrYwtOQUbhnrW/sE4
	 emEfo9eIHzHUz52JXrxoNDAnYnciTPCuhKJ4/VumIUvyj3hJq13rc7t1B9z9v2LFx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999591;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=1WnISUuBNDY42AAdsX9kcsjvNevIWU+EB6Sv11j8+rY=;
	b=COghPo5T8rVpFpDWjH25Jec3/w0adfUPrpVBQ9bG3A4xErUjQurddpyg0cRv/QKwwM4L
	 z3Hpode3h8ZXPTEPUsBw2H8o9wfEYQPSQuU75efFz6EdCbzzY3zrSlhMXui/2cyCnyl9J
	 1Vhtl+i2rhIxJY9Wyk2drfb8SQU9pXd45xafdQTr90qHSp+guEJvmwAk71E87wmCUoYxK
	 zzUZfTe2DhvzONb91w+4+B8PUjm6il6/5o5BLyUbisOeoySlWUFeNY0U9lOKGqvPKmS1V
	 jle6+7I+2l0rmkoYtwOHuz+x//uk2VfyI5lBWHHe9yNc/jJi6ker6jka5b2kPZi729Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KJTETlZk;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E44606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 14:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KJTETlZk
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id btfoxjRXuX1kwc1gMxIUnU; Fri, 11 Dec 2026 14:33:10 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1gLxpaJpl0cZc1gMximya; Fri, 11 Dec 2026 14:33:10 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1c09a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=iHwBjlyiAAAA:8 a=0uyGxbwpAAAA:8 a=Ebc2icA7Rk94hy5yDVoA:9 a=CjuIK1q_8ugA:10
 a=uNSKXYNwxGiU6LD0JREI:22 a=hZY3xirRavLfAPdBY7Wt:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=1WnISUuBNDY42AAdsX9kcsjvNevIWU+EB6Sv11j8+rY=; b=KJTETlZkjUMSP2pfHOny1boogR
	EtAJNOyEIJqCo5yb3VepYIftvhPN4fBToUJO0A+tRFYD6CefVfJwsF8Oa1jJ3jUXf8nyefF7HTsba
	OV1oofvljgHBV50B1IiTf77aeGEozs8uzGqI/pCc1M70A3a+7dMCcxQLwTTvi4h5WtpWuz2dULct+
	F5HOuE3hZiFQF6v6jbWuN7ir//OLA7wtizN78ewhyZDwzZ27bufCjpVfSqUtkokD64TDlMX1ITGcG
	/5dxYRdbCvPbSqwLnrNY/qXg3quZWeeylLT/EJnPgFHVZjrpP+CpZoA2lD+o4bGQ9P4pfuBQzEAzT
	OUfIqXvw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38892 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1gL-00000001bZY-1gOz;
	Fri, 11 Dec 2026 20:03:09 +0530
Date: Fri, 11 Dec 2026 06:33:08 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Cryolitia PukNgae <cryolitia@uniontech.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Antheas Kapenekakis <lkml@antheas.dev>,
	Alexei Solcanu <alexei.solcanu@pm.me>,
	Pei Xiao <xiaopei01@kylinos.cn>,
	Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH 1/2] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Message-ID: <5336e4b9-dfcc-4499-83c7-83c7e3eae5fd@roeck-us.net>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
 <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1gL-00000001bZY-1gOz
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38892
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 69
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEVif9DTI544Wkg+qjQHl0LJwZtbbJPxXEd/eR241CXVV5xz/kEUub96Y4cISnxOmSHtZ2GsRJBmh+ikDdAw6bWMw3HS8PUlPmZsdmi590YqQ8saoa2n
 kPfb5gQ0qwjNPDOBwpKQM766SVmko2z0S0VphoCXB1z4CKBc4rgpaTBqgyqbDZM7CK8kFEBeMnNKNoHT9379fQqZ0/XyAmf/5PYqllOZbykHBTCdDSLOYjQw

On Thu, Dec 10, 2026 at 03:18:41PM +0800, Cryolitia PukNgae wrote:
> From: Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> The GPD Duo board data is not listed in gpd_module_drvdata, so the
> gpd_fan_board parameter cannot select its quirk explicitly.
> 
> Add the missing entry.
> 
> Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
> Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
> Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>

Applied (and added Fixes: tag).

Thanks,
Guenter

> ---
>  drivers/hwmon/gpd-fan.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
> index 547d6d0bff54..ea9b51a053b6 100644
> --- a/drivers/hwmon/gpd-fan.c
> +++ b/drivers/hwmon/gpd-fan.c
> @@ -244,7 +244,8 @@ static const struct dmi_system_id dmi_table[] = {
>  };
>  
>  static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
> -	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, &gpd_mpc2_drvdata, NULL
> +	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
> +	&gpd_mpc2_drvdata, &gpd_duo_drvdata, NULL
>  };
>  
>  // Helper functions to handle EC read/write
