Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354021;
	b=GdBfKv/6dHGxE+eKHPj3QiGLJ1wlUqrqnQwnJbfajwItNk/4Wj6q8Qtr4gMpJ5gOAUOl
	 XhoHPQnkC2aDm47C8ift+sg4gHNAANxPg8omTkqhRdQ692XEbYJzWOEp6NYGn0E61oip9
	 p75xAExpKdhyGMjHpGWm1zPdiokO3XlJ4U3Lc1JgGm8R0NCmsQfnxDQ/BclWh1xy5QhnF
	 3jf3HJ2T63i+NmQ4iBzoCDj7y56MGzFlcJH6keifgy5v+NMe5Etq9iEYm5s4NGmc1Vkul
	 vGxdpzT8/2RXVKvcnK5wC0hVKn2EnBB+6PZ/gLcRoVdj7gCMHGSkYYtbR1Dm7WVpRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354021;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Vo9Cgwut3pxhg4wKTvxiZOB6uNsNjI0iPsuixxSvJHg=;
	b=jH0Iz6HZ+kLUXY9ZC2WvPCAstF60IvA6J+7SotUvjf/B7H+jg9ACSt8gksIryc9PVp89
	 JgtyG2tV9PRICvT8YruZr8pjhe/p/BT5jzqOCc4AJCMHMQDrha/jrxylI+ypzNlrtxR/K
	 sg1Swk8qD7y1BOM5WijTONRRTGx16SQHRowJQqISj8j9rwVlvodvboHLmg7WqJ/CxSFWE
	 xZnqDKxI1yupvGa2i51y61DXVz5/SuM/Yq9w+2+8LMpz0Memr7WabLDdGDnqTSYhExdhs
	 /sssJZKVQxre4SclPW4G/+iAHzbBFr9q8lRXpDA0ZePMRMA8Hr436pfal+nZCbENmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYxWAjww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86E3606A321
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYxWAjww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639661F01566;
	Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354021;
	bh=Vo9Cgwut3pxhg4wKTvxiZOB6uNsNjI0iPsuixxSvJHg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hYxWAjwwmzG/JXYYN35HRgJRD/BfSU7E9zk3pRL4V/0JkjvngzmwETwvWaJ6toeD5
	 cUdBwXu1W+3SgyfMybc/C8XnaCNGrK19BEiJ1I/W2sFGMuYEl66Xqf8Ojm7kwFz+LP
	 lX6sQa4H/LdPO+kT1kvf950Be/KbXbaiY1qbJbNHJgnRZLnWFA5amo/RoOViD+MXSJ
	 9Jhj1iM2c3FY42YvKvqNuysrj9RpTMu6MFe3enIDLx3Xiz1ePR16+q04pn7tOWGtbF
	 oDjURweuax9UYMQIMI3jXaNPDCDbbx8Q698jxb/oR4DlWO8Mws4OV+6FDMihJbRKl/
	 GAPpniJxPLCNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599F0392ED01;
	Tue, 15 Dec 2026 17:00:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: doc: fix broken Flash Card Survey link
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735401989.545658.4840771187827965764.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:19 +0000
References: <20261205081011.64244-1-parkhj062@gmail.com>
In-Reply-To: <20261205081011.64244-1-parkhj062@gmail.com>
To: Hojeong Park <parkhj062@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-doc@vger.kernel.org,
 corbet@lwn.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat,  5 Dec 2026 17:10:11 +0900 you wrote:
> The Flash Card Survey link returns HTTP 404. Replace it with an
> Internet Archive snapshot preserving the original survey content.
> 
> Signed-off-by: Hojeong Park <parkhj062@gmail.com>
> ---
>  Documentation/filesystems/f2fs.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [f2fs-dev] f2fs: doc: fix broken Flash Card Survey link
    https://git.kernel.org/jaegeuk/f2fs/c/1d0e52974715

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


