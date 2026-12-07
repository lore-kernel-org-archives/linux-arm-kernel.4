Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B3A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BehtM9JF;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=ASnayqWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4m4/zDrN+3OfjjgixOAlqrG9fzOzjys9RX7KnS23Sb8=; b=BehtM9JFIMFmwb4BaRsUSAogvp
	Y+Np1cJxbNq28iy2VeaSmBtGjbz+H7VWjBu4PCpx3tUV+666e/YDd1OSvRjlLdRBzKkgwBE6pwsTP
	ASNUN4o+SrJXaRqLRIj7CsLMXTlmuZR6YGDAOMMNTj8LGxsT697Zp0CK3bAHBfpZ6/MMzSFJ/uvu2
	PMU1/eEjgTuQ6WDIazbBF7t947phj8xuNV0G6Bo19osl8Tq7+J2sPBNYyygUsj03Lwq2c/fcf+Eoh
	W9PJ/PTKbzexsedHUPj7UBZj2+pv8zggcyDA3tTFJBgo0GUWDa72/4yzjjK8r5RTA0aR4Jw7w9VE2
	XwSYc/Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSj6-00000004k9d-07xQ;
	Mon, 07 Dec 2026 07:01:32 +0000
Received: from out-21.mta1.migadu.com ([2001:41d0:203:375::15] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSiw-00000004k8b-3ccD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:01:30 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=6UftrOGE5qMkDabUZURl/8YvssUMKC1B1Tore5pQlxc=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796626876; v=1; x=1797231676;
 b=ASnayqWLWhTjqOhFLGvAScna/zpLIO5c1GzelNOtY62UKPIP2bhJ6Nz/grn1ZCtd6TYuMWtc
 tmwTrffpslcJonVFn7xEw4yMimoYa9GGP/XW9rEzdOBJKukrOi3GHCH7NbuhxkuBHcs2cqfv7uL
 Q/gkWz+yAyVxLw5txg+Pp6Hw=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 0ce2c4235d41bcb1;
	Mon, 07 Dec 2026 07:01:15 +0000
X-Mizu-Trace-ID: 0ce2c4235d41bcb1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 08:01:12 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: samsung: exynos5250: Ignore trustzone clocks
Message-ID: <20261207070112.GA19324@localhost>
References: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_230123_777221_9369342A 
X-CRM114-Status: GOOD (  16.96  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

On Sat, Nov 28, 2026 at 04:00:14PM +0100, Lukas Timmermann wrote:
> Add flags to keep the trustzone related clocks enabled on exynos5250
> devices during suspend. This fixes a crash for manta boards when trying
> to suspend to ram.

Could you please add information about the crash to the commit
message? Did the error(s) happen occasionally on suspend, or every
time?

Have you investigated whether all 10 clocks are necessary to fix your
errors?

Best regards,
Henrik Grimler

> This fix is based on the exynos5433 clock driver.
> 
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
>  drivers/clk/samsung/clk-exynos5250.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/clk/samsung/clk-exynos5250.c b/drivers/clk/samsung/clk-exynos5250.c
> index 802300c945a9..3bf0876bbb2d 100644
> --- a/drivers/clk/samsung/clk-exynos5250.c
> +++ b/drivers/clk/samsung/clk-exynos5250.c
> @@ -614,16 +614,26 @@ static const struct samsung_gate_clock exynos5250_gate_clks[] __initconst = {
>  			GATE_IP_PERIS, 4, CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_CMU_MEM, "cmu_mem", "div_aclk66",
>  			GATE_IP_PERIS, 5, CLK_IGNORE_UNUSED, 0),
> -	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6, 0, 0),
> -	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7, 0, 0),
> -	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8, 0, 0),
> -	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9, 0, 0),
> -	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10, 0, 0),
> -	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11, 0, 0),
> -	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12, 0, 0),
> -	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13, 0, 0),
> -	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14, 0, 0),
> -	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15, 0, 0),
> +	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15,
> +			CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_HDMI_CEC, "hdmi_cec", "div_aclk66", GATE_IP_PERIS, 16, 0, 0),
>  	GATE(CLK_MCT, "mct", "div_aclk66", GATE_IP_PERIS, 18, 0, 0),
>  	GATE(CLK_WDT, "wdt", "div_aclk66", GATE_IP_PERIS, 19, 0, 0),
> 
> ---
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> change-id: 20261128-exynos5250-clk-tzpc-fix-b55da723eee7
> 
> Best regards,
> --  
> Lukas Timmermann <foss@timmermann.space>
> 
> 

