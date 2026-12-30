Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345F4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 23:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B6ErrOAN;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SNqJhdDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h0Zrt8GiSDEg9OBCOPMRX0PkAnOCJud9InjgZRxQM8A=; b=B6ErrOANPqeDLR
	jhhmi4bky/9B+L2kuM6QcoMYJOcUP4cHS/FM5iy+vT3OPwDNAz0hmIAD0FsyNjIF0Xyk0xAAG5TSx
	rbh6oOehvNKQrwQNFlyNJ19mI2UzApXntZZAd05/KWEIOUOiR3YWAz0gX82PCCHChfuf/2m8pAsFP
	kUDNJuE/RPPwv6AlhPJFt+soLAYA++P+14JPglBi8zv+bCITiI59NR0Y7gHkONzNkivIGOTszcBw/
	b5Dv3wHE1oogYnTpS4vpafEJuDKJzHYt9u7x9VRrdjgs3w2cOSxIho5JQ24fJtd73SIs25qfzjlV7
	2Zr+TVe/+0fvRkvVaShA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj38Q-00000006dci-0bYm;
	Wed, 30 Dec 2026 23:31:10 +0000
Received: from smtpcmd01-g.aruba.it ([62.149.158.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj38D-00000006dUc-1SRA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 23:31:01 +0000
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id j389xsGhfLOpzj38AxLoTi; Thu, 31 Dec 2026 00:30:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798673454; bh=YtGBRzYvu9eScBn2+m08mtoMOBHmPu69nd8AWx6Na1M=;
	h=From:To:Subject:Date:MIME-Version;
	b=SNqJhdDTO7FqjtyLLXt0eaFJD2q29Od+t0bYNJ3H/ROVZZuvaASN5QNQIIJL+cj8S
	 k92ylGj4ODbSIOgDNX32tFXyWtY+jaM0aq80LfE4WD9/yMWx6iry+nKp1tDGNlgpxb
	 iyp1MCgoKx1TrPTN+pt3a/EjEGTL/YOasbo1CdeYmi2TSXui7DuRMb92KUqp6X/XZF
	 7RiBPuSuWVq99MbRy/+khOYjYPuEcsgC2fqMcSCWIP/YqLa4Rf4co7qZYchrBdUZTW
	 fbYBjYizROpLIabP0ITn+Ce2V65Yc/+CYIghCgeo575PMth522zdeZPvxlnymNRifI
	 HSks/Bi1aSx1w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH 1/2] clk: rockchip: allow to limit the input rate of fractional dividers
Date: Thu, 31 Dec 2026 00:30:51 +0100
Message-ID: <20261230233053.3819208-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
References: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfJgDBb0lD+xnBXnGoLmUNMTBxcQ6b6OpsH+kElnbHdSL+wJHMpFSOElwRaz+SAesXIeG9KhJEjZ2oJpWSJPhj/D2OXwQ338WVE8gANGMxgKCn0ltne8Z
 ZGMJa0KBGEuaHfEF+Uv/0diuspkBzDHyZuuvYAOtkBznwQ5mHgV70ApeTXvKqh94uUimTVgyeCCX70M2kRuQhh0iv2KusiVFTinMICnfFZ33ROLTXhD7Iz+l
 4nu1pNCpI83o5ogmbUGpEQ1Kz9ONnJ1o5JHpD+Qw7UDqJ5wW6ojft3c189J1JWMBEnqizovEUE6o79YZHDz8t7wekUpULQHihx4wBYY5VD2hbBWXYBk9kp8J
 Jgd6XeANG0mWL5x1yFtTd30ILmzXrmjERaxLk29H1Arbc+n2Aq//18SYk9RzDpvV8AjK0DrX1lGzyR8RvYSDd4dUp9aN2yz9YL1PIEdXf6pXPtmxbdHfLnMD
 7PsFQHSGhT5t4cqKT4DBtcBG9jQ2AZXy4MCev1/ois+ABE4EniwFyma8NP+InZDI59Bv/LzKLY+xJAMRXVzFUHmTrspkvouMX5+mN+oLsD7gDY6icteqb/AG
 DcDrYvVm5iipvIWvvq6pFL646mmQtzyxechQ01iepBwkp99tcZBpPMImaYmy05UsLJLlXu1PRMEuWfcc6F86lDrn
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_153057_912140_99BB3797 
X-CRM114-Status: GOOD (  16.13  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Finley Xiao <finley.xiao@rock-chips.com>

The fractional dividers of some Rockchip SoCs only work up to a maximum
input rate, lower than the rate of the PLLs that feed them. The driver does
not know about it and always asks for the full PLL rate when it needs more
precision.

Add COMPOSITE_FRACMUX_LIMIT(), which takes that maximum rate. When the PLL
is faster, let the integer divider in front of the fractional one bring the
rate below the limit. Nothing changes for the clocks without a limit.

Link: https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
Link: https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com
Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
Signed-off-by: Jagan Teki <jagan@amarulasolutions.com>
[Giulio: rebase, keep the limit inside the Rockchip driver, don't refuse
 rates above 1/20 of the input rate, reword the commit log]
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/clk/rockchip/clk.c | 25 +++++++++++++++++++++----
 drivers/clk/rockchip/clk.h | 21 +++++++++++++++++++++
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 8160e07ed102..c51c9f62c9e2 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -134,11 +134,16 @@ struct rockchip_clk_frac {
 
 	bool					rate_change_remuxed;
 	int					rate_change_idx;
+
+	unsigned long				max_prate;
 };
 
 #define to_rockchip_clk_frac_nb(nb) \
 			container_of(nb, struct rockchip_clk_frac, clk_nb)
 
+#define to_rockchip_clk_frac_div(_div) \
+			container_of(_div, struct rockchip_clk_frac, div)
+
 static int rockchip_clk_frac_notifier_cb(struct notifier_block *nb,
 					 unsigned long event, void *data)
 {
@@ -177,20 +182,31 @@ static int rockchip_clk_frac_notifier_cb(struct notifier_block *nb,
 /*
  * fractional divider must set that denominator is 20 times larger than
  * numerator to generate precise clock frequency.
+ *
+ * Some fractional dividers do not work above a maximum input rate. In that
+ * case let the integer divider in front of them bring the rate below it.
  */
 static void rockchip_fractional_approximation(struct clk_hw *hw,
 		unsigned long rate, unsigned long *parent_rate,
 		unsigned long *m, unsigned long *n)
 {
 	struct clk_fractional_divider *fd = to_clk_fd(hw);
-	unsigned long p_rate, p_parent_rate;
+	struct rockchip_clk_frac *frac = to_rockchip_clk_frac_div(fd);
+	unsigned long max_prate = frac->max_prate;
+	unsigned long p_rate, p_parent_rate, div;
 	struct clk_hw *p_parent;
 
 	p_rate = clk_hw_get_rate(clk_hw_get_parent(hw));
-	if ((rate * 20 > p_rate) && (p_rate % rate != 0)) {
+	if (((rate * 20 > p_rate) && (p_rate % rate != 0)) ||
+	    (max_prate && p_rate > max_prate)) {
 		p_parent = clk_hw_get_parent(clk_hw_get_parent(hw));
 		p_parent_rate = clk_hw_get_rate(p_parent);
 		*parent_rate = p_parent_rate;
+
+		if (max_prate && p_parent_rate > max_prate) {
+			div = DIV_ROUND_UP(p_parent_rate, max_prate);
+			*parent_rate = DIV_ROUND_UP(p_parent_rate, div);
+		}
 	}
 
 	fd->flags |= CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;
@@ -204,7 +220,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 		void __iomem *base, int muxdiv_offset, u8 div_flags,
 		int gate_offset, u8 gate_shift, u8 gate_flags,
 		unsigned long flags, struct rockchip_clk_branch *child,
-		spinlock_t *lock)
+		unsigned long max_prate, spinlock_t *lock)
 {
 	struct clk_hw *hw;
 	struct rockchip_clk_frac *frac;
@@ -243,6 +259,7 @@ static struct clk *rockchip_clk_register_frac_branch(
 	div->nwidth = 16;
 	div->lock = lock;
 	div->approximation = rockchip_fractional_approximation;
+	frac->max_prate = max_prate;
 	div_ops = &clk_fractional_divider_ops;
 
 	hw = clk_hw_register_composite(NULL, name, parent_names, num_parents,
@@ -587,7 +604,7 @@ void rockchip_clk_register_branches(struct rockchip_clk_provider *ctx,
 				list->div_flags,
 				list->gate_offset, list->gate_shift,
 				list->gate_flags, flags, list->child,
-				&ctx->lock);
+				list->max_prate, &ctx->lock);
 			break;
 		case branch_fraction_divider_v2:
 			clk = rockchip_clk_register_frac_v2(NULL, list->name,
diff --git a/drivers/clk/rockchip/clk.h b/drivers/clk/rockchip/clk.h
index f086065f3fea..5d3e89b2282e 100644
--- a/drivers/clk/rockchip/clk.h
+++ b/drivers/clk/rockchip/clk.h
@@ -883,6 +883,7 @@ struct rockchip_clk_branch {
 	unsigned int			linked_clk_id;
 	enum rockchip_grf_type		grf_type;
 	struct rockchip_clk_branch	*child;
+	unsigned long			max_prate;
 };
 
 #define COMPOSITE(_id, cname, pnames, f, mo, ms, mw, mf, ds, dw,\
@@ -1079,6 +1080,26 @@ struct rockchip_clk_branch {
 		.child		= ch,				\
 	}
 
+#define COMPOSITE_FRACMUX_LIMIT(_id, cname, pname, f, mo, df, go, gs,	\
+				gf, ch, prate)			\
+	{							\
+		.id		= _id,				\
+		.branch_type	= branch_fraction_divider,	\
+		.name		= cname,			\
+		.parent_names	= (const char *[]){ pname },	\
+		.num_parents	= 1,				\
+		.flags		= f,				\
+		.muxdiv_offset	= mo,				\
+		.div_shift	= 16,				\
+		.div_width	= 16,				\
+		.div_flags	= df,				\
+		.gate_offset	= go,				\
+		.gate_shift	= gs,				\
+		.gate_flags	= gf,				\
+		.child		= ch,				\
+		.max_prate	= prate,			\
+	}
+
 #define COMPOSITE_FRAC_V2(_id, cname, pname, f, mo, ms, mw, do, ds, dw, df) \
 	{							\
 		.id		= _id,				\
-- 
2.47.3


