Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CAA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxZXsy9m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAyBhvKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=; b=oxZXsy9mx3eAaZ
	2aBXJhZGbatQSpC8nLhUHFzdNYUx8z+qV/8MBIjKjVv9+QBvFvCE4LfOIDuDSP41ITAJBbk5nHjfS
	Z/DRl4eRu7jkGme4WyD1xS5TsHnWYB9qd6M0lkSUKNixlTodNXtemexHQ1JYVlA1m2L9hIUUY1FHX
	wN9KoOnIzc579RZeY4YlFW/rA1NbyBEpewlzxXCCSA8CvThAWUdykJZoRg5uIdUP8zeVDJy67/fDg
	UEquDPwZluVZBSYg5NVhIbQ2e47isLWJniJCZMgRz33CDqa8hITnhyxvjyfUnQCKbI7hXCGquQCo5
	3zXfhCKj1XqKeZURem5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5i9-00000007aF3-3CVb;
	Mon, 14 Dec 2026 13:03:25 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hv-00000007a5U-2kja
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:12 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f3f8e00920so13130205ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253391; x=1797858191; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=;
        b=KAyBhvKUPPylE6G6kB/71/ItVB7uY8H1TAgJgyVmJM+OCfcBoIEWn9836L0dV4K52n
         OAE3gh7U2cAlPp+twhZVHSMwx/xQ3FpCjRMkaFrgm3/etO/sg8aNexFWMjU804QBR3D8
         BumMamzhv4MZTktN+C54Ljwum15g2EYk8PRTYv+D85RLYlykB8YPb7mwKBbhu8HeUNy5
         9cQ4nSdW6LZvbFVfOovKxPayAhRQ7xTGRDTaS9wwXaiTVu0nFsNUgoGxlMPBofXo6qUo
         ydJQcECCCeyJTkjsPMknTn10bAzvnru4u0xt+lRyBd/eUVcAskHboTPgfPUfldweWd8S
         xtHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253391; x=1797858191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=;
        b=SFW2k279ImZD7Ma3nkhJRYWeA1wM3Uv3pLE/oMkFWFVCt8UCQgocfXHcLC6b8J6443
         m+RGuC1UN5/d9aFbsCmllUKz/2x3Nax4zzp2R8AUwlgeBiIzA/Rw94ecGOIP7UyLY75J
         +TYHnSNhSdGpwae9DtD9ed1Radn/e4m4gUEgTX1rVaozPPAyxwL7QNwdvAXgYFEbaPEc
         fyF5G+eTegB69faMi7+cY/FI+DS/mNIb2byzf2wBDxGU/JXua6q2ct116PoBMT1rak+C
         dJ2mZOVIk3R3AmZ4FNmMSytkZ5vrvY5vHN/wYEs7Yu3Fp0U46qHNZSNSgjsxuxnyDkDR
         uJuA==
X-Forwarded-Encrypted: i=1; AL+hErGSbVxvpR36iTE3gpsuezLet4wysAz41JVAFN0LpfNw5l648EH88mQmVaMNe74X1Fi1Tz4hSAScQzm5GRE1uAKN@lists.infradead.org
X-Gm-Message-State: AB4q+uFGb5AoacVVCh6cvjHiPneDqNHemykfM0ld9BaZax/Vz+lztu4P
	TT/3UQRmAh9FzvCi50DUQsv2ePcAV8E26KA7jNBDDMpUT4nKtP4MyxMT
X-Gm-Gg: AZFdTZedGOIuB6/5lpYq//U/giHh+hreOov++uO0x31hmIMyoPM30xiqBjgWZIwWySY
	DXx9ZF/wsH80+WnSMySude/cJZYh4JoZ66K7QmNAj+tQQ1bFmW9dBe8PVLQcr/iHvpi5lyQyTU1
	DMrb/x1W4UdaSJWUPHU0Wm2Bd2e3AO6lBrmb2ggK4VDNAYc04q7uOTmC9DYjkcSP9AKoeKDGiV2
	uVr5e/RmiSKBn71LQHJk0OEtPWCgKgPDWDy0RuxhC5JkDRI48ftYjqngiUZxbuv6h0NP8XsQbj5
	I2CjHDOu31aPxVXOY2Bgl8UptKpQM4VfGh6m47CK/RYKieL71DWVoITlsO3q5R5W6RR2XGVb45M
	B4ROpy1Bzw+HxZCzJ+vqi9GL6kroSTODouEszW/tdQ5S79WQXXWgLN+Zv3QRlU4JMch5DU93a4U
	1Zf6z5dYZ6drPWTX4fF3/J9gKjbxuRTqRE+AaOLt9U3JXO2iEKa4ZnfCWxvJzbG2OnXFvvDiE5p
	U09OaYV94OKeGWYwkZ7yks3PcVieCZZIFotTEbgnXv4Ua+8C6Gib4W7/u3yQ0AYu0N9Hj6W68NR
	CxGu3HprGZcANjR1/eDhWGUrK/c=
X-Received: by 2002:a17:902:db04:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f49a802b2dmr49189515ad.2.1797253390433;
        Mon, 14 Dec 2026 05:03:10 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:09 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:49 +0900
Subject: [PATCH 4/6] scsi: ufs: exynos: Gate Auto v9 HCI clocks while the
 core clock runs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050311_724129_C4E3487F 
X-CRM114-Status: GOOD (  16.98  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On ExynosAuto v9, shutdown stalls when the clock-off callback
accesses HCI_CLKSTOP_CTRL after the common clock framework has
disabled the host clocks.

Gate the internal clocks before disabling the core clock and ungate
them after enabling it. Call the internal clock helper directly
during pre-link setup, where the core clock is already running.
Select the new callback phases only for the physical v9 host.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 36 +++++++++++++++++++++++++-----------
 drivers/ufs/host/ufs-exynos.h |  1 +
 2 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 7aaabc5183c0..9467077aa631 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1142,23 +1142,36 @@ static void exynos_ufs_config_intr(struct exynos_ufs *ufs, u32 errs, u8 index)
 	}
 }
 
-static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
-				   enum ufs_notify_change_status status)
+static void exynos_ufs_control_clocks(struct exynos_ufs *ufs, bool on)
 {
-	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
-
-	if (!ufs)
-		return 0;
-
-	if (on && status == PRE_CHANGE) {
+	if (on) {
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_disable_auto_ctrl_hcc(ufs);
 		exynos_ufs_ungate_clks(ufs);
-	} else if (!on && status == POST_CHANGE) {
+	} else {
 		exynos_ufs_gate_clks(ufs);
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_enable_auto_ctrl_hcc(ufs);
 	}
+}
+
+static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
+				   enum ufs_notify_change_status status)
+{
+	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
+	enum ufs_notify_change_status phase;
+
+	if (!ufs)
+		return 0;
+
+	/* On Auto v9, the vendor HCI registers require a running core clock. */
+	if (ufs->opts & EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK)
+		phase = on ? POST_CHANGE : PRE_CHANGE;
+	else
+		phase = on ? PRE_CHANGE : POST_CHANGE;
+
+	if (status == phase)
+		exynos_ufs_control_clocks(ufs, on);
 
 	return 0;
 }
@@ -1173,7 +1186,7 @@ static int exynos_ufs_pre_link(struct ufs_hba *hba)
 	exynos_ufs_config_intr(ufs, DFES_DEF_L4_ERRS, UNIPRO_L4);
 	exynos_ufs_set_unipro_pclk_div(ufs);
 
-	exynos_ufs_setup_clocks(hba, true, PRE_CHANGE);
+	exynos_ufs_control_clocks(ufs, true);
 
 	/* unipro */
 	exynos_ufs_config_unipro(ufs);
@@ -2220,7 +2233,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
 				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
-				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
+				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index 1c64d702f992..93d794272e29 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -246,6 +246,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
 #define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
+#define EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK	BIT(9)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0


