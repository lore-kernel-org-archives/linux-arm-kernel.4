Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77B6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dryV3I2C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZnc2fZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1O8TJbRNLC+ffxXjmPVeEGk7GjosuWGcmXbAL1emnto=; b=dryV3I2CqWXZe/
	9GQZIW0g1u4jZ1RMnLfvlZlZOGqSGZlPTTPUtk5QitMRIUNp6Sm1qZ+I6wWxsFM6dBVJAuN0gXlfA
	gK8txNNkFTtBVDGI1wqV5lIn3VJZ6gBMVzR1xtOGOxod3C2940oY/6L1HXRMAL/ofwe/jqIvCTH6m
	+0oXMCWD9Yy4apDBTmzztngnPs6CjO45b4VKmiH6bbdxC7KPRufJzZAPTw/GibKQVMfHwcSPshVof
	8Ctu601+Rox+w4MoHVGKcMpH20Gh2KvdgINaSSjy0Bhy0vE2pw8hfSGBvzARRUbEW+jQU83rD4Wj3
	PQYRAdluPFYskC+ROoNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCqm-00000008sys-3ZMg;
	Mon, 14 Dec 2026 20:40:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCql-00000008syh-0HW8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:40:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AA8961CD2;
	Mon, 14 Dec 2026 20:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749CB1F00936;
	Mon, 14 Dec 2026 20:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280846;
	bh=1O8TJbRNLC+ffxXjmPVeEGk7GjosuWGcmXbAL1emnto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZnc2fZVV20MEq347Zh0Vrg7nakfDOSWkKptWJIEUCkBik/DyCRjqBuMNT/lSqTNN
	 4fLNH3ndLrqqDd0avpNiDpuDkn7DqJzem5hraxBFSlafJGyvFhlPLxFVL4FeYM6D6J
	 dYuI5XN54UvDHMi0j0M88gGHjqD8/XhhPEAFx3vjU1xOk18VpFYq1GG7dkB+IEq8Oi
	 kw51S7fMR6YN33twrtRyDlpCbLsq/r7Zx3/9HbHf6El0av2WAdrs9gN6z1IbTFTKjr
	 ae/z6lqVoVVNY/47wdX8Pur92b8r4dZjwsFxGQMsxEs9y0pLBaOgC5/ee2dWPruYag
	 ez5+FMXRmD1nA==
From: William Breathitt Gray <wbg@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 11/14] gpio: ws16c48: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:40:39 -0500
Message-ID: <20261214204040.368699-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-12-mwalle@kernel.org>
References: <20261214093925.367529-12-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=8++sDA2IEqLg6JqLjmutHZyPHtwjkqS7Gvvx5S3LHdY=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKITZTD7dwCwr2z/t/2NR2wavcNWwfbsrn1hcv+v6UP 8BTKUO2o5SFQYyLQVZMkaXX/OzdB5dUNX68mL8NZg4rE8gQBi5OAZhIOSsjQ6NSGod2HJ91ZzXn nN78syLur1fMkLvVYy99MOPoWm+zAoa/onVV/pdmd3KVrZ9YV6Jq2zhJ+daEL+m5k9Yv6rA1mnG YAQA=
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:39:19AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>

