Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310311;
	b=QXUHkpEooR1QG3T5+gyO++qd0cRE4QO8/MV6YE+ZNNmJKWFYOa+vkoBAa3o5khhzvvPU
	 cFHndr3ytxcqHYtaVQiVHNORYxHKs6xR8vep8LhQj3psi4tv1Zh3GsLCiiQDQJ80h9uT3
	 bZ1dwPKJlGqQ2yKysEa9KzH3DsVqX1wh8pswjVBHMgrHgt3DUGSP5EqnXrCvR13rXweE/
	 GcEp2QuM4Fj5JujabvagNulfq5ypVcx2GJhMsGjsySe4OJXwPbXEbEGzyVUmXUgmAazzT
	 bc5F2AwIC6pafYGBBu0hUsapHpSnNvuh+GswPuU/lvA64r3Tb8QQUkRD5CO9AsiVKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310311;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=avVz2kgXDdipxzlHpsT2+90dwv6m4+LTmLWFQNTSBvQ=;
	b=aknN8SiROplFXGwKg3gVvqrYzPcK5aBwvytwQP2OEKMQ+HXyUcS0nVQkPQ0fep8LRDQb
	 EiOLpTm6a1DY+dWZDfi4fz9tHC4yq8jJw2RoCZQTLcAqsJwfoh1DOSWWHUy50+E6J7/6X
	 l+XAXMyxXN4lEdkqvJ7X3y4qW5QZ0NTrNN5XXK7fL18Zskcbv9AL8TYgZRltk58PD9epQ
	 cMAUX+homHSBUC5FmPJaucSbJ1FyqIkfOW8RfY5PYS9DIu6XideyMvCkPsLJ8EmA8LGVP
	 rj7X7yQIDgq+l62dVnLOg/PrX6w7RVnxU2Cu4FY1fiNetptc7Z1hhBsF83UPb6vpyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dEGKMbOl;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C622606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dEGKMbOl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796310310; x=1827846310;
  h=date:from:to:cc:subject:message-id;
  bh=ONbhtbkRwO4b/OqmOoZdw+iLm2nOVjDuo6lSTWxo4Pw=;
  b=dEGKMbOlYYwRi2nlT0OhcmJm2CRn2gu2toWkhlT3lyyYnWS6VPKwm+nD
   McER6lKKb3qyWdbx53AHaVQnjmk0kH/vxVV1NmmYB3apqpxfF0ngO+bOo
   L1iXNXvt+lv8mL//A4JiOO+gzw4N4m4L3+lLovHuNTFrT2X8sQ5nqYoZl
   mZOexDEp+shcZc77Jy7l7QOWiygd5p2Tv/vF5fvJ2UrrmkMUd2XGGE+pU
   qHmO9KP5OR2GF5ajy8Xw6q2aMmTbjap4oQNxT6mSDdC4/Aga9bD6jby1O
   6rp78YPOimfUucvBdN7sV3zVxv6fL3Gcqc7mORetbOwzNxSrfQRcdZzv8
   g==;
X-CSE-ConnectionGUID: 6cL7P0gDRdKdds+d+1SoVg==
X-CSE-MsgGUID: jd4c8bdOSG+zMf7hfMOhbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="25980"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="25980"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:05:09 -0800
X-CSE-ConnectionGUID: Q5/17/egT5m6V4pDO4Wqhw==
X-CSE-MsgGUID: CwKrNzDjRn2FES2Mu3+JXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14068924"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 07:05:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8Mr-000000003nO-46r2;
	Thu, 03 Dec 2026 15:05:05 +0000
Date: Thu, 03 Dec 2026 16:04:49 +0100
From: kernel test robot <lkp@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, intel-xe@lists.freedesktop.org,
 Anshuman Gupta <anshuman.gupta@intel.com>, linux-doc@vger.kernel.org
Subject: [drm-xe:drm-xe-next 4/5] htmldocs:
 Documentation/ABI/testing/sysfs-driver-intel-xe-amc:1: WARNING: Definition
 list ends without a blank line; unexpected unindent. [docutils]
Message-ID: <20261203160326.de2YUA8C-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: a7203f33910e05f4824bd06a172655563e0be6e5 [4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261203/20261203160326.de2YUA8C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203160326.de2YUA8C-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Using alabaster theme
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
>> Documentation/ABI/testing/sysfs-driver-intel-xe-amc:1: WARNING: Definition list ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:410: WARNING: Duplicate C declaration, also defined at driver-api/basics:453.


vim +1 Documentation/ABI/testing/sysfs-driver-intel-xe-amc

   > 1	What:		/sys/bus/pci/drivers/xe/.../amc_alert_reason

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
