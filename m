Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363867;
	b=xjzQ57RZfuVfwy9k9CRoHAbyY/zWzt9inmNexO1MJHca07VoCrW0vPdpeoAeJxRn6yO8
	 RX/4Ckkut0l4YQiQvZ6cD0hRA4hVGQa9m3RRZ8UzoU/QdTcSKDj+UfaSYxueE1mJ5TztE
	 fo6HjYc2yFWZltZtUlJpzc1sKej6dCSbOeYJN+uzzW0oBSMHZiBf8Ou9EfgDlHz1lLDur
	 +hUyqy2EeEMb8k8L0rCqYfkiz8hdldWDF4sfRT9TaO0NM7I8Q0TU1P7Lln1tC06zPsqeW
	 UYDvKbS5kfP+D2AZ3/n/DFurfBQbq3d1m/pk+xJBGNy7398jVl9MpUR4EPjQBdHJxLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
	b=MrCMIFMcM0JxRj2V63YabmldEeTZVh0ANGGikWYoyaS4g+Zwl8vICfb2H9wR3TD7uHGk
	 NfkT0Zg3bSlKqcwieIRYakbHmnfc5V+hlQIvWinyOmIVhFT9pBLyZ7vwCbBK/qKknpVsI
	 U9ox0puYFNomRRtTr6S2DcW21VDz/NEWhJCd/da4KN1PFYgHz99Rtt0nACHD7D2lexQAQ
	 RwRZlT7utRqBX1MPObbjYchK3cdQQv9qjyP6iPY/FcpbO7FlZXlFbNe/HcRaJHu+svIF6
	 HX4NsTS7feRL8DXTdBwOgdXDXZGXpwapeP+EgwxzKuzPyOifiCq1ygcB7DPq4jD7pXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AD9606A6AF
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AD9606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so824851f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363865; x=1797968665; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=Jaov4baoOafg23f1B5dYUNrS8lu2baSuQdXwlz62ZBjvCbFFrXdOdMUnMxR1+Pam9Z
         Jzpy5OwKnyKX+5GYcypEuNjXjJpy/oV8HhYfepZNWQ9gt02y7sribZDErw0VkgkwaFDW
         b38fv4aoIpDmdvlt/exqAd4uSFr+0b79zF8qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363865; x=1797968665;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=UGcV/s0fRby82VHHdmk3rcij5z7CTw+8SppsblRX5d0LOk+VKGllzoTBW/u20/0MhR
         dM++ViIOg1qN5V+YuZf/JwlQOxg4JuqvbHYZcczGK7jfogeykZ029m91D2E2VPyC+TMD
         G8WTuqE2rR9TBKd2BsBYXthU4m+i7OJG744nz+o5Vj3A7xFvQttDWG8ZTj7aQfD3E+I1
         GyugvoFXY3e1eRZ+nHHhjeGNiMunBrUlWcqpLBoufdY1/yM+7Xudz5ttXRWWBozBU/HA
         OqbQybu7GBQyx5spZNkkzFfim95+oElHZs+p4/+jTkzB7PwgYnw7Peu0Vca5LkSTy36i
         mYgA==
X-Forwarded-Encrypted: i=1; AL+hErHqGWka49cvxcjQx5xqMX2ZoH3xAhORoss+CsvVRJ9xBm62m8Er/s6OFLN8XSIB8vkKTi5KG0IpNAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZDZWuOgZ2C8lc1TSR0JKYgtsIVAMltaFGZogf9DYgYONk1zNz
	dzPfDh5sQu/uwzCs40wFgI74R34GyeqdNbfQbM7xUfittY8OTPi1me0yRSbm8Wa3L5Q=
X-Gm-Gg: AZFdTZdRxCtnH3arUTGv+Nk026uGisWTrtWrr52vOqrpeMx+R7hU3yhSJVefzMdnpI0
	P3Bi5jqR1EWFcrA3TvqgmE+XkFN2F/1RC/fXZDVWlfxW7Bepq3ON7qwI10sT1NG3R94WGbq1b/9
	+7+3+bleYj9V587Jh8QnZWTTWWk0WsR/MFyiJd7GD+Uw5kG/fCELavck3dNBxI+SGypJLhF4EsH
	ja2vYlwnPpLURkjvpkqIW1rgD5a64OJUEEk+0x1SY91KI506OpMysX6NSVa40PlF0S/2u+Bw9NL
	uTTbNBF4NVT625wE/DZ8N3XdyOQP99MmdYq/NUBDVbrwQN9Lh6IInAe4JbQx4AQi0dVCP3+f2Ir
	YsWWN1rmqkOMlNvSLLbf1cQU1WllUzQmRst3Gj0gnf9m8elG7Kifs5qcnaQMGJVoVN5z0Cv4hNY
	XjlP5HRe9bhjY9FIZ3Hb7qECw98wrtVWW9v6XwkoGF8nf9Jn0FtF25xuICH8DVF08V8+EnEGk/0
	UVqYfr2uug8l4R/pJvc4gfLDOjfyUHGP3VJG2EwLymb7686pK50QZ4ElhCUQJWsDqeTnhGd8QMi
	0Q0WzNrKaH649jmqXdpi9W5UEY13fcsLtzxLo/vQskY8PC/p2oS80iiaXPQnW5r4CEpj9Zx0+vx
	hkvOrexj1ZDSUIWkATL965NjGHWxjbyuq49ZkA3bWfurRBlNmmy9m1RtvxPBRdcB/esAZbV3UU6
	fLM10h51pTa5M1c1AY8WcKGheM8yXMdQ8dtP1XwfSSeV8YWe66q15GkGOhocfNkREoxZ9rQJgkg
	ka2mXg/YPoYy3QYLT39EsncAObjhSbt7cVln148dT5hOA==
X-Received: by 2002:a05:6000:612:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea5e7a2820mr589405f8f.53.1797363865383;
        Tue, 15 Dec 2026 11:44:25 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm594030f8f.19.2026.12.15.11.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:24 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:22 +0000
Message-ID: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 2/4] netconsole: show the console of a target in
 configfs
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The console of a target is called netcons_<index>. One needs to know the
index to find the target in /proc/consoles, or to set the loglevel of
its console once the per-console loglevel series [0] gives each console
a directory in /sys/class/console.

Let's a read-only console_name attribute to each target, which shows the
name as /proc/consoles does:

    # cat /sys/kernel/config/netconsole/target_beta/console_name
    netcons_1

The name is chosen when the target is created and stays the same for
as long as the target exists, so it can be read before the target is
enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 54b70ff256c6..d208c6dd47d5 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -1011,6 +1011,13 @@ static ssize_t transmit_errors_show(struct config_item *item, char *buf)
 	return sysfs_emit(buf, "%llu\n", xmit_drop_count + enomem_count);
 }
 
+static ssize_t console_name_show(struct config_item *item, char *buf)
+{
+	struct console *con = &to_target(item)->console;
+
+	return sysfs_emit(buf, "%s%d\n", con->name, con->index);
+}
+
 static ssize_t ratelimit_interval_ms_show(struct config_item *item, char *buf)
 {
 	struct netconsole_target *nt = to_target(item);
@@ -1796,6 +1803,7 @@ CONFIGFS_ATTR(, release);
 CONFIGFS_ATTR_RO(, transmit_errors);
 CONFIGFS_ATTR(, ratelimit_interval_ms);
 CONFIGFS_ATTR(, ratelimit_burst);
+CONFIGFS_ATTR_RO(, console_name);
 
 static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_enabled,
@@ -1811,6 +1819,7 @@ static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_transmit_errors,
 	&attr_ratelimit_interval_ms,
 	&attr_ratelimit_burst,
+	&attr_console_name,
 	NULL,
 };
 
-- 
2.56.1

