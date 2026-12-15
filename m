Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B26606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UKAFhTTt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8K3Lcg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0VPaOXS4PymSBmWP0pqEQpI4s6z5pqb2pCvodAAhxFM=; b=UKAFhTTta5HfuCrdR4NXkIBy0z
	Gs6oRtAwSJ7JqOcMTPj1EpyQMGvYkTElUYNuSfJoyYfhorp2hLbqRGM3x/dp1LM6cvKZk0oLm4ayw
	fEqHfOeHlVzO24oiFcj+zG1h9xS1HZCCanZUt7KjRZ8sHUmoxuB8WNMl2FyZZkMDspr1yhbyHde7O
	bqc2q22SfqBE0PWOtXtCzV7TU/D/VpiqR5qmh4166MTt3wolSkn45q+QjAOORs8GcvIh1MzB5rTLY
	Svg3RiUaPqfo21mtKheEUhce1UEeO2F5Mz1zAbjqiUn9fc8SDfyR79iui18+qxehWFXmk7Kp7FW1v
	nEzh50gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRTd-0000000ASEl-0cii;
	Tue, 15 Dec 2026 12:17:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRTb-0000000ASDk-1Vhq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:17:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D12A61CA8;
	Tue, 15 Dec 2026 12:17:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7AA1F01564;
	Tue, 15 Dec 2026 12:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337070;
	bh=0VPaOXS4PymSBmWP0pqEQpI4s6z5pqb2pCvodAAhxFM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8K3Lcg774EQO/LYPKmFotQ87JVdJnAYfS+P+uCKnNN/Qpp1iF+ohcZ/9xZtvBI/Q
	 GOx9BaBlEAdyR6n+HniBQKlYvNaT2NEL2xnuy30wWdLR7B9H374ofWorm1KT6xTXle
	 xum2ByhKmcIiRI3Fxz6isrQYeAXNV2Uy+XVLZVrKQMgaUUqFowCrclUUeqUDEt92rC
	 W7t5dr9BC3R8tKt9TQTTR+liJNiuSFnHOihh7lGgadiI4Gn9T5uVz/jhGQ4g8CPI+0
	 3GK14cmbm8wIXhyC1QUOMRMYY191f+zp3iHrxt4Pif7cmI8r0aTpDsp3MKAj7pmeU3
	 Xmlm6AIpcZiBg==
Date: Tue, 15 Dec 2026 07:17:48 -0500
From: Brian Masney <masneyb@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>
Subject: Re: [GIT PULL] More Qualcomm clock updates for v7.5
Message-ID: <ayEv7E_1ctkVr9ED@x1g10>
References: <20261214222649.1458224-1-andersson@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214222649.1458224-1-andersson@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-24.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:26:48PM -0600, Bjorn Andersson wrote:
> 
> The following changes since commit 75fb3114613c6f05b3662deccd4b34746b958e67:
> 
>   clk: qcom: apss-ipq5424: fix 'ipa' typos (2026-12-09 13:11:01 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-for-7.5-2
> 
> for you to fetch changes up to ed1e900a76e022c96be0cbd9254bec998db1fdd3:
> 
>   clk: qcom: Add Global Clock Controller (GCC) driver for SM7250 (2026-12-13 21:41:42 -0600)
> 
> ----------------------------------------------------------------
> More Qualcomm clock updates for v7.5
> 
> Add the SM7250 Global Clock Controller and fix camera interconnect
> power collapse and display clock probe issues.
> 
> - Add the SM7250 Global Clock Controller driver and Device Tree
>   binding for clocks, resets, and power domains.
> - Keep the multimedia interconnect voted on while the TITAN_TOP
>   camera power domain is active on Eliza and SM8750. Prevent a stuck
>   power collapse from causing subsequent RPMh bandwidth requests to
>   time out.
> - Leave the MDP clock source unparked at probe on SM8550, SM8650,
>   and SAR2130P to avoid a spurious clock enable failure while the
>   display PLL is being reconfigured.
> 
> ----------------------------------------------------------------
> Sreeshankar K (2):
>       dt-bindings: clock: Add SM7250 global clock controller
>       clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> 
> Wenmeng Liu (2):
>       clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
>       clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
> 
> Yong Zhang (1):
>       clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
> 
>  .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
>  drivers/clk/qcom/Kconfig                           |   10 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/camcc-eliza.c                     |    6 +
>  drivers/clk/qcom/camcc-sm8750.c                    |    6 +
>  drivers/clk/qcom/dispcc-sm8550.c                   |    2 +-
>  drivers/clk/qcom/gcc-sm7250.c                      | 2277 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,sm7250-gcc.h        |  163 ++
>  8 files changed, 2473 insertions(+), 5 deletions(-)
>  create mode 100644 drivers/clk/qcom/gcc-sm7250.c
>  create mode 100644 include/dt-bindings/clock/qcom,sm7250-gcc.h

Merged into clk-next

Brian

