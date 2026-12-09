Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07898606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=prIZ4sBu;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=aku/egoH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wuJaTZkG2thJOXe+0hLoxjPzO4tJAM37L9ODrQsrOYo=; b=prIZ4sBuQ3c4lz
	eylRhDVNBjmkZtFkw+z3x8YwZ+ldLa2KMEMzKAxa6F3n+dMdlndIHdNohLV8U+/W2zWPWLJxU1fEV
	vtFwWjA3qdqsLz7iA3+zNtQ30Kqsw+qQJETXMUhRUPQ86DsaSxOUsF4tzkcsW16zXevf4EnEvLTZU
	xCjvqONWaGqPqiDyphKykJkZKP6Ick19dFiS2LLfxo++qShw+dNsHkwhMNsUdaP4BxOjvLiqyf7wY
	2zI58gzRMtQO/DcXo0OHVNg89FM/pNSx4SMpa/EzzIekzt8bUMQTO6j2e+CrtlKRbosd/RhtG7NSg
	3fAgqBoyWjb7nHRxQptg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhy-0000000DIaD-407r;
	Wed, 09 Dec 2026 20:56:14 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWJ-0Smr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=wuJaTZkG2thJOXe+0hLoxjPzO4tJAM37L9ODrQsrOYo=; t=1796849767; x=1798059367; 
	b=aku/egoHFffx7Fug9AxluRlSVTKbCtqR7AS6kEUN40FilZQ1heKApBvKcIyzc0yOVfhmIN4Fp9l
	0dWpgKqDZNujF43yEHexall+9aPtIsv53gQl1ZkPZpsBGhN0wO6BCVKSrC0aivGtrsHBtBSqfQ9DT
	c12zKIPUrPpaR8xdml9xQrO+zye/3eER7a4KTjhqrAa5imiPGqcns8DM2QETlDDYI2qlmVCJbpr6m
	dsXvf7JV1H9dMS5oUy2oHPlUhRlFjaDx/EktXu/ZsnoiyxIutlOXMf5bemXfqRSc2DFlLTD7ZhLVy
	0+oo1llX8qhuiR0fC8esasZl5ol+zJVPHVzw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:48 +0100
Subject: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5454; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=Z+2HgXigQxo3AH9xuIQ6yvkCZcDUvcgeC2uN+7YK+m8=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAtgaTSLh17g9kR5yCjKhQ2MR6NEcGzYdxfz
 sh23z/D4XeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnALQAKCRCEYUX6QCjc
 8eG6EACArYj/tA+DN6nuFivhRPZHLVPUVhsvn+0qVNR/AkBcyuJjmy82+ypKOsHEaGo8l3aykbq
 7DaJK1zHRtI6jV2exNtGHqY0mhMd5dVuCjUt2yLhiCaHBmz2cR+OrRPLjU41uDY/f5ReTyaZd2G
 ZKuWTxtk1j+DKrvZftlUTm9dxh/cJJBXB88+J5hjQPE3Asg1L8iX1NyRkU8cpLOlhj8Opz0lxqT
 toYB8/x70ydO/BrA9z/fM+ZH9tmUKPgzgZwGBDi9arwkqDDVXlieSg5SLnJ0koVBDvblyMSJKtQ
 s84oG8xpJLZI2EC1UgVVUJi76wyehbjc8bVOWcz4EbMoQhCPXpltbpWrsXBPeZrgxNyKTEUvZ5n
 A9HDJftAvmmvAWzh4t0QtYGsrBlnAjp+qaVmDLqNw6pKRQDe7fqY1wwJhv2+nGSHZVBaBXxw8P6
 EFHUy4H6uUoOkJvYswcZAOsECBCjCvFg+V+karMJfXwgZT3UBmN/uCX2OZ5NKU4AYupotfOhkLS
 rQYKnhfNWQFPh62mKAOzWaV1GFniFwCazi62Dk3ctUT0T0yzwerAE4tg/V2v8Jg47Vbxvx7wchk
 19axdVs9JUMm7NwV3F1WoxtbqAhZdfFOJ8UT5xtumXNzptFBzOH/FfeEUxoQh0lEKnYDsxFPWdc
 sJ9y+MvJ11kJwVA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_342923_ECC95EF0 
X-CRM114-Status: GOOD (  21.73  )
X-Spam-Score: -2.1 (--)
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

Since there are situations when only wakeup from some GPIO IRQs is
required (besides the timekeeping infrastructure which can be fed by
an always on 32K clock), add another idle state to allow power-hungry
PLLs to be turned off in that condition.
Since some clocks are not turned off by RPM and
implementing it seems not feasible, keep a list of clocks to be ignored.
This includes clocks marked as CLK_IS_CRITICAL (romclk, aips_tzX clocks).

Collecting references to every clock feels a bit too much, so just list
the bits with comments.

To avoid spurios thermal misreadings, disable the new state when thermal
might be on, until these misreadings are sorted out.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/common.h         |  1 +
 arch/arm/mach-imx/cpuidle-imx6sx.c | 48 ++++++++++++++++++++++++++++++++++++--
 arch/arm/mach-imx/pm-imx6.c        | 31 ++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-imx/common.h b/arch/arm/mach-imx/common.h
index d7ecaa822adbd..7804cf5d83922 100644
--- a/arch/arm/mach-imx/common.h
+++ b/arch/arm/mach-imx/common.h
@@ -35,6 +35,7 @@ void imx_gpc_set_arm_power_down_timing(u32 sw2iso, u32 sw);
 void imx25_pm_init(void);
 void imx27_pm_init(void);
 void imx5_pmu_init(void);
+bool imx6sll_check_pll_are_used(void);
 
 enum mxc_cpu_pwr_mode {
 	WAIT_CLOCKED,		/* wfi only */
diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuidle-imx6sx.c
index 83c5cbd3748e1..ce09452c2ca56 100644
--- a/arch/arm/mach-imx/cpuidle-imx6sx.c
+++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
@@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
 static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
 				       struct cpuidle_driver *drv, int index)
 {
-	imx6_set_lpm(WAIT_UNCLOCKED);
+	int ret;
+
+	if (index == 3) {
+		if (imx6sll_check_pll_are_used()) {
+			for (index--; index >= 0; index--)
+				if (!dev->states_usage[index].disable) {
+					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
+						ct_cpuidle_enter();
+
+					ret = drv->states[index].enter(dev, drv, index);
+
+					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
+						ct_cpuidle_exit();
+
+					return ret;
+			}
+
+			return -EBUSY;
+		}
+
+		imx6_set_lpm(STOP_POWER_ON);
+	} else {
+		imx6_set_lpm(WAIT_UNCLOCKED);
+	}
 
 	switch (index) {
 	case 1:
 		cpu_do_idle();
 		break;
 	case 2:
+		fallthrough;
+	case 3:
 		imx6_enable_rbc(true);
 		imx_gpc_set_arm_power_in_lpm(true);
 		imx_set_cpu_jump(0, v7_cpu_resume);
@@ -95,8 +120,20 @@ static struct cpuidle_driver imx6sx_cpuidle_driver = {
 			.name = "LOW-POWER-IDLE",
 			.desc = "ARM power off",
 		},
+		/* STOP ON */
+		{
+			/* times not measured, just hopefully safe values */
+			.exit_latency = 500,
+			.target_residency = 800,
+			.flags = CPUIDLE_FLAG_TIMER_STOP |
+				 CPUIDLE_FLAG_RCU_IDLE |
+				 CPUIDLE_FLAG_OFF,
+			.enter = imx6sx_enter_wait,
+			.name = "STOP ON",
+			.desc = "ARM power off + PLL off",
+		},
 	},
-	.state_count = 3,
+	.state_count = 4,
 	.safe_state_index = 0,
 };
 
@@ -114,5 +151,12 @@ int __init imx6sx_cpuidle_init(void)
 	imx_gpc_set_arm_power_up_timing(cpu_is_imx6sx() ? 0xf : 0x2, 1);
 	imx_gpc_set_arm_power_down_timing(1, 1);
 
+	/*
+	 * play safe for now and try to avoid spurios false thermal readouts
+	 * and unexpected actions on that
+	 */
+	if (!cpu_is_imx6sll() || IS_ENABLED(CONFIG_IMX_THERMAL))
+		imx6sx_cpuidle_driver.state_count--;
+
 	return cpuidle_register(&imx6sx_cpuidle_driver, NULL);
 }
diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb8ceb..d00c4c21eb229 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -64,6 +64,14 @@
 #define MX6Q_SUSPEND_OCRAM_SIZE		0x1000
 #define MX6_MAX_MMDC_IO_NUM		33
 
+#define CCGR0 0x68
+#define CCGR1 0x6c
+#define CCGR2 0x70
+#define CCGR3 0x74
+#define CCGR4 0x78
+#define CCGR5 0x7c
+#define CCGR6 0x80
+
 static void __iomem *ccm_base __ro_after_init;
 static void __iomem *suspend_ocram_base __ro_after_init;
 static void (*imx6_suspend_in_ocram_fn)(void __iomem *ocram_vbase) __ro_after_init;
@@ -287,6 +295,29 @@ void imx6_enable_rbc(bool enable)
 	imx_gpc_restore_all();
 }
 
+bool imx6sll_check_pll_are_used(void)
+{
+	/* check for any clock active which provides more than register access */
+
+				/* uart2 | dcp */
+	return readl_relaxed(ccm_base + CCGR0) & (BIT(29) | BIT(11)) ||
+				/* uart | gpt_serial | epit | ecspi */
+		readl_relaxed(ccm_base + CCGR1) & (BIT(25) | BIT(23) | BIT(15) | BIT(13) |
+						   BIT(11) | BIT(7) | BIT(5) | BIT(3) | BIT(1)) ||
+				/* pxp | lcd | i2c | csi */
+		readl_relaxed(ccm_base + CCGR2) & (BIT(31) | BIT(29) | BIT(11) | BIT(9) |
+						   BIT(7) | BIT(3)) ||
+				/* lcdif | epdc | uart5 */
+		readl_relaxed(ccm_base + CCGR3) & (BIT(11) | BIT(5) | BIT(3)) ||
+				/* pwm */
+		readl_relaxed(ccm_base + CCGR4) & (BIT(23) | BIT(21) | BIT(19) | BIT(17)) ||
+				/* uart1 | ssi | spdif | sdma */
+		readl_relaxed(ccm_base + CCGR5) & (BIT(25) | BIT(23) | BIT(21) |
+						   BIT(19) | BIT(15) | BIT(7)) ||
+				/* usdhc | usboh3 */
+		readl_relaxed(ccm_base + CCGR6) & (BIT(7) | BIT(5) | BIT(3) | BIT(1));
+}
+
 static void imx6q_enable_wb(bool enable)
 {
 	u32 val;

-- 
2.47.3


