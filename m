Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE95606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCDbJigf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG6kOQie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0ZrhsiUNlnLj6Ai/1oecpuSLi3uFsbOvbgOvpfxWQJA=; b=BCDbJigfb6nvGvWLQTlwLX4GiG
	pmrlSX6IWzbJeVIEOMkrT5rrk34PuTasbPYtiwbmZ6OeGDzqlZlevcSlExNmJofDMtnUiO07EsRDe
	f9YzNA9p5VosZr4VNkQEdp/lYXQ0Oh5kOgXxFeDqzK2TwXvHnIIlyClBp++NO9YPnF/dMJiN6+k1w
	vqxCR6wj0X6roSb3FKIZR8f6uAzV5xU3IzTnczmEB9jfgXzYNK383BZMQUZ1keT+H9v+ORwDudlRv
	NhJxL7kpDO+gxYRtZFIhk7GJ74bBGnvW/chYiO7fM/CSdBghTlxlZgaZLn0zqeRbnGvKUYbRogXI5
	MPmPPTiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3mG-00000007Egb-41vB;
	Mon, 14 Dec 2026 10:59:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3mE-00000007Eg0-2ZlU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:59:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0EB962086;
	Mon, 14 Dec 2026 10:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBAA1F01564;
	Mon, 14 Dec 2026 10:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245969;
	bh=0ZrhsiUNlnLj6Ai/1oecpuSLi3uFsbOvbgOvpfxWQJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aG6kOQie9h9vS4KaBZacxDS66yKG8me1VRXzPIQ5kuVbCSaCAgr2wouY61crzBYdP
	 VM4/ABh+K+gpSQ+HvBBqIkkeGQYxumfNx2cQDGLNgAnlXfVGfPO0Gt8H/iHb4ztMmI
	 knX/aBuZ8ngmw8h7CYo1fKs6DN+t0pz1fdD2mBsCBlaYPHUmbKmGqrfDOOb+/sYsfp
	 rz6qP0IydvtG5EsW225bssGubxAMg/3YN5jS6lNrf1WfgrIoJGgNjLxulxBCph2lFH
	 cKoijyaF3P4dw0dRyw5mhZXp9sZ/dCaeWf8iPisV1HAipPGIsps3J0RXh6IZpqqBTM
	 PRm0akpBIbFPg==
Date: Mon, 14 Dec 2026 11:59:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: nobuhiro.iwamatsu.x90@mail.toshiba
Cc: soc@kernel.org, yuji.ishikawa.x51@mail.toshiba, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [GIT PULL] Visconti5 SoC Changes for v7.5
Message-ID: <20261214-tidy-seahorse-of-acceptance-b5afff@quoll>
References: <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:21:34AM +0000, nobuhiro.iwamatsu.x90@mail.toshiba wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.git tags/visconti-soc-7.5
> 
> for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:
> 
>   MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan (2026-12-01 13:59:38 +0900)
> 


Thanks, applied.

Best regards,
Krzysztof


