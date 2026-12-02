Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223193;
	b=uMt7rQASE0FjS3F3m8goWhvf7SukcFxHRddaAvdKeIueRHC8lkymFisRccaF4/KyxNwm
	 i2NczsG46Ri6Ac+keHebEiK78Vczm/OlDf7RGq0TVXqSiZWZpfaONEVVOIiaXSPbKG/0B
	 KDmD9/cEJQk3awzdpC9CZY4UoI7oejO99AN4fM3KzCHmklMvuNicdBhBcYucaUd1fQKfT
	 92m6o4x0XH0c3kJdlP2yOkkQq0dx2UKtNJL4Oor/o74S4y3YucVEHmBjdKD0hAn3z71T1
	 cT4ab8HZYtcxL2Ey9Ftd3q3cOxBigTDFoLo2IkPtdTPIYSJTi/MFJicMd+NzOPC732A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rNesseRYXgW38qePQSa3yzLsAAjoqr6fInFhhWg/PPc=;
	b=1OzK926snVzYWzm8kJu+lX4dq2E8HfpUKkgkYPVChJcZWaxyGjKBhjm+rAhwr9B9wSlr
	 zUq5Ap/9vf4VlFOhQ5rGUhGM+KI2b23IWpk1f5YziD3Z9gvMqVgC+bHxwY9nigDl9gtOq
	 zscki9Z5TAp7IJaZ1YnCsQL0oitzENdLmApfFq2ufkjpKopqJXjD/aWk/5e/4S3HNWn3V
	 WZfT0rlA/P2i7egi5TSo5WayW3lzg0gNa8cQDTsnNWs1cPKYaON/fnUlbzHbdltrQPP4n
	 VgmdfCFo7txCRQUEQltnWN+zGoF1107Fr4iAdOa3krpimMuFkXIxipHSOsVlqLDFmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkO7LxSc;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FEF606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkO7LxSc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796223193; x=1827759193;
  h=date:from:to:cc:subject:message-id;
  bh=rNesseRYXgW38qePQSa3yzLsAAjoqr6fInFhhWg/PPc=;
  b=fkO7LxScVNe2NfkNqP3U9fpll4143EqE87YkpSsR8CIvMo0H0AcDPREj
   /jWuie45ALMOIWjcbtuIut/87FkguNMZ8J+aZOxVlwNs/xEwULDsUrCl6
   BDG4LDK9gIHT1wLhZd+NydGjntlPXmu82raSBqWNwMOUpT1JQpFrkxnSg
   JITyHvHITPMspQYvOaUfU7FYkZJUsgqWdzyM6+o4AuHqH8boz2mK220CU
   4zRv4f2gYUq/UuWOKLAPmZA8AqQ81zXxlTHR7lleD/lUO33cfkbJyf0ND
   wbpkYStwHCtBq+TXOymeWC9FvCM3yGp/Yy1aE+NT2xQgAnBndMaYF5W6u
   A==;
X-CSE-ConnectionGUID: /xTAwdE+QvupbuuoPxQMUQ==
X-CSE-MsgGUID: 4SyzCOW8SWCG47BYfyiyqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5166183"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5166183"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:53:12 -0800
X-CSE-ConnectionGUID: ZAQto/g1SNetcOKZEGxhvA==
X-CSE-MsgGUID: uriH3GtbTPC4pgryo5UmPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13562443"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 02 Dec 2026 06:53:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYlhk-0000000032I-2YsD;
	Wed, 02 Dec 2026 14:53:08 +0000
Date: Wed, 02 Dec 2026 15:52:11 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-doc@vger.kernel.org
Subject: [bcain:hexagon 96/102] htmldocs:
 Documentation/arch/hexagon/bpf.rst:32: WARNING: Title underline too short.
Message-ID: <20261202154814.0Kp12IWn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: 66cc69ac5c2dc85ed07850aad283d40dd1857668 [96/102] hexagon/bpf: Support kfunc calls, private stacks and struct_ops
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
docutils: docutils (Docutils 0.23, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261202/20261202154814.0Kp12IWn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202154814.0Kp12IWn-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
>> Documentation/arch/hexagon/bpf.rst:32: WARNING: Title underline too short.


vim +32 Documentation/arch/hexagon/bpf.rst

    30	
    31	BTF and sched_ext
  > 32	----------------
    33	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
