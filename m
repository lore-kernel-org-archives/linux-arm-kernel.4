Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3C5606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Axn80oEJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lt6CaWys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YxHMUSQXS8fQRBRQmNkWY4pUv2mNcCSdGiJ17gDRmCo=; b=Axn80oEJenZTDBmUqyDmIM+rMM
	5TJUwQfjMn27wGmH+IcEqA469skHf1L83taP/iA2bf+QHNnaxaSQR+ixMFotLnNgFi5qQiKolkdC/
	fWNtHcHFrA62g5WKEFB/f1palzQHW8t4ZbxAg6caWaRRfP0Xm2qOEamF1WAO1yvT+jPiNcdnwR8wm
	AdWJngQ1n5z56SOuXBYnfCkJMA6Uymj+F+Lj47CsQ7ldLBgp2WoeH+FKpkIqgzbR4m+pRsuNvtvIQ
	EempL1WjxBm/b92ddvfcZN43jpFGPopCGli4SnBmpCIJXScvV9Br9wXGjERDJTkFOiO9KcRppunGB
	EvccNw6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pt-00000007bS7-3r99;
	Mon, 14 Dec 2026 13:11:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pj-00000007bJz-2Sb5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:17 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D9574143D;
	Mon, 14 Dec 2026 05:11:08 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E26473F632;
	Mon, 14 Dec 2026 05:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253871; bh=r8u2LUGZMoW5DyfS8KXcKR4a7suYUtwaC/AACghEGFw=;
	h=From:To:Cc:Subject:Date:From;
	b=Lt6CaWysOzwgD0nOZ0leMXJPMxRI5RLATNWAEGK+V3iO/2npUuI/X8LfJGE9rFXYy
	 lAnMR4vmRfGyTV5wwEuHN/7VEDVItzjp0dd/U6pzlZ/u0zaXxehpMkL0bjgxRYCI0c
	 3dpFB5fR0j0RXBdbD06ryt6sJ9Gno7uJLnoa3prU=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: sudeep.holla@arm.com,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	quic_sibis@quicinc.com,
	dan.carpenter@linaro.org,
	d-gole@ti.com,
	souvik.chakravarty@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 00/14] Add support for SCMIv4.0 Powercap Extensions
Date: Mon, 14 Dec 2026 13:10:38 +0000
Message-Id: <20261214131052.272954-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051115_710286_16CA3542 
X-CRM114-Status: GOOD (  20.46  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This is v11 of the SCMIv4.0 Powercap extension series.

I have taken over this series from Cristian and extended it with the
additional powercap driver support needed for control-type enable/disable,
MAI reporting and configuration, multi-instance synthetic roots, and
synthetic root operations. While most of this version's changes are contained
within the existing patches, I have added a new patch to the beginning of
the series to address an issue reported by Sashiko regarding Poewrcap Zone
storage. Although an existing issue, it was identified during testing of the
patch that creates a synthetic parent node for multi-instance [12/14].

The review identified that powercap zones embed struct powercap_zone, and
their release is tied to the powercap class device lifetime. Userspace can
keep sysfs/kobject references open after powercap_unregister_zone() returns,
so devm-managed SCMI root and zone storage can be freed before the final
powercap release callback runs. V11 allocates the SCMI root and zone storage
explicitly and keeps it alive with kref until all registered zones have
actually released.

Besides the inclusion of Cristian's review comment suggesting cleanup.h use
in the control-type callbacks, the rest of the v11 changes are mostly Sashiko
review-driven fixes for v10:
control-type probe/remove race handling, corrected interval validation
semantics, moved CPC validation to the patch that introduces CPC enumeration,
firmware CPL IDs for CAI get/set, version-specific measurement notification
validation, MAI validation fixes, and synthetic-root probe/remove race handling.

SCMIv4.0 introduces support for multiple Concurrent Power Limits (CPLs),
new CAI/MAI handling, extended notification payloads, and additional
FastChannel support in the Powercap protocol. This series adds the protocol
support and joins those capabilities to the ARM SCMI powercap driver.

The original version of the series is explained below:

SCMIv4.0 [1] introduces some new features and commands into the Powercap
protocol. In a nutshell, such protocol changes add support for:

 - setting multiple powercap limit/interval constraints for each SCMI
   powercap domain which supports multiple Concurrent Power Limit
 - enabling more Powercap commands to use Fastchannels mechanism
 - adding multiple constraints support to the existing notifications

After a bit of needed updates in the SCMI core this series adds:

- support for the idea of optional multiple Concurrent Power Limit (CPLs)
- support for the new FCs
- support for extended notifications
- enable usage of such multiple constraint in the ARM SCMI Powercap driver

Based on v7.4-rc6 and tested on single and multi-instance scenarios on an
emulated setup.

Thanks,
Phil

---
V10->V11
- added powercap zone lifetime fix using explicit allocation and kref
- moved SCMI powercap root and zone storage outside devres
- kept registered powercap zone storage alive until release callbacks run
- added cleanup.h use to control-type enable callbacks
- protected control-type operations against probe/remove registration races
- moved CPC descriptor validation into the SCMIv4.0 basic support patch
- updated interval validation to treat missing CAI/PAI bounds as not reported
- kept interval configurability only when both interval bounds are reported
- updated SCMIv4.0 FC patch title/message to mention CAI transfer support
- used firmware CPL identifiers for CAI get/set paths
- removed CPC validation changes from the notifications patch
- kept zero-threshold measurement notification rejection for pre-v3 protocols
- made measurement notification payload size validation protocol-version
  specific
- updated measurements threshold documentation for v3+ MAI notifications
- moved MAI validation after domain name population
- added protocol-version and monitoring checks to MAI get/set
- fixed MAI kernel-doc typo and continuation line
- extended synthetic-root lifetime handling to the kref model
- fixed synthetic-root registered_zones sizing and unregister ordering
- added ready/removing gating for synthetic-root enabled callbacks
- allocated synthetic-root enable state by pr->num_zones
- skipped non-monitoring children in synthetic root power reads
- returned -ENODATA when no synthetic root child can be measured

Cristian Marussi (5):
  firmware: arm_scmi: Add SCMIv4.0 Powercap basic support
  firmware: arm_scmi: Add SCMIv4.0 Powercap CAI and FCs support
  firmware: arm_scmi: Add SCMIV4.0 Powercap notifications support
  include: trace: Add new parameter to trace_scmi_fc_call
  powercap: arm_scmi: Enable multiple constraints support

Philip Radford (9):
  powercap: arm_scmi: Manage zone memory outside devres
  powercap: Add enable disable control-type
  firmware: arm_scmi: Add an optional custom parameter to fastchannel
    helpers
  firmware: arm_scmi: Refactor powercap domain layout
  firmware: arm_scmi: Extend powercap report to include MAI
  firmware: arm_scmi: add Powercap MAI get/set support
  powercap: arm_scmi: Create synthetic parent node for multi-instance
  powercap: arm_scmi: Add get_power_uw to synthetic node
  powercap: arm_scmi: Synthetic zone enable/disable

 drivers/firmware/arm_scmi/driver.c    |   12 +-
 drivers/firmware/arm_scmi/perf.c      |   16 +-
 drivers/firmware/arm_scmi/powercap.c  | 1061 ++++++++++++++++++++-----
 drivers/firmware/arm_scmi/protocols.h |    2 +-
 drivers/powercap/arm_scmi_powercap.c  |  546 +++++++++++--
 include/linux/scmi_protocol.h         |   99 ++-
 include/trace/events/scmi.h           |   12 +-
 7 files changed, 1458 insertions(+), 290 deletions(-)

--
2.34.1


