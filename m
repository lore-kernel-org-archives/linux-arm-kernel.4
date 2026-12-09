Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A6D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFKUZZMK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvJ5riYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KQP4TjD3TAXVCOrxFxFRy1ThMDaUoO3ePQlDslbXlWE=; b=VFKUZZMK7eCpOz
	SrgiltG5RHOk9GmnAzqLdSnPgWB0IO0jtw0vrbhqiZ5dm6w2S6CaaR/A87xKBDqn2YsDIWkTXDlTU
	W1CzMKckNHTrodJZdqvqBxIQIpmVXRZ/G/6ABt7rav3GOUGTC0RPR0UGf2itUdJqU8XiZHxL5dbuK
	c9A7kHKGgs4EIYlgSGOzezFyCue0aA34EjQTMKWtR3UIQo/BR1K5XCxMltl0FT5pXsb3Se6P3wKAF
	/q6Od7AvafmWdxbi27DmryfTKfKZsXjFxXhbBS1SuRnEfFR8+beosxbos3tJmfx0z0QK6RcwWoYej
	PSEMRoUjpnL1ih12CV3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMlD-0000000D1Sn-1feL;
	Wed, 09 Dec 2026 18:51:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMlA-0000000D1R8-3Ah3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:51:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0890860A9D;
	Wed,  9 Dec 2026 18:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C669C1F00936;
	Wed,  9 Dec 2026 18:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842283;
	bh=KQP4TjD3TAXVCOrxFxFRy1ThMDaUoO3ePQlDslbXlWE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZvJ5riYXCQqkD1erlsEySOxL0PZGr6hcHSI8DQd5iwIVg7dFk91LGEQGqvxM7KgCD
	 eep71v0fALRivhW+B0rbq00tAloi9De5mGcxYUBl015UsSxx764URwT0b5pbGOfpG1
	 onuLBxAP+5pOtJFHggM3rQ9g13lRdARnHpibR+qVwdZTLv1QLuS1d0wJ77/14gw2fs
	 0JlCKNtNnQxZtu3NuK8A6CaPUU+MiXIJ6pe7SLgk/bxLVAd9r6rGy7K+lSTa06izmd
	 SvqbfrgMsXPoAkfr5Yq3zLUbPkJIOmqI5dBHkfZnJedNLm6AD/9589MFergNM0bXcg
	 alUWFBrGDhjOA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] clk: ux500: Move CLKOUT programming to the clock
 driver
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-2-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-2-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226808.342551.15691935666882233880.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2835; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=zUifCUE7sboV/Bz3IPIIAKSKdspjK4Alsa67ThuXIc8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlFyt93JsbpXUhjEPjcF2Gco/oquYfitcW8O1/XdqtP
 OXOfm/FjlIWBjEuBlkxRZYluUYFEamrbO/d0WSBmcPKBDKEgYtTACaydCYjQ58Zp5/SqsrPtn+V
 pj6//UIiZeUZ1btPbXf17mgVXDC3pJ2R4cI++T7/CO+Xsy8aOL99cbn73dVZlkIC7quWuO41C2F
 WYwMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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

Hi Linus,

> The programmable clock outputs only use MMIO and have no firmware
> transaction. Move their register definitions, lock and request
> bookkeeping next to their CCF operations. Use the existing PRCMU
> register accessors rather than exposing the mapping.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  drivers/clk/ux500/clk-prcmu.c    | 87 ++++++++++++++++++++++++++++++++++++++--
>  drivers/mfd/db8500-prcmu-regs.h  | 16 --------
>  drivers/mfd/db8500-prcmu.c       | 67 -------------------------------
>  include/linux/mfd/db8500-prcmu.h |  6 ---
>  4 files changed, 84 insertions(+), 92 deletions(-)
>
> diff --git a/drivers/clk/ux500/clk-prcmu.c b/drivers/clk/ux500/clk-prcmu.c
> index 842962be7f9e..82c905394eff 100644
> --- a/drivers/clk/ux500/clk-prcmu.c
> +++ b/drivers/clk/ux500/clk-prcmu.c
> @@ -6,9 +6,11 @@
>   * Author: Ulf Hansson <ulf.hansson@linaro.org>
>   */
>  
> +#include <linux/bits.h>
>  #include <linux/clk-provider.h>
>  #include <linux/mfd/db8500-prcmu.h>
>  #include <linux/slab.h>
> +#include <linux/spinlock.h>
>  #include <linux/io.h>
>  #include <linux/err.h>
>  #include "clk.h"
> @@ -350,13 +352,92 @@ struct clk_hw *clk_reg_prcmu_opp_volt_scalable(const char *name,
>  			&clk_prcmu_opp_volt_scalable_ops);
>  }
>  
> -/* The clkout (external) clock is special and need special ops */
> +/* External programmable clock outputs */
> +
> +#define PRCM_CLKOCR		   0x1CC
> +#define PRCM_CLKOCR_CLKODIV0_SHIFT	0
> +#define PRCM_CLKOCR_CLKODIV0_MASK	GENMASK(5, 0)
> +#define PRCM_CLKOCR_CLKOSEL0_SHIFT	6
> +#define PRCM_CLKOCR_CLKOSEL0_MASK	GENMASK(8, 6)
> +#define PRCM_CLKOCR_CLKODIV1_SHIFT	16
> +#define PRCM_CLKOCR_CLKODIV1_MASK	GENMASK(21, 16)
> +#define PRCM_CLKOCR_CLKOSEL1_SHIFT	22
> +#define PRCM_CLKOCR_CLKOSEL1_MASK	GENMASK(24, 22)
> +#define PRCM_CLKOCR_CLK1TYPE		BIT(28)
> +
> +static DEFINE_SPINLOCK(clkout_lock);
> +
> +/**
> + * clk_prcmu_config_clkout - Configure one of the programmable clock outputs.
> + * @clkout:	The CLKOUT number (0 or 1).
> + * @source:	The clock to be used (one of the PRCMU_CLKSRC_*).
> + * @div:	The divider to be applied.
> + *
> + * Configures one of the programmable clock outputs (CLKOUTs).
> + * @div should be in the range [1,63] to request a configuration, or 0 to
> + * inform that the configuration is no longer requested.
> + */
> +static int clk_prcmu_config_clkout(u8 clkout, u8 source, u8 div)
> +{
> +	static int requests[2];
> +	int r = 0;
> +	unsigned long flags;
> +	u32 val;
> +	u32 bits;
> +	u32 mask;
> +	u32 div_mask;
> +
> +	BUG_ON(clkout > 1);
> +	BUG_ON(div > 63);
> +	BUG_ON((clkout == 0) && (source > PRCMU_CLKSRC_CLK009));

Replace BUG_ON() with WARN_ON() and return an error code.

Brian

-- 
Brian Masney <masneyb@kernel.org>

