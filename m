Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4685E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 01:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bddjbjv9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TL5K1P6F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=; b=Bddjbjv9lduwkh
	0xA5EM38J2dHOZl/qQzavYbtPJlHPQSK6oMxApwRa6DkBcBatH9GkK3HYFpiS91kRqrD/zipGDneJ
	5QBXWf9ZHIflgwEet4r1EKd+JhNykVV5d/N7xc8AjscuUjNGU7L7bYDR5gGJKfjv6F1YfZG8q05eq
	5NUEoXW0OBaVpRKxaUy6McJjBfpucnybnegEASZNEg+zFiBf5vn/FbKwXV6yepKmq+xEsS+aCVIRB
	6ajAFNagzCUZ2cVZYc8ltnxg6K9t6oGma+Sej0M69N113T1Vud8KsbHE625IiEzDbpbsCO0quCy01
	DVZ+3LOUCqlNtf7gTQnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwg-0000000GuTf-0eg1;
	Sat, 26 Dec 2026 01:51:42 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwU-0000000GuOf-3Fxg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 01:51:32 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38d397221d8so170638eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 17:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249890; x=1798854690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=;
        b=TL5K1P6FG10yHLdGMI2UigVLsmzB6MYsCk1kbyyCkZmRHpMkNBu3ezSAKzJl8wrTI1
         T42c9EypXHRpMICgqrV5YepOdX9f02V8iXqnut7Io2F2pDaXubx7A/yLzhHq3lOBdSrY
         B5qYy2M5YFHuQ8E/43alyqb/66DjajCUy4eKC+4Vi1sJ7QLECC41Nr9uDEad98+uQvoV
         t2ZQwAzVzq9s4cynCdrjx50QcD+31EdA8yErNqbQxOJDbyRAUhGUaodLgk3RUqoew+Ar
         IALQ1KGtllbvo8TNL52O754SKJMUZApuP5M218eaj76Duotd4z5fNT3L0nb0nB9QDWs8
         pLFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249890; x=1798854690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDNc7UTnt25RyUX5cM1o66VNC0x/YqeWFLS3rRhAxS4=;
        b=2tE65HCs4gDRv4+RPr/z82rvidmFtCdIvhcEkAahKsNqi8Hby6eyKWod9t1eZqpSzW
         BNcYP+wz1q53WgM3kGZzxzoLo2aaUqYpYA+YWUUAkxPifZEIJrPpXbjs5rkIdgwVXrIV
         8Rhf/T9YT8Nok1Ofmc1WFPpeuit9gu74qpYZbaL7B+7t/021oImKT8boeN5Y6Z56Wbf/
         WWsdmpVI3l8xzBef79LP0Bwa2tth0fcHj+jj4bhbnd+O5X7OytpAkLo5SV8+rTkOjQ+u
         mttmYoCdlmDMp1j1psTBonnxM08ljw8eDSZaTTTjhFBp2m3VwgN/zbpzg+PC910QqbxY
         U5Tw==
X-Forwarded-Encrypted: i=1; AL+hErGg0hFRFRhaqOXix/M+QVwjmCjM8QwFgZo8VJs2uxrUuDUxJ7R6NiDlonijfvKrH+S6fii1NFinacXbltIvRe53@lists.infradead.org
X-Gm-Message-State: AB4q+uGt6nDh5FyOIIeG+0Zb4WJtV73TrQxiTgjUO6UJEDmfapPgC3iS
	pEFtWs6xXaEKf/hXOYURGrKgsrKdpok/uw2GsRIooymB0ht5wWixN8jrzLwI4dIjC1c=
X-Gm-Gg: AZFdTZf0uhZI2nEWogNR+wRzk4ac/kdXuIZix2bpYJpZY/RXjo0LkoLKxueFqElRm8F
	Sloc9NK3LT4c15Ao3Il73earGtPZSf4/3Ue2RQSl6+jR12XNRmOnquiRJTuoCJTXVKfnk4A7x2B
	Ta70UvBzUXJwFCJTNMLciwP0EjBMKa0PEPtREdMkDvcN8FWYYiF9CUruwIE6w4m4j1uH1V7g+Ob
	jE4tMZqbv8vf8UGaRWqo24JbPUkS6HVzD0vfM4slu8wb7BXBQhlTG3972IDjn0JrUYu4XZBy4IF
	O7MAQkLAUWCaol909tyhfcKz7JlCXX6VvaWDwQDci1YyxmEAyjYhuhRPThyg/pnQ1AyQGy/0mKC
	wE0gl4CsqZJdsphMsrDyw4AjG19v+j+CBT8i/GqcVyRjeMeX1N/AfcyAefRns1nV/DZtezodiP6
	dNQGYTyhG6jx7I4QZ5hTVPB2yqNBscQaT65uYPwy15P3GTu3oPha5jjpibxSdQ8Gc2fryERzGhR
	iIDH9vAayO7KxOJQdwdl0f1UoGk5TB4iyjy1EAS0rcN7Gg8QF2vy5Xd0m6pWt7adsXdbOTShxg2
	Wbv3exW0OSgBUmXSiEZKY6t+O/TE70n+msLx4mEv+nxGhEqzp7wz0Tz3AyXlz7RuSTIe7gf2LJt
	l
X-Received: by 2002:a05:693c:881a:20b0:38d:2f4f:52a6 with SMTP id 5a478bee46e88-38d2f4f56e0mr3191689eec.31.1798249889557;
        Fri, 25 Dec 2026 17:51:29 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:29 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 3/3] net: pcs: xpcs: rockchip: keep CSR clock always on
Date: Sat, 26 Dec 2026 09:51:10 +0800
Message-ID: <20261226015110.3693417-3-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_175131_006091_0E3C2EC5 
X-CRM114-Status: GOOD (  29.06  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The XPCS CSR clock (PCLK_XPCS) is currently runtime-PM gated when the
device is idle.  This breaks in-band AN and speed changes: after a
100M <-> 1000M switch the AN_INTR_STS register is no longer refreshed,
so the driver reports link down even though the SerDes PHY has
successfully renegotiated.

Despite its name, PCLK_XPCS is not merely an APB register-interface
clock.  On RK3568 the CRU exposes a single clock for the XPCS, which
feeds both the CSR interface and the core logic -- the AN state machine
lives in this domain.  Gating it does not just make register accesses
fail; it stops AN from making progress at all, which is why re-enabling
the clock later does not recover the stale AN_INTR_STS value.

The OEM driver keeps PCLK_XPCS enabled unconditionally.  Do the same:
grab the CSR clock with devm_clk_get_enabled() and drop the runtime PM
callbacks, leaving only system suspend/resume to keep PD_PIPE powered
for MAC WoL.

While here, fix one thing in the same file:

 - xpcs_rk_addr_format() returns a 20-bit address encoding, but is
   typed as ptrdiff_t.  That is semantically wrong (it is not a pointer
   difference), wastes half the width on 64-bit builds, and turns the
   subsequent `csr << 2` into a signed left shift.  Use u32: FIELD_PREP()
   already returns u32 and readl()/writel() take unsigned offsets, so
   the type chain now aligns end to end.

This bug has now cost three rounds of debugging.  First, the stmmac XPCS
lifetime refactoring, which took a whole night of chasing call traces
before the pcs_init/pcs_exit split even made sense.  Then the "PCLK_"
prefix, a historical misnomer from the CRU naming scheme -- a week of
bring-up when this driver was integrated, chasing this state machine,
and a guard lost in the immortalwrt refresh of the OOT patch, which let
the MAC clock be updated in-band on non-1000Mbps speeds and broke
in-band AN (out-band is not supported here); nobody runs a full
10/100/1000Mbps matrix on snapshots, so it slipped through.  Finally,
another weekend to find that the real cause was this clock all along.
My good friend, the chief developer of immortalwrt, has already fixed
this issue and sends his apologies (x).

Clearly the IETF has no protocol police, and the kernel community has no
naming police either:

    A clock misnamed, a developer in tears;
    two lines of salt for the names we trust.

And this is why AI will not replace hardware engineers -- this one was
debugged with AI assistance.  A joke, and a truth:

  - Whenever hardware engineers worry about being replaced by AI, they
    double the manual length -- always enough to blow AI's context
    window.
  - AI falls into the same traps -- the hardware engineer turns out to
    be a master of semantic deception and anti-debugging.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs-rk.c | 127 ++++++++++------------------------
 1 file changed, 38 insertions(+), 89 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index fe6aee5b6382..aa58d25994a6 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -14,7 +14,6 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/io.h>
-#include <linux/iopoll.h>
 #include <linux/math.h>
 #include <linux/mdio.h>
 #include <linux/module.h>
@@ -25,8 +24,6 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
-#include <linux/pm_runtime.h>
-#include <linux/property.h>
 #include <linux/sizes.h>
 #include <linux/time.h>
 
@@ -37,48 +34,26 @@ struct dw_xpcs_rk {
 	struct mii_bus *bus;
 	void __iomem *reg_base;
 	struct phy *serdes_phy;
-	struct clk *csr_clk;
-	struct clk *eee_clk;
 	u8 eee_mult_fact;
 };
 
-static ptrdiff_t xpcs_rk_addr_format(int dev, int reg)
+static u32 xpcs_rk_addr_format(int dev, int reg)
 {
 	return FIELD_PREP(0x70000, dev) | FIELD_PREP(0xffff, reg);
 }
 
 static int xpcs_rk_read_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg)
 {
-	ptrdiff_t csr;
-	int ret;
-
-	csr = xpcs_rk_addr_format(dev, reg);
-
-	ret = pm_runtime_resume_and_get(&pxpcs->pdev->dev);
-	if (ret)
-		return ret;
-
-	ret = readl(pxpcs->reg_base + (csr << 2)) & 0xffff;
+	u32 csr = xpcs_rk_addr_format(dev, reg);
 
-	pm_runtime_put(&pxpcs->pdev->dev);
-	return ret;
+	return readl(pxpcs->reg_base + (csr << 2)) & 0xffff;
 }
 
-static int xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val)
+static void xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val)
 {
-	ptrdiff_t csr;
-	int ret;
-
-	csr = xpcs_rk_addr_format(dev, reg);
-
-	ret = pm_runtime_resume_and_get(&pxpcs->pdev->dev);
-	if (ret)
-		return ret;
+	u32 csr = xpcs_rk_addr_format(dev, reg);
 
 	writel(val, pxpcs->reg_base + (csr << 2));
-
-	pm_runtime_put(&pxpcs->pdev->dev);
-	return 0;
 }
 
 #define ROCKCHIP_MMD_MII1	2
@@ -190,7 +165,8 @@ static int xpcs_rk_write_c22(struct mii_bus *bus, int addr, int reg, u16 val)
 	if (dev < 0)
 		return 0;
 
-	return xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	return 0;
 }
 
 static int xpcs_rk_read_c45(struct mii_bus *bus, int addr, int dev, int reg)
@@ -218,7 +194,8 @@ static int xpcs_rk_write_c45(struct mii_bus *bus, int addr, int dev, int reg, u1
 	if (dev < 0)
 		return 0;
 
-	return xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	xpcs_rk_write_reg(pxpcs, dev, reg, val);
+	return 0;
 }
 
 static struct dw_xpcs_rk *xpcs_rk_create_data(struct platform_device *pdev)
@@ -265,9 +242,10 @@ static int xpcs_rk_serdes_phy_poweron(struct dw_xpcs_rk *pxpcs)
 	int ret;
 
 	/*
-	 * The power domain is required and must be enabled, which allows us to
-	 * dynamically turn the CSR clock on/off using PM while keeping the PCS
-	 * powered on.
+	 * The XPCS lives in the PD_PIPE power domain. The domain must be
+	 * kept powered on while the driver is bound, otherwise any
+	 * register access triggers a synchronous external abort (SError)
+	 * on the SoC.  Mark it always-on for the lifetime of the device.
 	 */
 	ret = dev_pm_genpd_rpm_always_on(dev, true);
 	if (ret) {
@@ -328,46 +306,35 @@ static int xpcs_rk_init_res(struct dw_xpcs_rk *pxpcs)
 	return 0;
 }
 
-static void xpcs_rk_exit_clk(void *data)
-{
-	struct dw_xpcs_rk *pxpcs = data;
-	struct device *dev = &pxpcs->pdev->dev;
-
-	pm_runtime_force_suspend(dev);
-	clk_disable_unprepare(pxpcs->eee_clk);
-}
-
 static int xpcs_rk_init_clk(struct dw_xpcs_rk *pxpcs)
 {
 	struct device *dev = &pxpcs->pdev->dev;
+	struct clk *csr_clk, *eee_clk;
 	unsigned long rate;
 	u64 mult;
-	int ret;
 
-	pxpcs->csr_clk = devm_clk_get(dev, "csr");
-	if (IS_ERR(pxpcs->csr_clk))
-		return dev_err_probe(dev, PTR_ERR(pxpcs->csr_clk),
-					 "Failed to get CSR clock\n");
-
-	pxpcs->eee_clk = devm_clk_get(dev, "eee");
-	if (IS_ERR(pxpcs->eee_clk))
-		return dev_err_probe(dev, PTR_ERR(pxpcs->eee_clk),
-					 "Failed to get EEE clock\n");
-
-	ret = clk_prepare_enable(pxpcs->eee_clk);
-	if (ret) {
-		dev_err(dev, "Failed to enable EEE clock\n");
-		return ret;
-	}
+	/*
+	 * The CSR clock (PCLK_XPCS) must stay enabled at all times.
+	 *
+	 * The XPCS AN state machine and link status registers are
+	 * refreshed by this clock.  If it is gated while the link is
+	 * up, the in-band AN result and any subsequent speed change
+	 * are not latched into AN_INTR_STS, and the driver will
+	 * report link down after a 100M <-> 1000M switch even though
+	 * the SerDes PHY has renegotiated successfully.
+	 *
+	 * Matches the Rockchip OEM driver, which keeps PCLK_XPCS on
+	 * unconditionally.  Do not switch this back to runtime PM.
+	 */
+	csr_clk = devm_clk_get_enabled(dev, "csr");
+	if (IS_ERR(csr_clk))
+		return dev_err_probe(dev, PTR_ERR(csr_clk),
+				     "Failed to get/enable CSR clock\n");
 
-	pm_runtime_set_suspended(dev);
-	pm_runtime_enable(dev);
-
-	ret = devm_add_action_or_reset(dev, xpcs_rk_exit_clk, pxpcs);
-	if (ret) {
-		dev_err(dev, "Failed to register devm for xpcs_rk_exit_clk: %d\n", ret);
-		return ret;
-	}
+	eee_clk = devm_clk_get_enabled(dev, "eee");
+	if (IS_ERR(eee_clk))
+		return dev_err_probe(dev, PTR_ERR(eee_clk),
+				     "Failed to get/enable EEE clock\n");
 
 	/*
 	 * Compute the multiplier for the EEE clock so that
@@ -385,7 +352,7 @@ static int xpcs_rk_init_clk(struct dw_xpcs_rk *pxpcs)
 	 * threshold where DIV_ROUND_CLOSEST_ULL() would return 0 and the
 	 * subtraction below would underflow.
 	 */
-	rate = clk_get_rate(pxpcs->eee_clk);
+	rate = clk_get_rate(eee_clk);
 	if (!rate)
 		return dev_err_probe(dev, -EINVAL, "Invalid EEE clock rate\n");
 
@@ -552,22 +519,6 @@ struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *pcs, int
 }
 EXPORT_SYMBOL_GPL(xpcs_rk_create);
 
-static int xpcs_rk_pm_runtime_suspend(struct device *dev)
-{
-	struct dw_xpcs_rk *pxpcs = dev_get_drvdata(dev);
-
-	clk_disable_unprepare(pxpcs->csr_clk);
-
-	return 0;
-}
-
-static int xpcs_rk_pm_runtime_resume(struct device *dev)
-{
-	struct dw_xpcs_rk *pxpcs = dev_get_drvdata(dev);
-
-	return clk_prepare_enable(pxpcs->csr_clk);
-}
-
 static int xpcs_rk_system_suspend(struct device *dev)
 {
 	/*
@@ -588,10 +539,8 @@ static int xpcs_rk_system_resume(struct device *dev)
 	return 0;
 }
 
-static _DEFINE_DEV_PM_OPS(xpcs_rk_pm_ops,
-			  xpcs_rk_system_suspend, xpcs_rk_system_resume,
-			  xpcs_rk_pm_runtime_suspend, xpcs_rk_pm_runtime_resume,
-			  NULL);
+static DEFINE_SIMPLE_DEV_PM_OPS(xpcs_rk_pm_ops,
+				xpcs_rk_system_suspend, xpcs_rk_system_resume);
 
 static struct platform_driver xpcs_rk_driver = {
 	.probe = xpcs_rk_probe,
-- 
2.47.3


