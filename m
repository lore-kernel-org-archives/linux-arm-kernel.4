Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D4B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+ggGfyl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5n3NscE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vSUL8XpFhoalfmhjvPvN//FUNxebl5jmgHi+YdJXxTQ=; b=0+ggGfylK82/c/
	Qad0i3jSCkTHgZB9fzqL5O/9UZbVqn0+RKcFeAr8ph37rperrgXAhDhYiQLLIqut1DjwLmx+7fP1i
	bFBOkf6ZqZufBiN3lknuIvBOUygxPnwO36dm9Zs9BoloPgeb7YVW+a79rLOO5kD5q2dgG/MLS9iQm
	a5PLZvbIfUbr5qjs0sM1HKRZ7KT1Gp3N/edvrxR3rjuBzO0ymvLMzJnv+EEDSYGLvuM9vBv3KIo48
	Tg+X8Al+9Z9CVmqzJnCPI/jRFWcEChvd6n7d7L+SBW7wRtVzOs+OJCtdePg+OpWMnrTaia5TvOloI
	Ykjoywxpj1QJuMh9vQpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMlA-0000000D1R7-1F0c;
	Wed, 09 Dec 2026 18:51:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMl8-0000000D1Q8-2K1r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:51:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF4EF61868;
	Wed,  9 Dec 2026 18:51:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407B31F0092B;
	Wed,  9 Dec 2026 18:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842281;
	bh=vSUL8XpFhoalfmhjvPvN//FUNxebl5jmgHi+YdJXxTQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=H5n3NscE1d0iTvGPtcNqM78nG7D4HffI9urIwVLBX907IYASkECKIjnXo+ubXsA4D
	 7lBd1zpNkKMmEp7WEOEydssA8GD/oK4fgk7OnXzYjAjL4egCHpWz0DQdy/AbtUEVJz
	 ubX8nyEHjFEkzHPib8xY3fBDJkJD1QPdGkissC7O47mJ7n9NyO/LJM/1ADwwdVksXn
	 iAHWf5H4Bn+gxaJ8nau2RB9w0xDVEW1S+GBB9AKmljlrSYiQ2QLEvh4pAyykWZTT3r
	 U1WhVZzsL8bT8Q6BXxHx+BRoJ+r4vMMS0rvhk7kmctg80XhL582kAZwWOYC4hmtKbV
	 3X1A6dF3aZFcQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] clk: ux500: Select ARMSS firmware operating points
 in the clock driver
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-1-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-1-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226808.342551.841291077796813712.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2378; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=36zqH/OcEmY6ImrAtu/TC3q2j4yvOdEtYSUyD4r4KC0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlF8sayV0JyCrpk78UM4lPbNqvKyXCy8uzGI2E1s2xZ
 d/X9ehcRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABPZ6MbIcDVucdIE94buV3q1
 DLZrDvDIG/+btXue+IWo9pTD3tY3rzP8s3q2aPOeh8e/bQtl3HeocmXvKo7MX6nxOStXFnha8k1
 z5QQA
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

> Move the ARMSS frequency-to-OPP mapping out of the PRCMU driver.
> Use a single table for rounding and setting rates, preserving the
> separate maximum frequency for U8520 firmware. Keep the actual ARM
> OPP request and acknowledgement in the PRCMU mailbox driver.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  drivers/clk/ux500/clk-prcmu.c | 61 ++++++++++++++++++++++++++++++++--
>  drivers/mfd/db8500-prcmu.c    | 76 -------------------------------------------
>  2 files changed, 58 insertions(+), 79 deletions(-)
>
> diff --git a/drivers/clk/ux500/clk-prcmu.c b/drivers/clk/ux500/clk-prcmu.c
> index d89f3b634f8b..842962be7f9e 100644
> --- a/drivers/clk/ux500/clk-prcmu.c
> +++ b/drivers/clk/ux500/clk-prcmu.c
> @@ -53,11 +53,66 @@ static unsigned long clk_prcmu_recalc_rate(struct clk_hw *hw,
>  	return prcmu_clock_rate(clk->cg_sel);
>  }
>  
> +static const struct {
> +	unsigned long db8500_rate;
> +	unsigned long db8520_rate;
> +	u8 opp;
> +} armss_opps[] = {
> +	{  199680000,  199680000, ARM_EXTCLK },
> +	{  399360000,  399360000, ARM_50_OPP },
> +	{  798720000,  798720000, ARM_100_OPP },
> +	{  998400000, 1152000000, ARM_MAX_OPP },
> +};
> +
> +static unsigned long clk_prcmu_armss_rate(unsigned int index)
> +{
> +	const struct prcmu_fw_version *fw = prcmu_get_fw_version();
> +
> +	if (fw && fw->project == PRCMU_FW_PROJECT_U8520)
> +		return armss_opps[index].db8520_rate;
> +
> +	return armss_opps[index].db8500_rate;
> +}
> +
> +static unsigned long clk_prcmu_round_armss_rate(unsigned long rate)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(armss_opps) - 1; i++)
> +		if (rate <= clk_prcmu_armss_rate(i))
> +			break;
> +
> +	return clk_prcmu_armss_rate(i);
> +}
> +
> +static int clk_prcmu_set_armss_rate(unsigned long rate)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(armss_opps); i++)
> +		if (rate == clk_prcmu_armss_rate(i))
> +			return db8500_prcmu_set_arm_opp(armss_opps[i].opp);
> +
> +	return -EINVAL;
> +}
> +
> +static int clk_prcmu_set_clock_rate(u8 clock, unsigned long rate)
> +{
> +	if (clock == PRCMU_ARMSS)
> +		return clk_prcmu_set_armss_rate(rate);
> +
> +	return prcmu_set_clock_rate(clock, rate);

Please make a separate dedicated clk ops for armss.

Brian

-- 
Brian Masney <masneyb@kernel.org>

