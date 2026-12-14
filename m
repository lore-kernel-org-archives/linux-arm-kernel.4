Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211F1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fzngSyOA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0+qN/Dn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mpW/HkB/wF5nkOyGi/kAPY/cMxSq7g3EQTAdRjW6yk0=; b=fzngSyOAtv4/zrHXqTKpvTg4vH
	Ha5Up0hP7P3/1uB8+mQF8lPwGqWUXP93/JK29wRYuMqEuY7t5clZBoJa31gm7dTwIugOjqMpWvbE/
	eaKY/eqxUi0vd64LhKtccK43DMTM4+Cuo/p3duI3ZvCuDcHxAd5zIpaq0VDv1qZDpP6fD5ZiZGeoe
	Am0U3SspYDIdA4AyMDXG13Cz0TADimbyjWDr1bdOhNGCA6MqQOlhCN5/BWGYVk6tG+DbHMOg47Kwd
	9w3gJLDeIc9rHA2v1FxicSy8D4wtsQpDDogGIZh9ttBDtLiCMddxTbhzHclb4w6Z3uJwFTZeyzHN+
	TKScsq/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3pZ-00000007FHl-2UNW;
	Mon, 14 Dec 2026 11:02:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3pY-00000007FHc-3w5m;
	Mon, 14 Dec 2026 11:02:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7173140489;
	Mon, 14 Dec 2026 11:02:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90A71F00936;
	Mon, 14 Dec 2026 11:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246176;
	bh=mpW/HkB/wF5nkOyGi/kAPY/cMxSq7g3EQTAdRjW6yk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b0+qN/DnvR3+S6O1eEFZA6UOWIcm9NwaJUix0EmY3kOfLqeiUI+twLCueQITrD6A+
	 laFXgf2ROLwdKz603SwS1fJ/7Cjmh6geoKR6eyAvxzBEXNu0Brci2T2mzNSp6D9og5
	 s7cHw1PrDw0PcUnIETV+Ej7vHDsI2MfEY4PJC6kJGCAvInLifjS0ZJ4kupuWAQpAvb
	 rzpFDoTK12C5s0ukheX8Uh4zG3JbwnlbJON683jti73hYe2pxKjnBa+hi1uoP1NMgu
	 1TUfDCYcd9FgfrXDPr5VjDyBJ96smOvj4sukkUkIf+5B8uhMGx0j7qTNKtGdh/Bdnm
	 UeUmpPhwRdzjg==
Date: Mon, 14 Dec 2026 12:02:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT,PULL,2/2] MediaTek SoC driver updates for v7.5
Message-ID: <20261214-emotional-gainful-buffalo-0fc0c1@quoll>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
 <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:09:46AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-soc-for-v7.5
> 
> for you to fetch changes up to 51dba4c52a1f7c242e9ce73187ec69254171d77f:
> 
>   mailbox: mtk-cmdq: add mt6572 support (2026-11-17 15:26:32 +0100)

Thanks, applied

Best regards,
Krzysztof


