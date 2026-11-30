Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ABC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xz1IPKfT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBAJwgWo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L79MHChIfh/3AU8Mv31RE5HUu2ZaeZBErlKHhXDrKn4=; b=Xz1IPKfTTvqtSiERxdR9O7SdtR
	InmVgtQXX+aIj1T5N/ey0HRb+ersrgrLW3Cup7yx4faHjOXkcvOUum7Y8XrkvNVO3ExE/DOtgHzHT
	muMG3HjoSyewDImqx9OBrKUTI1ZTZeJ2eYUYke/h+ovFs+0QlTtPqoUJGeQrnNIPVhW8ArFGgLhAs
	kJwXoNPR5Ps3dE6f3UhZJ3EZj2Fp/D+ilvhydXDWQEdA877gHZ5aSCyOMC3ByXdzFPwGTOJMrUUcs
	EV3gNjL0ZRUYu5cGp0VwD0R0Bhtmv7tbNrDDhOA8ZAluafYd60/KAPyyeS8BoB/NsFQjYesIiPO7u
	yIY++EZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsg-00000002vTt-3x2R;
	Mon, 30 Nov 2026 02:12:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAh-2BeG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3505D44973;
	Mon, 30 Nov 2026 02:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435731F00929;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004713;
	bh=L79MHChIfh/3AU8Mv31RE5HUu2ZaeZBErlKHhXDrKn4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WBAJwgWomFCiKd0o3V2eCA3B3Gc3O0U6kwPMBHDIJO7I3PTSqxCzp5S2VPWoMCHhk
	 h+msJm/varyGRBqFq4nfQdPsP7LDscXzIRGdA6d0wnl8L11rnItGp3Utyi0p9xsW2L
	 tMtVkzXhNgzMRGR+H0OZgMsGqMph/odDGkhMiSZS3QAJ6cFMvszEFHyOK6YbT9xoCo
	 V2U/TlWtVUgTaWCxEGdkgIj6aMrjmOojz5xFGmWDMnViNG/5uRdaoGhhe/voc6tWvU
	 NXSmJS9qYH9ZaFYSm4GvrM0+QJ4mGUI2+4V3sROkR3tK1DGB4ygY/wUcVsFdabD0fY
	 rJCBZy4X29ELw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>, Abel Vesa <abelvesa@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-arm-kernel@lists.infradead.org, 
	Peng Fan <peng.fan@nxp.com>, linux-clk@vger.kernel.org, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Brian Masney <bmasney+clk@redhat.com>, imx@lists.linux.dev, 
	Stephen Boyd <sboyd@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH] clk: imx: Check the i.MX51 IIM clock before reading the
 revision
Message-ID: <20261130-degu-of-utter-courtesy-5a00a3@quoll>
References: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> During i.MX51 device-tree boot, mx51_clocks_init() enables the IIM
> clock to read the silicon revision. If IIM gate registration fails,
> clk_prepare() dereferences the error pointer and can fault during boot.
> If preparing or enabling a valid clock fails, the code still reads the
> IIM register and releases a clock reference it never acquired.
> 
> Check the clock handle and cache the revision only after a successful
> enable. Release the clock after the read. On clock failure, leave the
> revision unknown and continue CCM and UART initialization. Make the late
> NEON fixup use the cached revision and disable NEON when the revision
> is unknown.
> 
> Verification included source and
> ARM object inspection, targeted ARM builds with CONFIG_NEON enabled
> and disabled, git diff --check, and checkpatch. Runtime and hardware
> reproduction were not performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  arch/arm/mach-imx/cpu-imx5.c | 41 ++++++++++++++++++++++++++----------
>  drivers/clk/imx/clk-imx5.c   |  3 +--
>  include/soc/imx/revision.h   |  3 +++
>  3 files changed, 34 insertions(+), 13 deletions(-)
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

Best regards,
Krzysztof





