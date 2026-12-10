Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918509;
	b=lxq+LC7O2/Ofhr9p6LSRGpPpTcXAOFAfV3CRWdQG2FuLvnNhqWvSj8UKRgsvpSMErWG1
	 7NyivQLdmSSNwRH/vuzBuc6xJXRoR7u56TRKXJ7/FFLUd0jnSri6jczU6CsLZMtawZo0k
	 HrZjdWeASVyWTMsKniDVdr8YR4RKozyEK0o4PUKL1HcWOxcLPKyDoS7o+wSk4pfx4hHk3
	 9Iwcm3k08IoDxbCcmeJd8qVOJbr9d9yHiPDZweWr/f7FpS4CTtGM2U2uiqZs5MsXw70NJ
	 HBVj2prwO2o4iwj5emJQCE6jcoMzdL79pZFh9MTC89t4WyIPYYXhOO31pV9okZ2WdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
	b=UgwEn0kkSOficAXAOGtElU2DOTt4dZAwNg0GBZ3RA8j1TdK9ig4hs2QQL8650AJkDp27
	 lz6if2L8/7T0wHd53de5ApFeMmgj2JSiFAMNLCFetwleiFw06nX1/Z8fr4h2OuLskSo01
	 tis04fgS5TjTli+lGpMPWva+rKUSLQXPy8wLw6p061MHPwBVD+8jIXATKyYnWnRuKLRoT
	 pRjoShu209GWuiZCcp4IwluEpG/sFwncKrTyZLbGd0YOwPx7TyhZpBNIQ3xCXRahMn4Yj
	 PbokLTgu/yVS+3KKdNz+UOCHEZv55XkaV2THWkolgFLCDB2fB9GhifVJdSoIgTq221w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9A8606A327
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 16:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1611664f8f.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 08:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796918507; x=1797523307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=N4GT8mOpIdFhJ2yboeU+zHVr5hhXFDEdEI+aZk2YYGOikYZL9JwOewEZkJBKTHFako
         jW8dMhBnmV7iuQvp/IgaqLmYBnsVLdbVGReq5GMSOZKH1jqigJBjRUEKFQxa3H3P3IO4
         CLgClBI3CCuPVec4YABRpE/L5A2VeHkbrPzr/uwfBmkkjAx8+rZK8Cfb4+Sx13BrDF9z
         xmzA0TEGUOFOt8cd1ZIMR7U9lhxJIxZVRzc3rvr/22yL8J85U0lLXbZrjL3cxXAhvq3R
         MD/eiDzeVS+MHM3krw6ckxN8m3lOD10d+4HovLxMe6sUlLFQKZbfDdHT/9TfQ7tnjD0x
         4u9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918507; x=1797523307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=o3HN4duipEuBJLTvMA9MJQJ06ZocfTi2xpRIO0TMMwAAWjj1Xj1lSyIOHVPfTDirhM
         LQmlxEUJNzpecwyfVT99aXdCuAZhSeVe0f5xo+8lSxTfPJTeKKNFu9wYrDPfjOu65I2t
         hu8XEwveTEZa6AOxSsZytMUDw3pdYPXMU6mLoKRKBocjOS3cTGCOYoQ/o5Z9zjBMmW/x
         G0AMJWQ3qiwaCSWIreXu3/wT+irq3sa7fdTBp+zo4DLvtcqANCYPwijsnz3W0IoJ4Hwi
         deum3Mb7lcVj/ToLSzkIi+bdMJQgaPe4ovGmpMSCPo0vI627+xCPuASk8QH2T3Jk13Za
         4zVA==
X-Forwarded-Encrypted: i=1; AL+hErH92syitvQVPVMCJYaUmb+fakORfybyRhcN6huRjM1F0vi6Y91NNLYWoticmcRcbJyu2u2UrlaHOjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZXWe2lwpbeY2TVUrnmNbQGFbjJUd3vOm9Cphfojl6VUboVMxo
	zFF9YKLwExoooFzDCIqWPXqW42JwqeXU9rMLbh8cIl9vLs0jKGG7+ckt/TvKJVwAk0U=
X-Gm-Gg: AZFdTZcfpCkuURvwW6ysbskEKv9xl9PQ77L46kfIQIMvfdkF+XS3GByS5m8a/JoSelv
	UQ8ui/Dr4ibcgdw/VFd67Mm7pnXCJv6It1u9enlT34i3NMiaPvnkp0z2wwOLB8AzCMmBfSAjPbR
	r0dXWgiLK3ZbUe+u9fQic5sWB+fMcPNJLlSWeT/bJPAgdGENvSdjipu4CUTUpjWsul5RYs4s1TV
	ZRLijKXt0mhLOQ/r4TryO3s7b9ngp3t3aDL2gP5E/4Hcxusa5W25jT/LWlW9Q+yvl4VhdJWy1QR
	/LH8EN47gFmTD3Q6JZIRIZ5Nykf8JnC8yfW0+udobeZ/9tTA7Egmn8i5acHo0TD7Qh7XvI+n+U9
	qrLkUeWEN1X8Pu57nUHAFvfp5J1OgRba+Oi9JX/okFmWMELFedybb6fgTJKO8zxjOls4LzEsrrL
	T5JVRE6OewcLz29HsiKNYV3cVYGxdx/hkpIcIoiBRzaVh0WODqo08VCx8es5Ucg0PyPQg8FZSwt
	9Dic9oPQSpbh40WzLqQC4lM/MGLg/bECpDaDfoJuoi+OxZ/wIu23+QKQ/OxoR9JzCrHJAJGN2b+
	BlifCxWhN2hd7wNeiRw8
X-Received: by 2002:a5d:558e:0:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e04a82ce95mr8813657f8f.42.1796918507182;
        Thu, 10 Dec 2026 08:01:47 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14040213f8f.42.2026.12.10.08.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:01:46 -0800 (PST)
Date: Thu, 10 Dec 2026 17:01:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axrM6F6kueIpBHzl@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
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
In-Reply-To: <871p7pzbn8.fsf@jogness.linutronix.de>

On Thu 2026-12-10 11:19:31, John Ogness wrote:
> On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> > Since commit c83a20662dd0 ("proc: Add nbcon support for
> > /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> > console, but the table in proc.rst was never updated. Let's do so.
> >
> > --- a/Documentation/filesystems/proc.rst
> > +++ b/Documentation/filesystems/proc.rst
> > @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
> >  /dev/console, you may simply look into the file /proc/consoles::
> >  
> >    > cat /proc/consoles
> > -  tty0                 -WU (ECp)       4:7
> > -  ttyS0                -W- (Ep)        4:64
> > +  ttyS0                -W- (EC N  a)    4:64
> 
> What example are you using where CON_PRINTBUFFER (p) is no longer set?

Great catch!

I have just seen it on my system with the command line:

nosplash earlycon=uart8250,io,0x3f8,115200 console=tty0 console=ttyS0,115200

It happens when there was a boot console registered:

void register_console(struct console *newcon)
{
[...]
	/*
	 * If we have a bootconsole, and are switching to a real console,
	 * don't print everything out again, since when the boot console, and
	 * the real console are the same physical device, it's annoying to
	 * see the beginning boot messages twice
	 */
	if (bootcon_registered &&
	    ((newcon->flags & (CON_CONSDEV | CON_BOOT)) == CON_CONSDEV)) {
		newcon->flags &= ~CON_PRINTBUFFER;
	}
[...]
}

Would you prefer to add the 'p' into the example, please?
Or is the patch OK after all?

> > +  tty0                 -WU (E   p  )    4:1
> >  

Best Regards,
Petr
