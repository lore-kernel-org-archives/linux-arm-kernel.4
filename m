Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D76B606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zsS69YTn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3vyZgLD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FFGg7EVbBGBzVmsmgnerbEiHUu6XZ0p3HUoYtNUhMKI=; b=zsS69YTnzQa+4x
	C7886h04vnunBQk1YouEzIfcDKj4ONX60sc1kS1x+ZmjTJypSae7T7uyzVPYevMWsSP0obRMHmHQ5
	CFcg7VL8ZN88WSldKnhIuKPi193ialIftlkcYhNMSARTm0g618OapzEklltgEGR82XhiFlzxJAB/q
	JgSg59wWOdkFjj29jimq73RXZZc+o2mEr6j0vIkjsXZQUgFhWcoYrIO7vhU//mbAUquJBU7j0lZRY
	PfB2wA5qLTlxgxFeQuMPbfG8GlTkzeMWcz+9eKgHkmWBYWHjpPdYEfJsr8mRFlg0K5VGfCfzNj3KI
	32tqziz2rlbe0kvm9eTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnl-00000008rd4-2aur;
	Mon, 14 Dec 2026 20:37:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnj-00000008rcm-3Xu2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:37:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EA0044D5B;
	Mon, 14 Dec 2026 20:37:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745521F00936;
	Mon, 14 Dec 2026 20:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280659;
	bh=FFGg7EVbBGBzVmsmgnerbEiHUu6XZ0p3HUoYtNUhMKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3vyZgLDBlMvQBT8AS5ZecS6l/ZtzDkiGlBLfC1xGVYJTkcPOjT0LbOn1KmbITeJC
	 IgTcoYVg6jJNPMFTg4mD2h5LT2U6oToprapdlnFiUgkRpsxCbggfTAf4oBbMFFe/ns
	 UlC2ELZrOXc22DpckNd88oideiGIDqcrZJjrP8NSkNvaOQVMrW6DN990OI0KNeobWa
	 yb7z7tltrY44v5deTp32sj5X8ztDbk+a41Q/b8KlIZWWaWVD8K6+zyw8P1g1GJoAdY
	 YqBnFbMxPkamQ+L+7umxq++CSkHDG5EYOxKP5TsY3lJ4FZYINVNulLUCJD/bIAkfYd
	 doRp47E7MQ4Bw==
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
Subject: Re: [PATCH v4 09/14] gpio: idio-16: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:37:32 -0500
Message-ID: <20261214203733.368441-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-10-mwalle@kernel.org>
References: <20261214093925.367529-10-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=ygvjKaOa0CCEWVjp2kc556yd9nqNIZ9QxAhC9l8Ief8=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKwQ1H58ZUm8fLezU1lb0QtvKLCeb6mrNId/dzlx3P5 iVL+3B0lLIwiHExyIopsvSan7374JKqxo8X87fBzGFlAhnCwMUpABOJtWT4px2dszp2wXyNCZIb uHXszezfFHiU3RQq6vt1rvvhXu6Kv4wMdydJ+tQv6t65yLtlqR0z64ljzV9Wzk1Xa/xakTAtscG OFQA=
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

On Mon, Dec 14, 2026 at 10:39:17AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>

