Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1F4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KATlUWtL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXinZnDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QCpDCl0ddRk/FDtVaGrh8BaGUYEBm45ddkYddd9kmhM=; b=KATlUWtLWqDGDYHVsHsG6watHH
	2/GmSiNxZcjK5E8k5eM7xny/H7FYLRxbg8h/ecJSmyPPa12TYWadNacyoJ8cgvLPHA8IMrBYMdL89
	2+0VO/trLeUpnmKEbdtMwj892bs+ouh+SIr9mLd7yAoIAwR4ArsnOauRQS3GbVNRPoxq0nC2vO+h3
	/a2kh5KTIqzytk1mXpl88GuZDIYQXK/4ckSKpk8hSj5iQTO7nNr0Hr5XJygkzIaByfax2TjpjHI7M
	4Xpq0xxTh/hZmzaR2xVuofQMmOzi3336hZWVIxRN7gL/gV3L0SdeWSO/QfF5qPA73SjicDNKp+tg4
	lJJ7xO4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJTM-00000009Ya3-3N8u;
	Tue, 15 Dec 2026 03:45:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJTL-00000009YZs-2i4l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:45:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF9DD41254;
	Tue, 15 Dec 2026 03:45:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797306302;
	b=1cUgzLjneh30mco8GyGRB6mUgJXItIaxsKW+24GHP9/Vo/6oHnp/jhQ9iS/WwSEE+cmq
	 0vGkXy5Sx6MNaBoSRJ8bVAbKAmRT5hSPPKlnKHB8TIOR/6C+4sWzqeUIZvBKcEsBKclcA
	 bk6ysnd0OPc5hl8ubYYcASCkEIsCAZ1t+uhdO4yeTDlg0iKM4MfjJAK91UYnA7hCD1Bnp
	 eY5DB81D8a9gMnptsn+N0YEgZ+H0TCE1049SBpYa39HAiRlGM39gVZloP5ynVXPNYlxg3
	 d01GOEtIjp4t0OLLE4FgeYD93u6OXxyosUl+Ew4iTJBi1gxKQ7c7v6bUQxyMhuXRkgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797306302;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=QCpDCl0ddRk/FDtVaGrh8BaGUYEBm45ddkYddd9kmhM=;
	b=ChkqPqqG1NtcXHC2b9WNXtylSirYwlxm0+UTeaYcdmxZiFwCfbkZy5hAOcazXtGNS5sa
	 +1aHqi9/Ph4FEFgGlQIO9W4cHG84uH4ghVvZ+PSfuhW6hMtvqN4oxSpqvQQMl0t2MHPju
	 /AQqtWchxvM+SlJsJY82hWaAB4xJZLNqLRTTwcLEBI38DBUwa0n0gEvsM490Q9sk+3tNN
	 GKJwisJgauGE/ZPOfxapvgzwXSHMvplsVx0uUGZQY5FtxgZjoLMIe2lTNWqfO9GCdIyxv
	 OwRNKvbCLbctxP0A7ChGR2pu8mpfPmwSlMrrWcjR3i2j9OFrLI5VlWyidzD82rZXmjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F2F81F00936;
	Tue, 15 Dec 2026 03:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306302;
	bh=QCpDCl0ddRk/FDtVaGrh8BaGUYEBm45ddkYddd9kmhM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YXinZnDvxNQvjcpO8qqg/x5bmTS77l/SbqHbCLAxDU6RAOJckpyUluy/9bs/EoG3n
	 NHr3HXjYVMWCgJ9ZIxvEfZa8e5Vlud1K88jI47/uyq4ZpvDKK3PLxNVhw2WiwJNGGv
	 Z32XQzjDKL3D26UVcqUhaGDYgi2lajUppIWDO7Y9IWOrecfjoV5BVXykztNY5BEwAt
	 trLCSd4COLtuDJhux18jFiulTcXf6yAjjgijlQeq3cLAgfoJNhKQGXi1MmOFk027aa
	 BkWpE3qc2jOeDDUR8rAfQjfDq3WEsJQOu9U94fB469T9NxGIm+cHmI2H4b5zLGSIEM
	 lYe4MxAfsbxPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E046453F51;
	Tue, 15 Dec 2026 03:45:01 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 14 Dec 2026 19:44:56 -0800
Subject: [PATCH RESEND] scsi: ufs: exynos: Access HCI regs only while
 core_clk is enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-ufs_exynos_hci_order-v1-1-d9459b524f5b@tesla.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Chanho Park <chanho61.park@samsung.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-scsi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797306301; l=2685;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=QvmwO43ndmC0c1TPuln6iY123lLWMUlLyrirV9hb/mY=;
 b=qlDg5z+qFm5RdLp/uOM1wIdh7AecNwzamkY5T7z8teMfF07bjWbU/+/nRjDguNiR49qhKvA07
 +Rb2292xzSnBwvduX0G8dwIj/5N+f1KDWlZNpMJASvn69WTSUOsDCrk
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: charjenkins@tesla.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charlie Jenkins <charjenkins@tesla.com>

The current clock setup attempts to program the HCI clock-stop registers
after the core clock has already been brought down. With this ordering
on a reboot, the HCI bus clock is stopped before the clock-stop
accesses, triggering an SError on the power-down path.

SError Interrupt on CPU5, code 0x00000000bf000002 -- SError
pc : readl+0x4/0x18
lr : hci_readl.isra.0+0x14/0x20
Kernel panic - not syncing: Asynchronous SError Interrupt
Call trace:
 readl+0x4/0x18
 exynos_ufs_ctrl_clkstop+0x30/0xac
 exynos_ufs_setup_clocks+0x8c/0xa4
 ufshcd_setup_clocks+0x1c8/0x2a0
 ufshcd_suspend+0x4c/0xa8
 ufshcd_wl_shutdown+0x88/0xd4
 device_shutdown+0x158/0x1d8
 kernel_restart_prepare+0x40/0x4c
 kernel_restart+0x20/0x88
 __do_sys_reboot+0x198/0x218

This is visible on FSD, where the CMU gates are in manual mode so
disabling core_clk really stops the clock.

Ungate in POST_CHANGE when turning clocks on and gate in PRE_CHANGE
when turning them off, so the HCI registers are only accessed while
core_clk is running.

Fixes: 91c49e7e82d7 ("scsi: ufs: ufs-exynos: Add setup_clocks callback")
Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
Found on a Tesla FSD board.
---
 drivers/ufs/host/ufs-exynos.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3bcbc9ebbb283..d2a79ebf193e3 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1116,11 +1116,11 @@ static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
 	if (!ufs)
 		return 0;
 
-	if (on && status == PRE_CHANGE) {
+	if (on && status == POST_CHANGE) {
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_disable_auto_ctrl_hcc(ufs);
 		exynos_ufs_ungate_clks(ufs);
-	} else if (!on && status == POST_CHANGE) {
+	} else if (!on && status == PRE_CHANGE) {
 		exynos_ufs_gate_clks(ufs);
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_enable_auto_ctrl_hcc(ufs);
@@ -1139,7 +1139,9 @@ static int exynos_ufs_pre_link(struct ufs_hba *hba)
 	exynos_ufs_config_intr(ufs, DFES_DEF_L4_ERRS, UNIPRO_L4);
 	exynos_ufs_set_unipro_pclk_div(ufs);
 
-	exynos_ufs_setup_clocks(hba, true, PRE_CHANGE);
+	if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
+		exynos_ufs_disable_auto_ctrl_hcc(ufs);
+	exynos_ufs_ungate_clks(ufs);
 
 	/* unipro */
 	exynos_ufs_config_unipro(ufs);

---
base-commit: e550f2b2b4aab4c5f12db89d04d8978ce4ed7b4e
change-id: 20261110-ufs_exynos_hci_order-0ea9b8035f47

Best regards,
--
Charlie Jenkins <charjenkins@tesla.com>
-- 
Charlie Jenkins <charjenkins@tesla.com>



