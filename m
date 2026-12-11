Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2919606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bdWp1lOY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnO/KrXA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zUkvyn3tEAG9Zc7jqZpQ0ZomVtIQuePjMyzQWceVxFo=; b=bdWp1lOYKit3Su
	1++kit29Puvp1upSzJtoa3iU5gOEty1P1Ezq4SEEp1nz8bWevSlDpdifTRxHo28GzFEDMrGUzxeJI
	A2zYdGuuuYpYYgFk5hcrDx6h4hp8dtqLnLo62PLNq6m63VZTzjBnvMRv6DGfS1APDqnDoCYKOXAZe
	emSNofHeGg1yvV+g7bx8PGQs/BW7VMBzS3eoyib/OvaCqplmiLt1PEjZF98qNpG5ey1w6mrEXg9z/
	lNQ4J70XgaNriaKValgxFW4XEdfdnBe1DJHwDY07TboqWBg366ZuAd5zjnXM4OxD/ji9TRY0TAwoE
	cGpE3pckreBSENEmQKcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzT-00000000afo-3jWj;
	Fri, 11 Dec 2026 11:40:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzS-00000000aeV-1R4g
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C0DE41249;
	Fri, 11 Dec 2026 11:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0651F00A04;
	Fri, 11 Dec 2026 11:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989242;
	bh=zUkvyn3tEAG9Zc7jqZpQ0ZomVtIQuePjMyzQWceVxFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnO/KrXAawBcbFRb/MOmgR1oF2llsFLeZum50mkBp/qnQCdZZrQgAXY/sTVZe7is1
	 wd+eGEILdcMFF5aTkoHas+cqc6J2FHiitPFlpqKiAkZ5sOVe+VnSRWFMUYOVThHOvV
	 WPIbsBD6MpJVGPg3EjSmI3m/zdYmelxtiimk1Xb1hgyoMMn08cA2G+ktBXc+yKLA7I
	 hg50RYEeqvskx6u8EzwUePGKda72RAP2wpWoG2mHlMyj/crJsP+Wz0zSLPQo9tgS5k
	 ATWuamhBO5RNBkLD9IOeRhBDKc+ju6QaOs4tPQoO22I+CaO2X4qGWnVWRBc7OvliHZ
	 IVw8ggZ6ZQBhA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org
Subject: [PATCH 8/9] ata: ahci_st: Resume host if asserting power-down fails during suspend
Date: Fri, 11 Dec 2026 11:40:19 +0000
Message-ID: <20261211114020.3542807-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
ahci_platform_suspend_host() has succeeded, the error is returned
without resuming the host.  The PM core then aborts suspend without
calling st_ahci_resume(), leaving the AHCI host stranded in a suspended
state.

Call ahci_platform_resume_host() before returning the error.

Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
Closes: https://sashiko.dev/#/bug/linux-15a09df7-d72d-4398-bee6-995947513768
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Francesco Virlinzi <francesco.virlinzi@st.com>
Cc: Alexandre Torgue <alexandre.torgue@st.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-ide@vger.kernel.org

 drivers/ata/ahci_st.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
index 7192769311f4..2b585f81c4d7 100644
--- a/drivers/ata/ahci_st.c
+++ b/drivers/ata/ahci_st.c
@@ -198,8 +198,10 @@ static int st_ahci_suspend(struct device *dev)
 		return err;
 
 	err = st_ahci_assert_pwrdwn(hpriv, dev);
-	if (err)
+	if (err) {
+		ahci_platform_resume_host(dev);
 		return err;
+	}
 
 	ahci_platform_disable_resources(hpriv);
 
-- 
2.56.1.987.g2ec0ab4260-goog


