Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04967606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1T5ZqUH8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bipHGv1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=47Wl+PhIR9IdnsGX/u67nUI6t8ehqQovmBrRDNyjCJA=; b=1T5ZqUH8+vmrIPfwS2ossADPwq
	orXzOcPfULKJAKMsVqL/yg0kDXICcXYq8hsB51k0GAt6KksHsPnRx4nlj6iHRqHQNLOq1oD5YedP6
	wKPtsUR2I0J1TUMdcxvVUblwLa7tqz03OzHT7XZCBBU40+HUrqAnX/dW52194sBxz1SXwXHYEmdak
	Xxu+akL54AvLP3EFDzxWfIS+dK8lTHNMtV9NzrXw9qBojms0HviP9OR9pXMgqV2JiWYQ9uDAtKlyh
	BZz3aUWlKFNhq2AvPqVS4EoP4Tm3g5W/EI1g+SlN3gKkXQx02M8heJ2jXxm/qAzrLv2KuVx8ewCDO
	vG0ZjGzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3xC-00000005E0d-1noO;
	Mon, 30 Nov 2026 16:10:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3x9-00000005DzY-0dLY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:10:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FA7C60574;
	Mon, 30 Nov 2026 16:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902311F000C1;
	Mon, 30 Nov 2026 16:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055005;
	bh=47Wl+PhIR9IdnsGX/u67nUI6t8ehqQovmBrRDNyjCJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bipHGv1SE6rxPpk75hL8qcPfiVZy7N2LK0N1zcJNbSYtLJv4ZHInXJwzVObicRM2n
	 Fil9pyfBDj9hW3SRLjTbR4JuOIrC937Okw4mK/+Hs3GlQsK90CrgUtfdxrcKkls/LK
	 u4O3kPt3ZwMu23QBdyNRGAj6cvZLko0mvrxFObbL4nx77tZ6Flb6DQk68HSL6p8WPC
	 bDdXOsk4zv2yizASpRxbvVI1iEjtu1W/X6zvF01HnFgxpdK1IeKrQanTTAOx2nb5a6
	 k89Zd5PxVaQbZKuSbmUCiDlCT9OZDnRnlOvpWlzDgF0/QkSzYVVLwLYRgHFit0J+ol
	 kvahBDhBDVoTA==
Date: Mon, 30 Nov 2026 11:10:03 -0500
From: Brian Masney <masneyb@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm clock fixes for v7.4
Message-ID: <aw2f2899fZRKVz1M@x1g10>
References: <20261126194442.8026-1-andersson@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126194442.8026-1-andersson@kernel.org>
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 08:44:41PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-fixes-for-7.4
> 
> for you to fetch changes up to 60521e4ff9e7f1b41758f387842d73667a7f0410:
> 
>   clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs (2026-11-07 18:13:36 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm clock fixes for v7.4
> 
> Fix Glymur GCC power domain handling for PCIe and USB.
> 
> - Use collapse voting for PCIe and PCIe PHY power domains shared with
>   other masters, including domains enabled by boot firmware.
> - Retain USB and USB PHY power domains to preserve configuration and
>   fix USB host controller resume from suspend.
> 
> ----------------------------------------------------------------
> Jagadeesh Kona (1):
>       clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs
> 
> Taniya Das (1):
>       clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs
> 
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Pulled into clk-fixes.

I'll send these to Linus today.

Brian

