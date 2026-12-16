Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61C0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZYCDcuFy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2lxWzex
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+3awnHVgDQJdbK/aKmOGJ9gf6UbnMewgoA8V6g5F2jM=; b=ZYCDcuFybMfKEpZXTOc3f58Pa8
	FC/9icyRnQbFN1y3hbU2OVF5LcQVOxpH23D7Xdys2gXafuiY36xIuZky3+jnekOH1YoqDASNRwga5
	3xq9DEABxg15n8giUJELGmXrFEG16PQ+dvj5uMD6InauBJj8uaGbTkLyTerUh0ms+K6wUMait45hG
	eWOCE//J6Ag5XsaPHNrgSJHn1Dkob6PmVyZGDqEialMv+02RYNWLa17Yl7C+MTHPZbFXl3TEZEMPc
	g3YfRHThFHO/MEQK8BG+xXZjak+bPvPguXaqSQDg5ZnN+yShCuDZEIIHpD51UHKigabyyF13I6NAo
	CDIJRS/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrPA-0000000EFmO-3cx6;
	Wed, 16 Dec 2026 15:59:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrP0-0000000EFjT-3Sy5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:58:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3800344291;
	Wed, 16 Dec 2026 15:58:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DFB1F00936;
	Wed, 16 Dec 2026 15:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436730;
	bh=+3awnHVgDQJdbK/aKmOGJ9gf6UbnMewgoA8V6g5F2jM=;
	h=From:To:Cc:Subject:Date;
	b=M2lxWzexCd6R5WV6PVsSmPekYKrIuqgync+qxbIqR9mrmFGB78R41sgNOBRU2TQaO
	 r5KS7T0VXSGOZbItwR7rZ/8u/7pzgHRSLnQHEpj9y6daTlFo2CqrQEElzH1FaMMj9g
	 dkDZwmJSVOvc9JwR5nOgkxjCTrZhflR4GCmJMi40VeS1AJbwIfD1lq1GfRKJv615Wg
	 rm7qpEPG5p1LfH87b9BaDlhl0lNzfMxCdj/yLg9ju6Q7fZlWVOcsXeSjBKNHi8jAur
	 y9b/m6jXvPapixnb9M4OUfLencrB2hQJ0X17XnvzrqTIakGiBCl52TYj5IdHkDfCK3
	 R8Qh5/VhRJFqg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: ahci_st: Resume host if asserting power-down fails during suspend
Date: Wed, 16 Dec 2026 15:58:35 +0000
Message-ID: <20261216155845.2474435-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
ahci_platform_suspend_host() succeeds, the error is returned without
deasserting the power-down reset control or resuming the host.  Because
syscfg_reset_program_hw() writes the power-down bit before polling the
acknowledge bit and does not clear it on timeout, resuming the host
without deasserting drv_data->pwr would leave the controller powered
down and unusable.

Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
fails.  If deassertion succeeds, reconfigure the OOB register (as
st_ahci_resume() does) and call ahci_platform_resume_host(); if
deassertion fails, log the error and return without accessing MMIO on
a powered-down controller.

Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Resent standalone after patches 1-4, 6, 7, and 9 of the original
   nine-patch ATA series were applied to for-7.5 (patch 5 for libata-sff
   dropped as calling flush_dcache_{page,folio}() under ap->lock with
   IRQs disabled is unsafe on ARM VIVT and SMP SH/MIPS)
 - Deassert drv_data->pwr when st_ahci_assert_pwrdwn() fails, check its
   return value before touching MMIO, and call st_ahci_configure_oob()
   prior to ahci_platform_resume_host()
 - Drop Patrice Chotard's v1 Reviewed-by following the code change

 drivers/ata/ahci_st.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
index 7192769311f4..e564c15c1efd 100644
--- a/drivers/ata/ahci_st.c
+++ b/drivers/ata/ahci_st.c
@@ -191,15 +191,25 @@ static int st_ahci_suspend(struct device *dev)
 {
 	struct ata_host *host = dev_get_drvdata(dev);
 	struct ahci_host_priv *hpriv = host->private_data;
-	int err;
+	struct st_ahci_drv_data *drv_data = hpriv->plat_data;
+	int err, ret;
 
 	err = ahci_platform_suspend_host(dev);
 	if (err)
 		return err;
 
 	err = st_ahci_assert_pwrdwn(hpriv, dev);
-	if (err)
+	if (err) {
+		ret = reset_control_deassert(drv_data->pwr);
+		if (ret) {
+			dev_err(dev, "unable to bring out of pwrdwn\n");
+			return err;
+		}
+
+		st_ahci_configure_oob(hpriv->mmio);
+		ahci_platform_resume_host(dev);
 		return err;
+	}
 
 	ahci_platform_disable_resources(hpriv);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


