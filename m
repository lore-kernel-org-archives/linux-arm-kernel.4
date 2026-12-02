Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9285F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SE1FxPyN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIGpaYff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ce2T91yYmEZrqre7ItB7IxEY4nj4cwyc0jFuHKAzgZk=; b=SE1FxPyNV6NKrzUI8Fu3wNYiqF
	+47/Qps4jPiNX9utaeaX5X/9Bw/yxe3+IGTG0YRt4MIxhARKQ+MoUU2TviAzWehpca56qhVUVL2wd
	Tm+iJIy4zJv1BKE1hMU0iiuOhoN8zBYZEvhMiq0orAEXwDwFgadVx5fBNrp494TlceuCOGd3DpDV6
	gqWFSsdWiAqsvlYkcucZBjwUt6nw6FHYJRHXsIQshMInBTsPl0VUoWOcoXuRmicuL1lxiHNNYIc7H
	ugitRH5Ao8gLopt9WkhHofT/VxnzZboce8LEuC6divJbKwYl4+s2/rlZ/cuer8WCJcExf+WNBxh+M
	yhb99fsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkqv-0000000BfK0-1t2L;
	Wed, 02 Dec 2026 13:58:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkqu-0000000BfJu-0nvb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:58:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F85C62036;
	Wed,  2 Dec 2026 13:58:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2388B1F00896;
	Wed,  2 Dec 2026 13:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219911;
	bh=ce2T91yYmEZrqre7ItB7IxEY4nj4cwyc0jFuHKAzgZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PIGpaYff5oI8rldgYbhQAdcHnyCsxYZea/W3cbH/O0Jb7ojgbCFOuD2ohsb4wisSd
	 keVFyeHO7JIR4M6pL6uN0c1KsV4zCJzzngqZDruJZJHlboieIDLee7s5WDstioPky4
	 MmB7NroQiygM2sdTrTDqMUw4uLCaBpq/M5+V11aCVT1o0m0aQ1onGfuYxrBOR450IU
	 /DOXCCoZJt7LhRoyHXXX6NoSm7lcLpJCWVFaeIJTymhIWot4br3VLjtpW+Si5tW6LY
	 litTrlF2UCb/B2pA2tgauxhycy2dqB6FpYipC/JOPATt0qn0rXynG1nijy+tLsxoKN
	 2Jch+mM3Hk0vw==
Date: Wed, 2 Dec 2026 14:58:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Arpit Saini <arpit.saini@oss.qualcomm.com>, Luca Weiss <luca.weiss@fairphone.com>, 
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>, Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>, 
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm Arm64 defconfig updates for v7.5
Message-ID: <20261202-optimal-pastel-ringtail-facd8f@quoll>
References: <20261126204315.15005-1-andersson@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126204315.15005-1-andersson@kernel.org>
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

On Thu, Nov 26, 2026 at 09:43:14PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5
> 
> for you to fetch changes up to 1ff72de9902a955b8446bba2c56942028c1425ea:
> 
>   arm64: defconfig: Enable Novatek NT37705 panel (2026-11-16 17:44:40 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm Arm64 defconfig updates for v7.5
> 
> Enable the ILI7807S panel driver for Shikra CQM and CQS EVK boards and
> the NT37705 panel driver for Fairphone (Gen. 6).
> 
> Enable the PM4125 audio codec for Arduino Uno Q and Shikra boards, and
> the WSA885X amplifier driver for Shikra boards. Enable the Hawi LPASS
> LPI pinctrl driver for Hawi and Maili platforms.
> 
> Drop redundant Qualcomm SoC and interconnect entries covered by Kconfig
> defaults from the ARM and arm64 defconfigs.
> 

Thanks, applied

Best regards,
Krzysztof


