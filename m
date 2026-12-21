Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B69606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVvfDq3q;
	dkim=pass (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=is+Tcr7b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:CC:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jEbGQkeGxefYFj5FpvtvOxf0L7agAnnWzyIki6iu1sA=; b=aVvfDq3qPDPBFo
	qqF1ps7HrRiziTBfETg6mCcr0kh+tkYRYOwPQ0Mwe46D+xg/SRCHyFH8LVlIJ9FYuqfaNh5pJil1P
	dnMvFvrbLYdFoNvDfH9BszBpuISkvdu0g5LPzlwlU6yYtfWGBX+n86h65aALlT9JJ43JD2NX5ub/d
	DNLxJTnt6NCCmwFepyyxJ5xetsf6YsMaW4Odb1fixtos+3rl1DROWiH2Xa6F35oT8QVFgmPGR8PBI
	dYhlMk9axfd6A34cI4wkwpSVvC5TvRrFKxG9b/hVv+eJiLculvHtf1wFUXRwTtQjBP4dZv4qWDvES
	5Uq1Qsmw5Wxq5Rl+G8OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflgU-00000009HpB-3vOK;
	Mon, 21 Dec 2026 22:16:46 +0000
Received: from 1.mo545.mail-out.ovh.net ([178.33.109.67])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflgP-00000009HoA-3sDr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:16:44 +0000
Received: from ex.mail.ovh.net (unknown [10.108.54.185])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jtXfW5qK7z9s3q;
	Mon, 21 Dec 2026 22:16:35 +0000 (UTC)
Message-ID: <d12c13f2-03a1-4958-a7f1-60462b7db9b7@aliel.fr>
Date: Mon, 21 Dec 2026 23:16:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for
 vid_pll_div
To: Lucas Tanure <tanure@linux.com>
CC: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet
	<jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>, Jian Hu
	<jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>,
	<linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
 <20261219092954.916158-1-tanure@linux.com>
Content-Language: en-US
In-Reply-To: <20261219092954.916158-1-tanure@linux.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS5.indiv.local (172.16.1.5) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797891395; h=from:to:subject:date;
 bh=jEbGQkeGxefYFj5FpvtvOxf0L7agAnnWzyIki6iu1sA=;
 b=is+Tcr7bG3ilJ63+BUE9lGe2eSUqIyTiGyrw8RHi8UX4cMBKalBBaDm6aZ9aZ9L/Uzq7Y5bVmLm4rP6a8DaB32xM256TrmcGxXYIs7imPmOWBwkkmc8vHVlFH+fwvIAUKl2v9rSD3oKkHJNJVD6dXbdtcYNaU+bnpm51ezy3ePPo9F8e/LB2oFfgYCi4YtsG9SKjSZMO9k3IGs+37Ty2Ono0RxGDF98DH12B08mU8ISXV8bz1K7qMEzLATIYDjFnwMxZffK50KMpk2uAYR4t9RmamTylrpx0E7/0ROsMtQij1YhQ3MSmvWztunWUUq4LDvieCnQbzV9N1wxeHfGlEQ==
x-ovh-tracer-id: 11908643317420592444
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGRz0PNYoNm3cguc+ShDKDrxY2YGe6RMfku8LxGxvy0Sq+j8SjoIBPTy3/NnE+Ccl2A8S2q8Gjcd1i/CYaiHXAgUPj6KlkTz7WpAnP7/BkTiFmjYF3f3wPBZxJUqOTwS0gi1Szmap/E6Tb/76NN7WkMQHwBhhl2gkjUHPE6I2C/gsOte6E3A4f7ppjNW/imesXyinRS9I9u3IXQacX3kyl7kQOx6RZCQMhUDudp5lvYHhG0sYj2548ikkorn42R5l/dZ7LEwaEsDwex+xQhGViyQ2tMZCB/jvLDqtey9DL//SO+S45Z3YOI6gSa98SE0s+fc2YUeePJYhlj64TYuEShmcAKlZ/qyxzD5EVhsdooh1iemjYIlstiK6WlKnbyMXwUTvQ8orJXx3VkNKWneWcn26vxRq1rOaBiCIxaGuGvS6LjW1FYrveB+TmYtPC92VXBoTg0LqJTXLtsfvQgBQkhVgMREQUqUJn4tZzQLeR9KOCbXnspbWuQdURZ1yGeGDMTrFPbQ7oylDqUGeSmtxwMnHSUDHxcTNLDBBZMhiV7w9Hs+aR0OrnN9M4yNT2B1JAmoyQ6UH12tCvfh+jWbt6qt+yhCfAJWiAeqXEnR/NSOmdcPVOCbwUlXA9BI0s1dARcBAy5vOPtaYYiYxBuwaPJW/27SIP3FrmKle1UiHgTNQ
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_141643_107060_EDDEC6B7 
X-CRM114-Status: GOOD (  21.49  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 10:29, Lucas Tanure wrote:
> Hi Ronald,
> 
> On 17/12/26 19:24, Ronald Claveau wrote:
>> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
>> disabled and its "hdmi_pll" parent is enabled.
> 
> I tested v3 on a Khadas VIM3 (G12B, A311D), on a4b9f7723cd9 with
> Jian's meson_refactor_n v4. DRM_MESON is built in, and the monitor runs
> 1920x1080@60 (pixel clock 154.19 MHz).
> 
> With this patch the screen goes black at boot. It is the High item
> from sashiko: at "clk: Disabling unused clocks", CLK_OPS_PARENT_ENABLE
> on vid_pll_div makes the core enable and then disable the hdmi_pll
> chain. The enable does nothing, because the PLL already runs. The
> disable drops the count to 0, and meson_clk_pll_disable() puts the PLL
> in reset. CLK_IGNORE_UNUSED on hdmi_pll_dco does not stop this.
> 
> What I see:
> - One second after the unused clocks are disabled:
>   "[CRTC:44:meson_crtc] vblank wait timed out", then "flip_done timed
>   out" every 10 s. User space comes up after about 9 minutes.
> - clk-measure: encp, enci, hdmi_tx_pixel and vid_pll_div_out read 0 Hz.
> - clk_summary: hdmi_pll_dco hardware enable is N.
> 
> With clk_ignore_unused, the picture stays. With only
> CLK_OPS_PARENT_ENABLE removed from g12a_vid_pll_div, the picture also
> stays, hdmi_pll_dco stays enabled, and encp measures 154.19 MHz.
> 
> I think it depends on the order. Here the DRM driver sets the mode
> before the unused clocks are disabled. If meson-drm is a module, it
> programs the PLL again after that, which may be why it works on your
> VIM1. 06/11 adds the same flag to gxbb_vid_pll_div, so GXBB/GXL with
> DRM_MESON=y may show the same. I have no GX board to check.
> 
> vid_pll_div has no gate, so the parent enable/disable during the
> unused walk does nothing useful for it. If the flag is needed for the
> set_rate sequence, maybe the parent can be enabled only there, until
> the DRM driver holds a reference on the clock.
> 
> Also from sashiko: the commit message says gxbb_vid_pll_div, but this
> patch changes g12a_vid_pll_div.
> 
> About the DRM part you dropped from v3: Neil suggested that my T7
> display series should follow your work. Do you plan to post the
> meson_vclk.c conversion as its own series? I would like to base on it,
> and I can test it on the VIM3.
> 
> Thanks,
> Lucas

Thanks for your feedback Lucas, very interesting.
I will send a new version of both series tomorrow.

-- 
Best regards,
Ronald

