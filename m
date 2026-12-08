Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4428B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H9+bAFX4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnI5aPxW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lQdhvOhGcq5KoObCkMRvNPHzWeu/Peh+P9eNywRUClI=; b=H9+bAFX4pl7IjpVlnlnJKOAj04
	rTkfTZeDZkLi+D2xfebeVCqz8TrHEfBzB5cV1Kyo8yJK3lZw9xe54DnTB4LUYD5zGSAzY5QqMbTkz
	3Yw8ojoF7ibbXvwr156WDQoE5opdrI2a0l5f27GATCD06KX7LcuZq/rg1sUv/o28S7Jg3SatYTniA
	6plqhQfkDADgLUXLxTZEl4uLElaSEBYlws8vAdKJo8ijJhrA9CTSCMycw/m67dzl8o2oQsrnA1TvD
	vDKdaxzLlHgJsbkVO0HvjKemjRlO1KjjvspVUVChT1ZIgpkatyZxKZLbZ+a2mRgwHKVuFxyB7EcID
	HLTdLjtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayd3-00000009ltb-0HkF;
	Tue, 08 Dec 2026 17:05:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaycy-00000009ltF-3RIs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:05:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C871B62729;
	Tue,  8 Dec 2026 17:05:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F338E1F0092B;
	Tue,  8 Dec 2026 17:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749519;
	bh=lQdhvOhGcq5KoObCkMRvNPHzWeu/Peh+P9eNywRUClI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MnI5aPxWqdlxROgHiToaEra5E85iljTsEK/YbdntVn7NnhOy1x7PYb2RYSah/xMoT
	 8yck4WI26FUEduVr4xGUtqfrEYwuWQDC1+TiyVMLdqE5vi7l1mdwAaBcCn52KAMPP/
	 nr7Zte8+rJhZ2nx1zh2ZX5A2V4plJkw9WN8WSwEFSHxKloLuVYtA/si3z3JuqcGlRU
	 5Uml8CaEZVmaZUMZRTRvNrJwfgCplrmvpL12qMH6WJXFyWXhWfNL+Dk96UKm9cTT9u
	 kyJRTRTBZKpICZLqkmfPoBu1lVCan808wwVpvSsiWep5+Z38q90SUJy57ElB/SuL7J
	 f91yR3XAMa0HQ==
Date: Tue, 8 Dec 2026 12:05:16 -0500
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Message-ID: <axg4zKJ1qttDkCp-@x1g10>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:53:35AM +0300, Fil Dunsky wrote:
> Would you prefer a first revision that exposes only the verified
> strap-selected outputs, with the three CCF gates deferred until their
> parents are known?

Yes please only post what is know right now. You can look at the clock
tree in debugfs and right now all of your clocks will be orphans.

Brian

