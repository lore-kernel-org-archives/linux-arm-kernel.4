Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812C7606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUoahJPu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpylYGk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ddt0F2JUqFSjyNsWlcfV4z1ThNuXjUGUh5F9UXqmduA=; b=SUoahJPuKhQJbKI7NQv5dNX/iH
	0zmCHSQmL9uHdzSeaz9gEJrJ8gyO2aNNErzbJpOhhGcD84GXnJDoFeeX2898kI75nda1Re1VZZ3p0
	1lFrXxLwljt/016F7th0S1fig1CmNY4b/QVQ+FZAZCpsNLIoa3j7yAwUCi7ImpwRF4hZOLUpyNIOV
	6/pmLEHdX8FyAjHw31hLxZ6GJ9lNjNdi+GvGVouwgs5IfcjwZdyOGio73XU/eE237elKJx96JMm12
	QLy5QDG/k/8LVveOqjgVh8gHderNKN+M8eLXUDu6qBu0YLODMcGOxmcEALYKUE2yVFkn7bckN8nzN
	HygrTv3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFvH-00000002kOr-1tYg;
	Mon, 28 Dec 2026 18:58:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFvG-00000002kOj-0zxd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:58:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD54F41789;
	Mon, 28 Dec 2026 18:58:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798484297;
	b=wExb+swnkdZDWYzsQGZeGhSX9C0GR6ruFfkOd59l19kh/A3GbPC0mRmQSkrohL80P6S3
	 PC0WOA1B94yqcp1rVdQjO70tOLccsq05v2EOAjxFiemPrdt33gLhn/ZrSVkCNngRgLCGk
	 rk/IP5y9HyYz7rZ1fl70OAzO5Js1GkJyGDAGp6euzISSrQkW391ttlhqaEJ56SpH5wwif
	 9TvI/VVMcriKl/nlT+PL6U7Y5D4hPuLnUhw0TJWcjsiez/pWbq8lYGlGLaptwtlt3X4jy
	 IBQTJFIwNAVULwOED+CpOP3Av/Uz2eAPukMjlIiM195bGNJeWXJmVUGhdrq6+NGJekA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484297;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ddt0F2JUqFSjyNsWlcfV4z1ThNuXjUGUh5F9UXqmduA=;
	b=np49FsIstHNBzZWcXaJKxjNXds0HeGlrDkbk7kuq3CI+aT+AgZ4rPT0lKa/ahHy0dByf
	 bmEWG/4+p24penCv3Zjm7twzl98G4xHGqMaMlJqXmKCyhzzg+ibNLsFibNn6ZjkTZBznA
	 ymjC6mzeMUocWBlyYeFyOJiqAOMw0kPa0J9qA7171JO5s28FtCI+AcTeUjMlKIJKRAk7d
	 omPB/lsMDeXzvUxA32GMdMEhnZhUTsRTbmoy1ZGkR9jNs147MyMnIOzn6fUkCk01CV3L5
	 +iX8xHU9YHRwn0W/GkE80oLhYC6wbyEDHoEOrfTTXNSePnd4LsJ3F2hnmn4DLlGhbuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 177BF1F000DA;
	Mon, 28 Dec 2026 18:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484297;
	bh=ddt0F2JUqFSjyNsWlcfV4z1ThNuXjUGUh5F9UXqmduA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RpylYGk+wRvaHOS35PCTSPR5oJ7Ws2qV/r+UlZ5gnp355qa1qjISqsTPzcYabGki1
	 /3L+tDh9nY6VQJfqU1sKhD2q/mbK4FloP5RHwOt2wlBHZuQFt1fm3VseIrbs2CtlFl
	 ZRKBTRO41yGU48CMbB4MEwTNUCDf2KJOyHJ+TRgtNoDrRoF2S0F9XNVQsdR5TdRxhY
	 GG/4+DOAXp77SfH9Hi4kF71pMpo2uD+JYCJadTkGnJcUvWm1mGXO5TZfLBtB3b95aD
	 9whgvaDoC6aFLG53tmIe11ctuYjFH04Hv5LUZWcBFaY1Ubi1jLHwSifuS0tl75OlLc
	 z1gdoBz51xe5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 678EE58456;
	Mon, 28 Dec 2026 18:58:16 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 28 Dec 2026 10:58:10 -0800
Subject: [PATCH v2] scsi: ufs: exynos: Access HCI regs only while core_clk
 is enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-ufs_exynos_hci_order-v2-1-74ff7dc024d4@tesla.com>
X-B4-Tracking: v=1; b=H4sIAEGxMmsC/4WNWw6CMBBFt0Lm25qWt365D0NIKVMZo63pAIEQ9
 i7gAvw8ybnnLsAYCBmu0QIBR2LyboP4FIHptHugoHZjiGWcK6WkGCzXOM3Oc90Zqn1oMQiJ+tK
 UMslsWsA2/QS0NB3Ze/VjHponmn5v7UZH3PswH7+j2r0/F6MSShhMjM1LXaRtduuRX/ps/Buqd
 V2/DfWxocoAAAA=
X-Change-ID: 20261110-ufs_exynos_hci_order-0ea9b8035f47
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798484296; l=2768;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=aZDJAKb3nkDttU5LxxT0e/PnfkdfG3wz3erACL8eWI0=;
 b=qNa4tE52M6/h6A9vSwATsqPniIOf3r7wP+I2pVwKjRdHNVxEUiHx15L4z5SU9PFVmXGxZJCrP
 3kXm8NGKaeqCPA9HOYOaiJYc14zTF4FGJ1CR9nB6b+7waNo3bpDMr2E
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v2:
- Use exynos_ufs_setup_clocks() instead of recreating the POST_CHANGE
  branch inline.
- Link to v1: https://patch.msgid.link/20261110-ufs_exynos_hci_order-v1-1-ce3cf68a74d5@tesla.com
---
 drivers/ufs/host/ufs-exynos.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3bcbc9ebbb283..6e50805b256b1 100644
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
@@ -1139,7 +1139,7 @@ static int exynos_ufs_pre_link(struct ufs_hba *hba)
 	exynos_ufs_config_intr(ufs, DFES_DEF_L4_ERRS, UNIPRO_L4);
 	exynos_ufs_set_unipro_pclk_div(ufs);
 
-	exynos_ufs_setup_clocks(hba, true, PRE_CHANGE);
+	exynos_ufs_setup_clocks(hba, true, POST_CHANGE);
 
 	/* unipro */
 	exynos_ufs_config_unipro(ufs);

---
base-commit: e550f2b2b4aab4c5f12db89d04d8978ce4ed7b4e
change-id: 20261110-ufs_exynos_hci_order-0ea9b8035f47

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>



