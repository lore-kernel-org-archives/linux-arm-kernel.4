Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2012B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPPEqw5r;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gNt/5U7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FAWaYqUnRzoTtGWl9+JKqb5r5qqxmgb4E88dkHyUb0E=; b=aPPEqw5rJyPocm+GhOFd5ONQPJ
	osburBP3r4NEtOHNCctMLvWwUKqNXp45X9mzQI7cX0UgbfE42q5OJylVj5B7LuglVcwyTBVbwrGvN
	WLvlSE/gA4VUflqQ2dKJ+MZUqcYCQWHpcsUXztnOjO8CAGGUa4qr71ic3DHTy+EQTYwG8zhn63c6I
	0EzVnhLAuSEMkrBwybr+HHQ60lFnjY3seMp9IxGIIzeVOx9s5uhNfoUL00v0BzqAJDp+wpzbOD0/5
	APeVYb6MJqCtpAIF69to78p1CIunoL9uQT5z/SzVvUrdRSIAtmtRSXUHzr2Gda07e7NKelwVWHpyn
	8cvcSYbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi93-0000000F5pF-0Nze;
	Thu, 24 Dec 2026 12:42:09 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi8r-0000000F5jw-0llI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:42:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FAWaYqUnRzoTtGWl9+JKqb5r5qqxmgb4E88dkHyUb0E=;
	b=gNt/5U7qzGxUmHNr961SzgMSD60OFm9lYRX2/wMre0+9Gef4DOIB6jrJwuZTKWEA73E1hQDGc
	ycglcj0Y/h246Taa93daZoH5PUzVGOiXZCmfaDOWBsxjj7cIxx6WHhj95PUZd9nQminLO7EyTZY
	H3rVC7uObFbS+UtJTxE+Atk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jw7jy6V04zRhQV;
	Thu, 24 Dec 2026 20:40:06 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C88B04057D;
	Thu, 24 Dec 2026 20:41:44 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:43 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 0/4] arm_mpam: Expose the MBWU read/write bandwidth filter
Date: Thu, 24 Dec 2026 20:41:58 +0800
Message-ID: <20261224124202.2712922-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044157_564901_0ED64A3E 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MPAM MBWU monitors support an optional read/write bandwidth filter
(MSMON_CFG_MBWU_FLT.RWBW) that selects reads only, writes only, or both.
The driver probes MPAMF_MBWUMON_IDR.HAS_RWBW but always programs RWBW as
0b00 and does not expose the filter to resctrl.

The patch organization is as follows:

- Patch 1 rejects an empty event_filter configuration, which has no
  defined meaning and conflicts with MPAM RWBW 0b00 (count both).

- Patch 2 saves RWBW with the MBWU monitor state, so a power management
  reset preserves the selected filter.

- Patch 3 moves the MBM transaction table behind
  resctrl_arch_mbm_transactions(). x86 keeps its existing names and
  behaviour; arm64 provides an empty stub.

- Patch 4 adds MPAM's reads/writes options, makes mbm_total_bytes
  configurable when HAS_RWBW is set, and programs the selected filter when
  reading counters.

Tested on QEMU [1] which advertise HAS_RWBW and split modeled traffic
evenly between reads and writes.
- MBWU delta over 2 seconds: both ~20.1 GB, reads ~10.0 GB, writes
  ~10.0 GB.
- event_filter: default reads,writes; unsupported name and empty write
  return -EINVAL; filter changes apply to subsequent reads.
- Without HAS_RWBW: event_filter remains read-only and counters stay
  at full rate.

[1]: https://github.com/ruanjinjie-eng/qemu/commits/mpam_rwbw/

Any feedback and suggestions are highly welcome. Subsequent testing
will be conducted on real hardware.

Jinjie Ruan (4):
  fs/resctrl: Reject an empty event_filter configuration
  arm_mpam: Save and restore the MBWU read/write filter
  arm,x86,fs/resctrl: Make MBM event transactions architecture specific
  arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter

 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 +++++-
 arch/x86/kernel/cpu/resctrl/monitor.c | 18 +++++++
 drivers/resctrl/mpam_devices.c        |  2 +
 drivers/resctrl/mpam_resctrl.c        | 71 ++++++++++++++++++++++-----
 fs/resctrl/monitor.c                  | 37 +++++---------
 include/linux/resctrl.h               | 21 ++++++++
 include/linux/resctrl_types.h         |  3 --
 8 files changed, 132 insertions(+), 40 deletions(-)

-- 
2.34.1


