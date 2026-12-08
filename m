Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A397606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJyMDzyv;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=cZnWngzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PsiaDSowPvQhKLByqi38ueLBcNUVqxuhqQXOOWmUV7g=; b=RJyMDzyvGiYJWWoh943PZSGB0d
	fOulrA6k+EbI3tGhJIsWZxKeStkPwj21fKlN4yH0YHhjMB0vcHEBm0SgqrMqlspsA4al4l9bldPOI
	SBo7wPIoDU85o5Kb3CLpg4NXKqyGQgCaZO/y/2LfEyTkuoqYrLkBCCq2Bo1t6bxXYYsZNDr14sJPf
	uli3OwssmHYJQpdDFFV6V2QewZJTASm6qwYk3dW/GugyIBeEKHs/o2YqtOUJ9/uZMBQzmdXDeYhIs
	YM1c/gMAg5Q16ZuiiUuPHuyt4orSkK7einIU3KGTdk/nipST8bBL8ROVZQEre5lvsyYlAZg94SLAT
	/0chGl7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatdh-00000008sd7-0YW6;
	Tue, 08 Dec 2026 11:45:45 +0000
Received: from mx5.mail-out.lima-city.de ([91.216.248.207])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatde-00000008scP-2T7C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:45:44 +0000
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: 06b20ad6-8070-4a19-a5db-9c80fa0e9bd5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796730339;
	bh=TjOCzUksY529pWthJgTSrvmXH9wojIqskS1M3hdGpQM=;
	h=From:To:Cc:Subject:Date:From;
	b=cZnWngzGsLrsvWidFa/wMCtf+uf+VecBdkuJ4888N+Xag806KKxIlx1sCgccTa6g5
	 OcRzMd7ySlaN2qDEqDI/9x+XZVUfZWi0wCdZ/2Bh1lXxmzgdermALluQtIH+zNpLjm
	 jUjDqO/XQfwZj+OIGTsCzjxHOJ+9Y70MUXSpGRGA5otKCzBCGCFTX1g/+b/LdKnOSA
	 pdTDjTwdxjILMgDGs2Z2Za525GfFLWjS3xQ7uKTgT7pQ8gE1Afk1LyuXes28pUhPaj
	 C3SE2XtMYcaCjmObUutWx0C8+AGMSxNOpq0JFdYj0ZYqTucvm4yidmsuxZDcK1SPAG
	 EJbCycVuJBOBQ==
To: sven@kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: j@jannau.net,
	neal@gompa.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Raymond Berger <ray.berger@archive.org>
Subject: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
Date: Tue,  8 Dec 2026 12:45:34 +0100
Message-ID: <20261208114537.148960-1-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_034543_073652_7D46A659 
X-CRM114-Status: GOOD (  13.07  )
X-Spam-Score: -2.8 (--)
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

After ACPI S3 the Bluetooth function of the BCM4377 comes back without
its firmware. Patch 2 probes it again after such a resume.

When the previous controller is still being released, the re-probe
registers the new one under another index, which runs into the probe
return check fixed in patch 1. Patch 1 is a fix on its own and goes
first.

Because of a hardware erratum the driver keeps ASPM disabled on the
whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
which holds the CPU package at PC3. Patch 3 disables ASPM only while
the firmware boots and restores it once the firmware runs, also after
the re-probe from patch 2.

The Wi-Fi function of the same chip needs the same after S3 and goes to
linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
T2 Mac chips".

Tested on MacBookAir9,1 and MacBookPro15,4.

Changes in v4:
- Rebase on bluetooth-next
- Patch 3: restore ASPM when the probe fails before the firmware runs,
  keep Sven's Acked-by, the change only touches the error path
- Patch 3: the commit message says only that the package no longer
  stops at PC3
- Add Raymond's Tested-by

Changes in v3:
- Rebase on bluetooth-next
- Patch 1: shorter subject, add Sven's Reviewed-by from v1
- Patch 3: add Sven's Acked-by

Changes in v2:
- Add patch 3, keep ASPM off only while the firmware boots
- Patches 1 and 2 are unchanged

v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/

Andre Eikmeyer (3):
  Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
  Bluetooth: hci_bcm4377: probe again after a resume through firmware
  Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots

 drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
 1 file changed, 92 insertions(+), 11 deletions(-)


base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1


