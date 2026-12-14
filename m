Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF59606F0CE
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dNp4dAYt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUAbXbNq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=toDvj/GY0GQr/crsnN+6p5fIx60LnscmkxoeISq2lJ0=; b=dNp4dAYtVOx17iE6YWF/jFtf5o
	9hmHc84cz6RYjAv3jfJOdpM5i9zhl914/vtA5N7yXFtajQATEOEXw5YdQqldBCcg5Kwuze61BK7Iy
	RL05kzfys6BrCnaaUdVRxkNJC/qpvSLeUbdOJcwH7CCDNDu0la8KdLYX0EcnPpEdJIT40ziUCsrz8
	6ciP3bR+O0enSSiotMB3lrc0tf2dd20a+CxNtMSLPO28b4RyAV1SLcFHR3snXFyRQ25ytkCNFeB6d
	K+FK5AxKl89B5pSHjIkPBXXXMY+2NFnd2Ui1lIV87QbUakCXtJY4aBI7mZneBMxklUy4RKUus3Kpc
	i1TBoH6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23M-00000006pnW-00Tf;
	Mon, 14 Dec 2026 09:09:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22V-00000006o9q-0UM5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:08:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D382745442;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8631F0156A;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=toDvj/GY0GQr/crsnN+6p5fIx60LnscmkxoeISq2lJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VUAbXbNqCx6//mrF1Bj8G9B55JCP716+BawU33Nk8gtZD2yfFNJekSeHslnZY2jtr
	 /t6mAhHtcTic2RhriEjY8DCwPC7Dka7swo8aYxEuqKLUhJ/pRVeZNXcqkh7bPS2tW/
	 z2m0DN/GedSFeL4V+j5MlHKeQGI2OmNeTyNvSu2adz15zADUoXhWYtpqmf6r8zUEgR
	 1DPZ0FEK17n/FZJd4Djm1wHqNEH4y8WVHFcSYL7RwtllUJXZMwJUsfIKucaLGh0xnU
	 EQEM/zwzDHtUH8BsZ624xYdoqdM9omUzmPak/gm13Rv7lb6gldLVjL+rEzexTcoUi/
	 6UmRTCM70OtBg==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Takashi Iwai <tiwai@suse.com>, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sound@vger.kernel.org, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Olivier Moysan <olivier.moysan@foss.st.com>, linux-kernel@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] ASoC: stm32: i2s: register mclk after the regmap
Message-ID: <20261214-enchanted-electric-robin-f41e36@quoll>
References: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 11:00:03 +0800, Yuanfu Xie wrote:
> stm32_i2s_parse_dt() registers the master clock provider as soon as the
> device tree node has a #clock-cells property:
> 
>   /* Register mclk provider if requested */
>   if (of_property_present(np, "#clock-cells")) {
>       ret = stm32_i2s_add_mclk_provider(i2s);
>       if (ret < 0)
>           return ret;
>   }
> 
> stm32_i2s_add_mclk_provider() calls devm_clk_hw_register() and then
> devm_of_clk_add_hw_provider(), which links the provider into the global
> of_clk_providers list under of_clk_mutex and returns with that lock
> released. From that point on any clock consumer can look the mclk up and
> enable it. i2s->regmap is only assigned later in stm32_i2s_probe() by
> devm_regmap_init_mmio_clk(), and stm32_i2s_data comes from a zeroing
> allocator, so regmap is NULL while the provider is already visible.
> 
> stm32_i2smclk_enable() and stm32_i2smclk_disable() use i2s->regmap
> directly:
> 
>   return regmap_update_bits(i2s->regmap, STM32_I2S_CGFR_REG,
>                             I2S_CGFR_MCKOE, I2S_CGFR_MCKOE);
> 
> A consumer that calls clk_prepare_enable() on the mclk before probe
> reaches the regmap assignment therefore dereferences a NULL regmap in
> regmap_update_bits_base(). The trace below is from a 7.4-rc6 KASAN test
> kernel with the unmodified driver module; a test module held probe at the
> provider registration for 1.5 s and a kernel thread called
> clk_prepare_enable() on the mclk in that window, as a device tree
> consumer would:
> 
>   BUG: KASAN: null-ptr-deref in regmap_update_bits_base+0x45/0xf0
>   Read of size 8 at addr 0000000000000090 by task repro/86
>   Call Trace:
>   <TASK>
>   regmap_update_bits_base+0x45/0xf0
>   stm32_i2smclk_enable+0x43/0x50 [snd_soc_stm32_i2s]
>   clk_core_enable+0x110/0x340
>   clk_enable+0x30/0x50
>   </TASK>
>   BUG: kernel NULL pointer dereference, address: 0000000000000090
> 
> 0x90 is the offset of lock in struct regmap. The consumer runs on another
> CPU, and probe holds only the per-device device_lock() while the clock
> core takes its own prepare_lock and enable_lock, so nothing serializes
> the two.
> 
> Move the provider registration out of stm32_i2s_parse_dt() to the point in
> stm32_i2s_probe() right after devm_regmap_init_mmio_clk() has succeeded,
> so the mclk never becomes visible to consumers before the regmap it needs
> exists. The registration is still devres managed: a failure there returns
> before probe registers anything else, and the resources taken so far are
> released by devres as before.
> 
> Fixes: 8a262e614ef8 ("ASoC: stm32: i2s: add master clock provider")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  sound/soc/stm/stm32_i2s.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a 7.4-rc6 KASAN + lockdep kernel, with the
> stm32_i2s module built from unmodified v7.3 source: a test module
> registered a platform device whose node has #clock-cells, held probe at
> devm_of_clk_add_hw_provider() for 1.5 s with a kretprobe, and called
> clk_prepare_enable() on the mclk from a kernel thread on the other CPU in
> that window. The report above appeared in 4/4 runs; with the same change
> applied to the v7.3 source the test gave no report in 2/2 runs and
> clk_prepare_enable() returned 0.
> The patched module built with no new warnings and checkpatch --strict is
> clean. On master b3b75d4f18c4 only git am and checkpatch were run, not a
> build or a boot: the hunk context was adjusted there because 1b207c85551f
> moved the IRQ request out of stm32_i2s_parse_dt(). The 0x90 in the trace
> is the offset of lock in struct regmap in that kernel's layout; it moves
> with the config, for example with DEBUG_LOCK_ALLOC.
> A reproducer is available privately on request.
> 
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





