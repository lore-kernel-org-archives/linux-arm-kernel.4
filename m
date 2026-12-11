Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530A0606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPtcBkIe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=; b=uPtcBkIekfHOIx
	nzOMkG9hgr8KyewGOySF6UC0Akf774GyQXGVO27LFHenYvD0IiKadw9uT1wU0q6/o1RyGM7NhUOBu
	0CaOII1U+26EdJQsn4xVkNAZjTqCLLSzNxWlylyUaOfYnSAvriYZw9Dbh0/ZtMCaN8FWwCTvXpz17
	lw7NLa2z8/oZrqKznnu4ajfTax872twQ91LqGkuXBDGr6/Hz+t62J4+Tq+8dlvT/pfYbn77IVKLS4
	3AmrekImHTsgvWJ1DRlRV8XGezI6hKfU0boXXfTKrpXS94t2++Dh2WvXTbbw/2kHNPmeNu2F2C3w+
	czQki1Z7uLKM/8ROX/RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44Q-00000001Omv-1zGL;
	Fri, 11 Dec 2026 17:06:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44Q-00000001OmX-02Gr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:06:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55EE641FE4;
	Fri, 11 Dec 2026 17:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214261F01563;
	Fri, 11 Dec 2026 17:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008769;
	bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b5kgzbcw5dcrZjRiPUv/S69BdJCIYpHklIWwAzNHwTNv9zcXzpmAMPtC7zytEaNaq
	 11y4bTCiYNHB89I2mezlEkF+VqIA7TzkiPsZEZqrTY41LkhVIl6gWrBqVyhV6odHje
	 FtkzprznlId0Oy/eEnbg49VxhMp7N0v4K+B1cno1hRNmybsQQp9UpNkSD7b9KR3IiV
	 ivcWLkGs/JiaG7lki4K2XPRBHoAKBgyvsPDPdbwEVWxdYZchhbg5mOfoGI7Jo6oxS9
	 QCgQ0TSyzsiFiLMdwOBQb7LDZSPHvXv8J6FvxJL4rvG/THanN76/3UUBfTEWGPVZWP
	 3WX6BXBhhMXEw==
From: Brian Masney <masneyb@kernel.org>
To: ryan_chen@aspeedtech.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, joel@jms.id.au, andrew@codeconstruct.com.au, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: billy_tsai@aspeedtech.com, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider
 clocks
Message-Id: <179700875965.65042.14222443851235471593.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:05:59 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=822; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=ONVHHxWm0KPCuQhWW3TdT9kWTddZRZffTnJIcPSF8go=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJldKv4eZyT4n+WvPByPhWUpLLo6B0zlx3Rz03P/E/+X
 8C13NG5o5SFQYyLQVZMkWVJrlFBROoq23t3NFlg5rAygQxh4OIUgIl8UmRkeOaasDQ6yU7beZpX
 mfUz9omu8ksL+D6W7Fji9miBr+6bfob/IWcnrrSYdO3Mg9s5zy5svhol7D3r2s4ncpXvshqWye7
 4zQUA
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 21:08:18 +0800, Guangshuo Li wrote:
> clk: aspeed: Manage AST2700 gate and divider clocks
> 
> Add a managed table divider helper that accepts a parent clk_hw, then
> use it alongside managed gate registration in the AST2700 driver.
> 
> Changes in v2:
>   - Split the new helper out of the driver patch (Brian Masney).
>   - Align the macro arguments and continuation backslashes.
>   - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn
> 
> [...]

Applied, thanks!

[1/2] clk: Add devm_clk_hw_register_divider_table_parent_hw()
      https://git.kernel.org/clk/linux/c/15928d56d8b6
[2/2] clk: aspeed: Manage AST2700 gate and divider clocks
      https://git.kernel.org/clk/linux/c/b94df43f0455

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


