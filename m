Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432304;
	b=p8oCBbw1YXJ3FsmRS3fIK+C7qzmpdJ9/hdqMc3zVHxjnj8JEZWYf5xd/7fv7fZFLvNon
	 6PPkiemdmDFULildFRXgF9Q8aRF51e7QuEsVXcRJuCSKebV77imgBLbHxIAQGP3SFmM1w
	 8OWXSHBEzHqhx9mASuRlOGAW2jQ2Cgew2JJNaAi1YHExOjovs4ssB0zyzd7NCWPvZl/fH
	 RX6FkQf0BtNp3bDhKIkYJ9V1Eqg+YBcM6oqI4Bh2vTAyvYqqF4UI5gVhsc4TZ7kMqKkVE
	 TbwPhkgnhgflVXYaoHE0l3m6MO+eP7LNo9PzHeeYxZsRvll7vP8Dgos6dWsxfu7j2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
	b=HbeWxp+PBOJ3zs1PgumFXx+vNM3j42aevcFJquY2EjUCKc0RpBN3PdQWg+hKB/FCUggR
	 yqkUjIt0U6qCQ347CGS550dZfGEHcfk2l4wvRUHu0LnYFQcK1LPaiMb7nocpMkUNDi5c6
	 HkJsirrXAphfQ+yeJ17wUzTJ04c5jWO4vCKZ0HtKyoud3JXLaPGxoa+qF+BrOscbsqib1
	 uf+BsWADe0d3k3Pkc2K++gNKcFeU1LbDlzEeziM23GZPOzubHvQHzgyorzUvh6cFZA2BA
	 qcP7jG96qYLukQVbUGe68p+iAGn34Yqk2/OUy7HtWG/FW5Beh2G4kfixwDCSsboht2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAVp6iR8;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E662606A333
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E662606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAVp6iR8
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-930f7b1eb68so182793385a.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432303; x=1798037103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=ZAVp6iR8PZIgZaQ2tQFLG0wDBrrke+fnM8BrjnHl1aEqE6cXR3R3eZHuShiMit5vH3
         Kc6hD9yP36K947QHuWYDTsMtFGZZwGgpdxmiWJ7ecXyvIz1by+hpEcAZFQlIxAv9rlyg
         3i0mw0lzra0sDrAdNRGCu+qlf58W8t3uIq6M05c04HYhXhXCvEY+yBXBLqSCjSdZ0y76
         rEOr3j8ys+dF1PnyPSLMe1ujhocCbFRdSUlXIa2D4e5J6u8S2PEQMgvgNE+7vD1W89vE
         WZo/QDWMcyY0x50+AK5VA8bjCwZdjsPKpUhbgttsVClSNGys+faKwFmaf6Pg8weEUON2
         prHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432303; x=1798037103;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=XJDBcUx+ngTTo5kJ6CnPTqmLR5FaJFGzYT6GKSIaI2q36o5EhWwJt0EbqpqCuFxw12
         f1xLCns8U2ObiM2iSJCmhlV64l59Y+l2S8Wpkbw9kp0+mSp2JVUy4SkFHkKw1fxzARVG
         F9eCyOWD+Y7/XUFW3PkklI2rza//2mFhctWiBeYZ5nBo/NdeaSq9Rcm3cCCq4QCTPwjW
         rLowIIRYO2QTwU6xUTzU0cgsUwutagBcaKsU3ilFmYfw38fY6U+nLT6Jod9l16bF1laH
         B25qoAWmUzQLGCxS8UrN9WhwbwWiC0AzFb/1vIYgwXaZHUKi6iQSHF2R/5TJsi99DfDB
         4ttw==
X-Forwarded-Encrypted: i=1; AL+hErHMF945jT4Ykyz9G0iUHqH4oz+xmXGd4k+EbxoPyJxyKx1b9q9f3/ocx5pR90Zysf+DkKrgcgW6j+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5S1rDAf8QsYcOHTEjdVYhnsjIgz/2COflhVGCeTGinMhLsGfe
	vR+HN9QUbwU3ScU8NGyCYt7Pl4PrQP551BEYseCiK300WvQpvheP0qxd
X-Gm-Gg: AZFdTZfJDAAarMQReACJc8Y42qY0eL5YUNndcdDPZDb/zlO4htWupE9bpMrpq0TzEIW
	k9bTPrGDP9XJzqESEAedx+Zz1fk0SkCgxNZXhtTXehd8PSOEKumDe/F3kAm0eGon1DAY8qxGfL5
	YAcoBS3sQypofgDAIZANw2sJCrFQy/0cG2PubsGGvcIFH4WfbPUGOw7mkSMz08IunivEdCiD3XO
	+vSbkFi/XonKZPRuPyB9Di30jh7CWb0iykhpD4BscBAtLvipOdVYk3MilGVDN5yMMxeDLdCA0Hk
	z48QppJ+VG16OnwN5a/9jj+EuYdXEDPBRgqXVeeIBnsoqHGxNaFuZeQN0SU1FyTFoIXJolgVUis
	dNw1utOKT8S4JMcxfJ9dn6HOfh/REU5/YfudFA+dZQAOyASH1nEZvGhaN/iIuG3GrQcDeMS6jmC
	TOTAkmLUBGebs0pul5jD+Ejabdaq6QOizKj2sMc9XqS5oOHasYDhnUdGO2EEvEx8HK0aH/MacwF
	zt+hieaTE94e+7oeyllx7hU0JzYERSFwUlNgu0A+zOOtdP5xncP7YeROs7Und95wiJP1hd0FtIC
	StyLLthJWNuZfwZF2JxHzQbZqSG+u086HbzSIZw79ESNwM9GyfwvIu7JHg==
X-Received: by 2002:a05:620a:294c:b0:94c:9a22:732b with SMTP id af79cd13be357-94d80ee6908mr390725485a.65.1797432302762;
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm193442185a.2.2026.12.16.06.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Message-ID: <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
Date: Wed, 16 Dec 2026 09:45:00 -0500
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> Once pre-populated keys are used the keys themselves
> cannot be exchanged; if a key rotation is requested the keys themselves
> need to be updated via 'keyctl update', and the key serial needs to
> be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
> to start re-authentication.

Hi Hannes,

I tested v9 with nvme-keysd, on a kernel with KASAN and lockdep. I
added the kxchap options to NVMF_ALLOWED_OPTS, otherwise the connect
is refused. I also applied local fixes for two other issues Sashiko
found: the uninitialized 'ret' in nvme_tls_psk_validate_key() and the
missing NULL check for ctrl->opts in nvme_auth_clear_key(). My tests
do not exercise these two.

With these, the host side does what we need:

- connect with kxchap_host_key and kxchap_ctrl_key
- nvme-keysd updates the key, and the serial stays the same
- the next controller reset or reconnect uses the new secret, without
  a write to sysfs
- writing the serial to kxchap_host_key re-authenticates at once

Please keep this in v10. The text above and the ABI entry read as if
the sysfs write is required to rotate a key. Could you say there that
the write is only needed to re-authenticate immediately, and that a
reset or reconnect always uses the current key contents?

> For the target side the configuration interface stays the same, only the
> 'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
> key serial, too.

One more point for the documentation: the lookup needs search
permission on the key. With the default permissions, only a process
that possesses the key has it. Writing a serial to the nvmet
dhchap_key attribute from a root shell fails with EACCES, until
.nvme is linked to the session keyring ("keyctl link %:.nvme @s").

I tested DH-HMAC-CHAP over fabrics only, not the TLS changes or PCIe.
I will test v10 and send my Tested-by for the patches I cover.

Best regards,
Martin
