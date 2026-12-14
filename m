Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FEA606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDgR3rQa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1+duF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5bRCsxFhFPoQaltx44VFQr8cAycJOtVy6rJfLo9dnuA=; b=EDgR3rQaDg4ZLS
	3YSXUFzGiLZu2PQEa8SkpSeitklWsuVGnqznCw62n1uIMyx/M7RSbLGKJKSHo+Ng5vbHkRKvyqi2e
	1cqvIV3iYR4jvewK+tV7+i1Z7qwusGy06V+c/4lHMJ9F5zd+XsjTH8iUe06Kd3rWggwWylxIkX0Id
	6gbjg5eQCJmsUNHmycGl/1gvj0uIWbHbVzpxKZTdGXZNKd91CYLPaZI5mKTWMNcnedEre1tMtpD+Z
	IJgt5Q8CNBWggvAnnoc2rLdbNFnd+EyeUcc9idyBeIK6nhwxJuk6lsTIlqxyPT/AUEB+flW3Ak1CO
	DftkxgjqEHlpUjhfwykw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCvQ-00000008u3T-2fzE;
	Mon, 14 Dec 2026 20:45:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCvP-00000008u3E-0zhB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:45:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8EF47451D7;
	Mon, 14 Dec 2026 20:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5CAF1F00936;
	Mon, 14 Dec 2026 20:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281134;
	bh=5bRCsxFhFPoQaltx44VFQr8cAycJOtVy6rJfLo9dnuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YX1+duF2Pe5R8gMDDjabHmC5W4hNfUa61RCkHOIZ9VO/KZUlf4LYLrC2UVEMZMCNj
	 A0WSg64mXo7b/Azzr04GM1rAMR/3R8OcU/DOUF5nIW3ONMMyokln0I03EDx/J1FNrR
	 t29klYNliH7vaWtqML4a6ooh2DmtklfZLIxeFHYqzE0uxfpV4TpkJH6LfVtbmQvzCk
	 wbktgRa/ShGtfrrjluNfZxmq/7XuFyV4hHnn+HpSQ23shDiKs3dLrZjkRaqfpPL1Nf
	 Gtcy/aCkx3YBohwp7ilxx0Rgi1bUkhPiBGsjmY/0fHcwsOhTimEOjGh13RQBiBxobf
	 giZ7dN8rTK8Vg==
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
Subject: Re: [PATCH v4 13/14] gpio: i8255: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:45:28 -0500
Message-ID: <20261214204529.369050-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-14-mwalle@kernel.org>
References: <20261214093925.367529-14-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=2KmBkj7jsTKYkud8wNGjX/AANcYM6sqNGgt1O8Atrl4=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKobFfpso+XdSz6tdxWfu7S5K3KG3Ny5zU/cNqvVv30 psbGXvZO0pZGMS4GGTFFFl6zc/efXBJVePHi/nbYOawMoEMYeDiFICJ3J/CyHBJ1LdFsT7h15sf l9Zyy20705C5Y8vq/ylLeo3S2uf9vmrDyNDffeyxgdSj0mqnDYv3X31aezbjX+udn1FGL3Mmlbt dFuMHAA==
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

On Mon, Dec 14, 2026 at 10:39:21AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>

