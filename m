Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE76606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 09:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bsdya9em;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mzLjFtxR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GWfPYEJ9Ol1zrZPVrU4YsZhe/Y6KREzB7hB1xVfqF0U=; b=bsdya9em+GEuVfx+TQJuAGRKR5
	DzwN3yZZkadGmS8EQLOeQ1xsdhzObvmfLpOk3vmIdFCM5QmX6rUN4Tckvww9OugCzsavq2AvcMQdL
	l2Qscn9w7N9kMF47/629Msr5+mar8cuKj3pxy6iXKjwHL1TirGj8E+2yK3KRn3oQFeU2QRg6OmqNK
	mEFLcm1Nf4m+7k7IXuI5x0ZAST84BV/WAzlJCmm3ae8W3/5s2GpmDTFc4jfmvdCkfB/LxnG6NBaAE
	jEn5OMFeVOr6cTCBBt853HDgq6frqnlXNvOjyTeDpXKYv3uinzri0XWiM6MikEuP+L85tSd/x0o2F
	tjoHk83A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Or-0000000GAnP-0cXC;
	Fri, 25 Dec 2026 09:15:45 +0000
Received: from [113.46.200.225] (helo=canpmsgout10.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1Oe-0000000GAgo-1pF5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 09:15:36 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GWfPYEJ9Ol1zrZPVrU4YsZhe/Y6KREzB7hB1xVfqF0U=;
	b=mzLjFtxRtrtDZxrUo8ZM+ag5IYVVt7tMDRpN6dTieZjlM8/KjNXPNxTXT7Xp/5poES6OV829n
	lblBJO2P1UDSxhKBswOJk6orw0s/+AoxBMOO2noRW8Q19UfQEXPNCsJEy7uDek3RHCd1jEKj0wy
	q29VTHnbkUNrFc00jwTv4kg=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5F6tqwz1K96k;
	Fri, 25 Dec 2026 17:13:37 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D24B74057C;
	Fri, 25 Dec 2026 17:15:15 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:14 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 0/6] arm_mpam: Expose the MBWU read/write bandwidth filter
Date: Fri, 25 Dec 2026 17:15:28 +0800
Message-ID: <20261225091534.2823633-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_011532_828271_D26F8F32 
X-CRM114-Status: GOOD (  10.44  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
- Patch 1 rejects an empty event_filter configuration.
- Patch 2 preserves RWBW across power management.
- Patch 3 allows configuring a monitor without reading the counter.
- Patch 4 moves the MBM transaction table behind
  resctrl_arch_mbm_transactions().
- Patch 5 requires RWBW support on every RIS in a vMSC.
- Patch 6 exposes MPAM's reads/writes filter through event_filter and
  applies filter changes immediately.

Tested on QEMU [1] which advertises HAS_RWBW and splits modeled traffic
evenly between reads and writes.
- MBWU delta over 2 seconds: both ~20.1 GB, reads ~10.0 GB, writes
  ~10.0 GB.
- event_filter changes take effect immediately: after writing reads, the
  first read 2 seconds later already reports ~10.1 GB without an
  intermediate read.
- event_filter default is reads,writes; unsupported name and empty write
  return -EINVAL, and an empty write leaves the filter unchanged.
- Without HAS_RWBW: event_filter remains read-only and counters stay at
  full rate.

[1]: https://github.com/ruanjinjie-eng/qemu/commits/mpam_rwbw/

Any feedback and suggestions are highly welcome. Subsequent testing
will be conducted on real hardware.

Changes in v2
- Require RWBW support on every RIS in a vMSC; bitmap_or() could
  advertise RWBW when a RIS lacks it, mixing filtered and unfiltered
  counts (sashiko)
- Keep resctrl_arch_is_evt_configurable() false; mbm_cntr_configurable
  already controls event_filter writability (sashiko)
- Add a configuration-only monitor path and program the selected filter
  in resctrl_arch_config_cntr() right after reset, so event_filter changes
  apply immediately and PM state does not save the old filter (sashiko)
- v1: https://lore.kernel.org/all/20261224124202.2712922-1-ruanjinjie@huawei.com/

Link: https://sashiko.dev/#/patchset/20261224124202.2712922-1-ruanjinjie%40huawei.com

Jinjie Ruan (6):
  fs/resctrl: Reject an empty event_filter configuration
  arm_mpam: Save and restore the MBWU read/write filter
  arm_mpam: Allow configuring monitors without reading the counter
  arm,x86,fs/resctrl: Make MBM event transactions architecture specific
  arm_mpam: Require RWBW support on every RIS in a vMSC
  arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter

 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 ++++-
 arch/x86/kernel/cpu/resctrl/monitor.c | 18 ++++++
 drivers/resctrl/mpam_devices.c        | 25 +++++++-
 drivers/resctrl/mpam_resctrl.c        | 87 +++++++++++++++++++++++----
 fs/resctrl/monitor.c                  | 37 ++++--------
 include/linux/resctrl.h               | 21 +++++++
 include/linux/resctrl_types.h         |  3 -
 8 files changed, 169 insertions(+), 42 deletions(-)

-- 
2.34.1


