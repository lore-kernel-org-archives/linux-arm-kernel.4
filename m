Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECEA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2UWUHLa8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF3Qf/LF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xgouMeGcuzTI+5d2dksJorddexNOCp0gPBnCuAs8md0=; b=2UWUHLa8uzQnXrdAOA9Bqj9sDs
	CtSWinOgJ8rhg1gUrg5NppQ8fS8lzHxB/ukSMv/SzK4w1uiKcvGhOVCAESJzSj/Kpa/4kYLX/xdOo
	u4xi58YzJ5XtjMTdjtTIHAN9ec5iZH8Yw8AN8voEUctvFbtOvncxxmrOHo2pWF/NTOglaw+X8uMeA
	ph+tzhLA353Jx4Z4DDFTGByFxDrziZrGxrU8nuv+BlcwGVlDzBn+jc/VuBvB1LLYYNh8d9+4wjguz
	kQoD7Tra/fNvp0rogPRC+SBO42rwQfoj45Aii3lHKzjOhUieiaAREzogxJ3SlbDMbvCTTcnr4SLPc
	7BWcATDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJxB-0000000CVe0-3zmX;
	Wed, 09 Dec 2026 15:51:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJxA-0000000CVdY-3jVH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:51:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3790C61E39;
	Wed,  9 Dec 2026 15:51:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549CC1F00A13;
	Wed,  9 Dec 2026 15:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831494;
	bh=xgouMeGcuzTI+5d2dksJorddexNOCp0gPBnCuAs8md0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nF3Qf/LFW5LnAx5/uvDBJMdUOudBVrsdFgPugkw8xLyKPGBkLIHi2qGGq6hxserAO
	 7p8v3Tr7SWqI4fxjbwGN1LmpCmq9cxBoxA6/dd9m9YmbdgPNlG4bTZannU4159NRoY
	 6FNiKXHgmQiD065qJM2TdH3fPRK+GGRyZOu8MrQLFF9Nx5n+AlcRWKWIRCdKzBBduz
	 xcz9Z6PoXa3IP937EFgqLpBw2Sf9/t1VAQEWTb+zG997NffuGzcMyV305uaYNOAbDj
	 6wT5/ioiTeBuTXA0LjOIiWCjQwtKtNW9tZu2ssTsFzvgAHhigX4pS0pDYpWvLfO21K
	 nSqHBYqSlAukw==
Date: Wed, 9 Dec 2026 15:51:30 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD
 regulators
Message-ID: <20261209155130.GO12361@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
 <179683092204.84586.11895971374255634255.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683092204.84586.11895971374255634255.b4-ty@b4>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Wed, 02 Dec 2026 11:05:19 +0100, Linus Walleij wrote:
> > Remove the obsolete DB8500 PRCMU regulator drivers.
> > 
> > Drop the regulator build hooks and the db8500-prcmu-regulators MFD
> > cell now that EPODs are power domains.
> 
> Applied, thanks!
> 
> [1/1] mfd/regulator: db8500-prcmu: Remove EPOD regulators
>       commit: cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb

Sent for build testing.  I'll send out a PR once complete.

Note to self: ib-mfd-regulator-ux500-7.5

-- 
Lee Jones

