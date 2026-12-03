Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001EB606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sd7RnUOb;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YA/DIZ0i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XPIbIFPyUimExsTVlChQi0PFyV6e3M1wekwVRM5ngYo=; b=sd7RnUObuwVBJ/Sfx3Ybd9G1G0
	36ZgLd/dPIgnKVzBQlWPCA8Azk3bQwHIPDtxHFCkg3Yh3RTeul2uCglwL1TH6hXR9Muq7zuVOHMra
	/qNTNt5/WNtK6CDTll2FdMihLmcnvW3L0NP0D2j0VrKpCFRddlcNOdzF4Weg931KESAJ3HFzCTwGg
	x6YInx/QMsSF474vbiy/vhTeTUo2Vef1euX9tmMnSkZgdfKYg71b5ESFzSYmGSR6szHN6BlXXEwDv
	mkAMIMp542NE+cxj3O15MDZ6H5/YV2+AvUhwXVGyQZIfMlyo57yXKj+3F1YUrf7xX135Q/zR/MaWB
	YpZ352uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC7Y-0000000Fh39-0QvS;
	Thu, 03 Dec 2026 19:05:32 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC7R-0000000Fh0j-0ASe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:05:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EC5991477;
	Thu,  3 Dec 2026 11:05:20 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D18F33F632;
	Thu,  3 Dec 2026 11:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796324723; bh=8sTTV+sY4idcEJXIHovMSiEYqJNZjdxrgOm918pRgHM=;
	h=From:To:Cc:Subject:Date:From;
	b=YA/DIZ0i5vq4ESzOEHhCDlCnsUlI3fUoGVZurplkuEcqzq+43pJ2QgS0XWGZt7jrF
	 lcIMS3HhpBnVm5C9205cZP5KKnmRfPbz8ZuU6Mg/HZWag+gIldNIqJcYYfOBZnMnBQ
	 GOKGfgh3E1gLFo5HRWfhtb+DC/k7AIQJ7V/3PGjU=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	sudeep.holla@arm.com,
	maz@kernel.org,
	steven.price@arm.com,
	aneesh.kumar@kernel.org,
	gshan@redhat.com,
	jonathan.cameron@oss.qualcomm.com,
	kvmarm@lists.linux.dev,
	oupton@kernel.org,
	linux-coco@lists.linux.dev,
	alpergun@google.com,
	sdonthineni@nvidia.com,
	lpieralisi@kernel.org,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [PATCH 0/1] firmware: arm_rmm: Delay RMM activation
Date: Thu,  3 Dec 2026 19:04:59 +0000
Message-ID: <20261203190500.429721-1-suzuki.poulose@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_110525_442406_F7BA5A59 
X-CRM114-Status: UNSURE (   6.75  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Right now, we configure and activate the RMM at boot. This is not ideal
if there are no users for it (e.g, KVM is not enabled in CCA mode with
kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
hibernation. Delay the RMM activation and leave it to a user (KVM or
PCI TSM which may use RMM as the TSM for IDE setup) as discussed in
[0]

A branch is made available at [0] which show cases how this will be
consumed by the KVM CCA driver support, based on cca-host-mm/v5 [1]

[0] https://lore.kernel.org/all/atj7A1CV4paW3htS@arm.com
[1] git@git.gitlab.arm.com:linux-arm/linux-cca.git cca/cca-host/fw_rmm/delayed-activation/integration
[2] https://lore.kernel.org/all/20261130142534.219108-1-steven.price@arm.com

Suzuki K Poulose (1):
  firmware: arm_rmm: Delay RMM activation

 drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
 include/linux/arm-rmi-cmds.h   |  1 +
 2 files changed, 54 insertions(+), 15 deletions(-)

-- 
2.43.0


