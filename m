Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5FF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RN3uBEGl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nv7pcdpZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uA9Ih+m2Nh8IZogjCvwEa3T5Uw7/63l5KLhInF8TS/8=; b=RN3uBEGltAN3WTXpvrcmbuCczk
	2UpWXm3Rth69ht3dFlE2IMPhh4pynkBiMkdP0CtPSUpDq32jCMMrISK4+JxzGZ+6ew3JGaTmtJ3N9
	eiEv1Tms/GPkT8l0i1JtSY02L+szEMIqW9O9uE8ITACVA+fQDh8E13lQbTRGziI1pbEIJBKAbZTZ7
	7TadSrVVPPNH3jVpqUAEeSFuQFr8hCLDeANhxZbR4JORK44wieqpGGdM0iaTF5cIMkvPxMX9ocVQe
	3eGPUxZt2XtQodQeW+tTbJo0ejNgCJ5A+j6NlVofS6ZnA2wR4210TmBPG7mOxLTIOjixavDITUlNF
	Ho+Fgc2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6U-00000009cMb-3sDA;
	Tue, 08 Dec 2026 16:31:46 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay6R-00000009cK5-0ftb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:31:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1C1D61477;
	Tue,  8 Dec 2026 08:31:38 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 423193F86F;
	Tue,  8 Dec 2026 08:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747500; bh=vn3p0CameYkLwjGXlekl+smMgDWFOXFNKpf8513K2SM=;
	h=From:To:Cc:Subject:Date:From;
	b=nv7pcdpZHX1JPRwmRiJQ7ydcoMaL/FOwzrOTo0cjL1YsXE4wOjYxXQofWlO5rprHf
	 AvED3GaNqYkluoj0K00ne3hGDuOa6ZL5CT/H9vfGoSbb5f8NlTaz5oytK2yA1QsjdF
	 Vki4nFbbdZVogfBbnFDYB4j67ktiG61PpEbJSjWQ=
From: Ben Horgan <ben.horgan@arm.com>
To: will@kernel.org
Cc: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	tan.shaopeng@jp.fujitsu.com,
	jic23@kernel.org,
	gshan@redhat.com,
	andre.przywara@arm.com,
	srivathsa.rao@oss.qualcomm.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 00/10] MPAM changes for v7.5
Date: Tue,  8 Dec 2026 16:31:20 +0000
Message-ID: <20261208163130.1840164-1-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083143_478471_9856DA78 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apart from the final patch this is a collection of non-urgent fixes.

Simplify the enabling of MPAM by keeping an atomic count of the
number of MSC probed rather than repeatedly iterating through all the
MSCs.

Fix a couple of off-by-one errors in range checking and some CDP
errors but keep CDP behind CONFIG_EXPERT. Additionally, fix the error
handling for CSU monitor allocation and the mon_sel_lock.

Most seriously, trust resctrl to provide the correct mbm counter
indexes rather than using the wrong scope in the driver. On Grace this
leads to unexpectedly 'Unassigned' counters and on a platform with
multiple domains and multiple counters could lead to incorrect counts.

Please pick these up. Apologies for the tardiness.

Andre Przywara (1):
  arm_mpam: avoid hour-long timeout on invalid ACPI table entry

Jinjie Ruan (4):
  arm_mpam: resctrl: Leave CDP off when there are too few PARTIDs
  arm_mpam: resctrl: Only enable CDP on a resource that supports it
  arm_mpam: resctrl: Limit num_rmids to the CLOSIDs in use
  arm_mpam: resctrl: Choose the mbm monitor index using the cntr_id from
    resctrl

Ping Li (2):
  arm_mpam: make the mon_sel_lock guard return -EIO
  arm_mpam: Use an atomic counter to schedule mpam_enable_once()

Sang-Hoon Choi (1):
  arm_mpam: resctrl: return monitor allocation errors as error pointers

Yin Li (2):
  arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
  arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()

 drivers/resctrl/mpam_devices.c  | 79 ++++++++++-----------------
 drivers/resctrl/mpam_internal.h |  6 +--
 drivers/resctrl/mpam_resctrl.c  | 96 ++++++++++++++++++++++-----------
 3 files changed, 95 insertions(+), 86 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0


