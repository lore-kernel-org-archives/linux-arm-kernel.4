Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 23:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fWBJH0xK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRCskj76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wgqM+sxjDKYlhKoUMrnDmfdN/7vrIwKWi0GVeD+47vI=; b=fWBJH0xKUswXIs
	psVKwkcwlDK0tr84Iy8U8kuMeeN7kObOZtKBNd16+bfq+rShUdlL4q7/QFS2R85cbRbGn6rUPwHpq
	uCtG60YyWDNnTlHy3MOvWYSLCxoG8eDTQeAEvMD81rKWsuKseCkrO/WP7Yqi5kA2ZTfwlSFiwlDRs
	Fr5CSOVJofvNpw++vqZv81LCc8GYkA6gTikxk0t3VhYtyxcPf1nf8z3122HYQsO+38PgT5qpEsf85
	G3NByVuGva0aFYFtZtPv+ao4R4LLz2scEG18E8G24ixcnRa2IcuvX0ywJiu6B/qmusYuWZCHwe/VK
	d9lxhoUd6xJn0j2kU24A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbYD-00000000Lbp-0sJx;
	Sat, 26 Dec 2026 23:51:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhbYB-00000000Lbj-3sPl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 23:51:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ACF76601D6;
	Sat, 26 Dec 2026 23:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3055A1F000D9;
	Sat, 26 Dec 2026 23:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329106;
	bh=wgqM+sxjDKYlhKoUMrnDmfdN/7vrIwKWi0GVeD+47vI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nRCskj76s/LegwwJKdCfU7t+TRbEdJ1xE+EdfX/oNwfhNm/T8HL+DDgdVwLTpm0OW
	 o0ltMlTKWxpi4rZjKufxsEP0YXAQV2YKD+pvlmMgJSIIcZ8dtkPmvfAFQ5WLBf2S2E
	 9ZJu9UOf//VoECkFdo0C6yy/yRv0AckpGiyA63Or1YroJullWu+sdpDATh8btWAFal
	 p0GGdx2B/yJniWgOAqwTMMYoKZ/1SLgeNdW82p4xTgXo01l20G5gRJvQ1+v/zakNjU
	 UfwJeR/lDjHokLftUCAFofqU76kI/f+TlUHGZocqW7nKQL9HeguzPDnDChJAJR0ICo
	 DGCHRH1tHDjag==
Date: Sat, 26 Dec 2026 15:51:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: netdev@vger.kernel.org, horms@kernel.org, MD Danish Anwar
 <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net v2 0/2] net: ti: icssg-prueth: fix node and fixed
 PHY leaks
Message-ID: <20261226155145.55b1e4b7@kernel.org>
In-Reply-To: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
References: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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

On Fri, 18 Dec 2026 12:27:38 +0800 Yuwei Chen wrote:
> Split the device node reference fix and the fixed PHY unregister,
> as requested.
> 
> v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/

Your submission isn't threaded correctly. The patches should be in
reply to the cover letter. Please repost.

