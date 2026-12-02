Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E50606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Znh7cayh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU1gIK7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qUGyWp5o9A2X20xxzA/KCC2OT3fw06RvuaAijO4tv/4=; b=Znh7cayhO/hl6xSOdubh27mFES
	9+98YbVC/Xqd6aaGRJGGN7l3tVd4pL2U3HAqaWpPm5O669y2scrWFqsg0YA+s4S7D3J8oq6bvTL80
	GV9PGhbBqmEEth4WWq3b2OUBppRoTbEKxvmauO6mYr7ZNBHGd1GnfF/77PadVT8A91dqQkCYv8yO8
	PjOXfaJoimGcGB0bi/z6nxHmUFeuFe+pAUJd/2X9hydO/5bq4s3KlT8S1mDnIYfEfUroE79j8kJH8
	w03Qie174cGkAA3HGQp6cvEbmoSiKoC4YqdY+EzoYH4OEWIuif2++7tTU/k0N1VwYvXD/g19TwabT
	x1kdRdnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYki5-0000000BdcQ-0sGJ;
	Wed, 02 Dec 2026 13:49:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYki3-0000000BdaS-2yO4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:49:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C81B62800;
	Wed,  2 Dec 2026 13:49:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EE01F00899;
	Wed,  2 Dec 2026 13:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219362;
	bh=qUGyWp5o9A2X20xxzA/KCC2OT3fw06RvuaAijO4tv/4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VU1gIK7fl+EyRjoGY8HQvfyW6cqZxBFJ/BedBOJ12rMbpikEqjqmOX4AuY/1KtOGa
	 /zsAKHTmlRJfYzR6vLv0Ik1JzaGXc8NaYd6ZyDHIVLjQJVHxniTY2CRTnK0oGoOmGU
	 IKjAlUpsZudYQZ5VCKKqZuBkDue1O7nnYtH371XYty5bJuR5yPg+WYCrXDrxW9sLLm
	 jVpGpX7TzMO3QXssvIHbcFKPzHznZ5BXT9G+e0J6D4P0qoCvRRZQta7PYh5DLRHgmy
	 sdSA4JfzqSDK4HE02cMwmFbjvza+XGxvs1FisQeVFnOJMAJ90CfqzutyekBCw5kJr2
	 MtoTX8e/habpg==
Date: Wed, 2 Dec 2026 14:49:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>, Sarannya S <sarannya.s@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Richard Acayan <mailingradian@gmail.com>, 
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>, 
	=?utf-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>, Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>, 
	Ishu Brar <patches@brar.si>, Jason Pettit <jason.pettit@oss.qualcomm.com>, 
	Kaipeng Zeng <kaipeng94@gmail.com>, Kenneth Kabogo <kennethkabogo2@gmail.com>, 
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, Pan Chuang <panchuang@vivo.com>, 
	Tony Truong <tony.truong@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm driver updates for v7.5
Message-ID: <20261202-prudent-strong-mastodon-1be24a@quoll>
References: <20261126202454.12588-1-andersson@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126202454.12588-1-andersson@kernel.org>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 09:24:52PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5
> 
> for you to fetch changes up to 5389b53f69b93a8c642c81ee08ad6654a6ed10a2:
> 
>   firmware: qcom: Allow QSEECOM on ASUS Ascent QN10 (2026-11-16 19:46:05 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm driver updates for v7.5
> 
> Add protection domain mappings for Shikra and SM6125, CPU frequency
> support for QCF3211 and IPQ5211, and SoC IDs for the IPQ5210 family.
> Add IPQ9650 LLCC and SM7250 UBWC configurations, and match the PMIC
> charger log on SoCCP.
> 
> Allow QSEECOM on the ASUS Ascent QN10, Acer Swift Go Pro AI, HP
> OmniBook Ultra 14-kg0xxx, Surface Laptop 8th Edition and Mahua QCB.
> 
> Fix SMP2P bounds checks and IRQ domain removal, APR packet validation
> and GPR port lifetime, and PMIC GLINK altmode work item lifetime. Fix
> command DB probe ordering, an MDT segment name overflow and PAS-TEE
> resource table handling. Validate SMEM private entries and skip
> unsupported multi-remote-host partitions.
> 
> Avoid clobbering SPM control registers and correct the SDM660 silver
> L2 AVS value. Make PAS metadata retention explicit and streamline GENI
> transfer mode selection.
> 
> Describe the ASUS Zenbook A14 and A16 embedded controllers, add the
> SDM670 AOSS compatible, and allow sleepstate entries in the SMP2P
> binding.
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof


