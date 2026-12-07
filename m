Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3FA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=urFfUDCC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOXe354P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BgqtSrCUCeBSZz913TQl+UtZ68tlYT8g7HH6qxxww14=; b=urFfUDCCXJXYMU
	0mzdXF2sLc4PSSC5Y4OcwnlihswXQzwaDgeKAIP3cR24dO6GzRRiPdB9YQu/6AQi6w5EweCK8OPBT
	Fc3jCwlWovfytYC6RUhA7ZczJosjD6RRjYLGmEj8g4yjbCM61ODUioE4+lSghEzfbTL8yZoxZ10PN
	4bpMA3WbSUSO0hDC1ZdAd7kgHxew0Av7Sm4XMnlgzIjcTdk0eGu0nu54eX5HpYDMrunAJw1PIm+sE
	u7WoPs4L16HA1dBKyudjbKfxz3ZDwJioBlBikwJ6PdLdEn5ATi6WqnzVorciayZT4+YD9qOOOAmoX
	4SsZx1ihZF1EftBPiDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahm5-00000007i4y-2AxI;
	Mon, 07 Dec 2026 23:05:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahm4-00000007i4n-0oFJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:05:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1D5B407EC;
	Mon,  7 Dec 2026 23:05:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7593E1F00936;
	Mon,  7 Dec 2026 23:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684735;
	bh=BgqtSrCUCeBSZz913TQl+UtZ68tlYT8g7HH6qxxww14=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SOXe354PQGhjrNxGuy+A67rH+JgUAqmxFcvkZrHNsNXZGMELY0qvSIJ4YbF9Z4Xd5
	 ryb1db/EikL3K8bntpgmwZwzsPyVakPYrlCEEuH7FFXJqTY9uu2XyJxya/BJglMnKC
	 +1xfffsFm2oj6YT/S76VHDGxx9l4goDpTHGLDlWU3/BlP5Zqe3hLyCFrFDwOMoRsHq
	 j7N9u2PZHIy8MnLkHQWvf27ircnHplJ0/3X2B0ufPuDz9v4QwN/cU2pp9DuMOJcj/E
	 JYdbFR/ORrrLdX1Fah7qIL0sIDyYSs112oMihAggvITeiUKxVDX5haZtzgibi4pRFM
	 xitHH20FydGOg==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: linux-clk@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
References: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
Subject: Re: [PATCH v2 0/2] clk: stm32mp13: remove LSE from the RNG1 kernel
 clock sources
Message-Id: <179668461323.43109.1027195831906972830.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:03:33 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=924; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=9o/1wQR7cDi9qkfiDFVyeELlEyW3YW0nD3ydkmmUlt0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFrXcJ7nnxbFO+sPrOV4e2/BS4umKO5IIm41LFE4tkP
 xQ0TPrs3FHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBESuYy/PeY9yihbsolj1Du
 592OF+8Ihz2d6HR7klqB11xHPhb79A8M/5Rb0i+oak6R+nu6ZClD40TDuZp3J89cklda9muZJLO
 1NhcA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 16:54:23 +0100, Gabriel Fernandez wrote:
> clk: stm32mp13: remove LSE from the RNG1 kernel clock sources
> 
> On STM32MP13 silicon cut 1.1, the value 0b10 of the RNG1SRC field of
> RCC_RNG1CKSELR is reserved: LSE can no longer be selected as the RNG1
> kernel clock source.
> 
> The clock framework assumes that the parent index is the value of the
> mux selector field, so the LSE entry can't simply be dropped from the
> parent list: ck_lsi, which is encoded as 0b11, would then end up at
> index 2 and the driver would write the reserved value 0b10 to select it.
> 
> [...]

Applied, thanks!

[1/2] clk: stm32: add support for a parent table in the muxes
      https://git.kernel.org/clk/linux/c/5177cda2f6d0
[2/2] clk: stm32mp13: remove LSE from the RNG1 clock sources
      https://git.kernel.org/clk/linux/c/5557be0d824e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


