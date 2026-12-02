Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFCE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZAHBfqQz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgULqpyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=; b=ZAHBfqQzwm+7ECuyurFTggkZbe
	nvM21neWutScFZxGmYrQpIb2azkRyTahj0ZvJP1+3pn3Dlhwv1zQ4bzyMtfyaBcZaRTJhJ1/9/6C5
	U2cdQBeS+kG/9EppV27fAFJomSxBrvwzy9ktmxqPmpO0UiIl/Ih6voBU5F+KNWSQvMxmTDlVKgLGw
	G8as3ZPQZL2tSTCbxXn0hqvpfXolEi+gptb27LYXProbmuKL4aPLXobhnCEgUBeH9kzOaHd0voCUp
	zfPzHKdlsUN+fFtsPFkKTozv4LLPepRqJmBhcFw1TyCu6jOPOBFxg69s5Lpy/MvZ2rN60oVd/tt4Q
	r9RBBPXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknV-0000000BevX-3FwB;
	Wed, 02 Dec 2026 13:55:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknU-0000000Bev5-3fzv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:55:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2187F6133B;
	Wed,  2 Dec 2026 13:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2CD1F00924;
	Wed,  2 Dec 2026 13:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219699;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgULqpySmajbK06xx4AjVjhIuguuV4JkWRvFK4P54bf6ZoOFPq+4ghTpiQGxkfK0m
	 6RB/cDG1VuipTLyiIq5fv2Bg6Jh2rgOqchTONhijqZ+pt/J2REJ8qKY/IfFZBqYJfY
	 Xu3AC0WdIi/qdj/3SidvgAmZ9KNXoC9IyOmODNu0e7OzDPXx65Ve4K2qbHxZT+var1
	 BMpY+IZ2euSGOjceysa/UERDEQAauYZGSzQtbhe4bNJtPBAGCeuO8f2JwhxVHud/jJ
	 VT/XrRSZDTi6PFsKwM+9D0CHzr6+QFbPZTIYoSS3GdD/V5mtY8yRkHHEdcQD0LeYsb
	 Ck3C6uDgun5Rg==
Date: Wed, 2 Dec 2026 14:54:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Waqar Hameed <waqar.hameed@axis.com>, 
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm Arm32 DeviceTree updates for v7.5
Message-ID: <20261202-feathered-merry-camel-adcc2e@quoll>
References: <20261126203922.14074-1-andersson@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126203922.14074-1-andersson@kernel.org>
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

On Thu, Nov 26, 2026 at 09:39:21PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5
> 
> for you to fetch changes up to ae2005cea2e4f84692268e54199bb03f5c6f4558:
> 
>   arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm Arm32 DeviceTree updates for v7.5
> 
> Add initial DeviceTree support for the Qualcomm Kuno SoC and Kuno IDP,
> including the CPU, clocks, power domains, interconnect, pin controller,
> shared memory and UART console.
> 
> Clean up formatting across Qualcomm Arm32 SoC, board and PMIC DeviceTrees.
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof


