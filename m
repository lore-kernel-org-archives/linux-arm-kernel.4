Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DAA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xNp6uXom;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKM1UEwf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kX8Q/fKpT2zfVhN2mPPNJWj7Az+0fpx5Vj8GmbwCc5M=; b=xNp6uXomTm7R39
	5Mbx4vUUfpJiIQP9r5PF0XXGOvhunsxshZ6K0fh+l8VbXkUO9oArJQPqPAzijEa8TiBJHMdIxt2TP
	mRn3XsyApetiI/+wpvO+QIOFihacwo+KlUgIpqdQSTI06VJ+xoO7xRa5sW1EneWOrfWS8lawWKnbY
	jty1GpxgDt7Jgbvnj/+YLWyneXpuue+cBPrWezmfSsFOKmHjXEShGCndtdFeBDJ6do5MMsEczofSd
	vQa4OYLQBygRP8WMENGc8bb/9gc3wHZLiPdj1bJjWj8pRYgwudk7yq4ZamzcVWaGOiEzE/+kc+ZyR
	uHZPjrzHH83M1aQSj3qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCtP-00000008taL-3Rl5;
	Mon, 14 Dec 2026 20:43:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCtC-00000008tRj-2Hbp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:43:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFF1D44154;
	Mon, 14 Dec 2026 20:43:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CCB91F01808;
	Mon, 14 Dec 2026 20:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280997;
	bh=kX8Q/fKpT2zfVhN2mPPNJWj7Az+0fpx5Vj8GmbwCc5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKM1UEwfT5LxY44uWJivH+FOnGi1u8Ra3+I6Tk4oW/8u5FaBPYCeT54q2wYb9IeBe
	 FGw9TMbCm4VF/orhnLAwJRoOIxbTW0FAFmOH1FBXOJKj05+seJAh9DoAIbF7dmU9yq
	 7JrNQnsVJF0E9jyE+n7U2EogMGmcSERGdpwKCeY+itldj+lTjrydArZa4OxlHaMjxw
	 66f4ZoK09gEKkf3L2G9Ml/DMy+uBSM9zDDHMY9b5Ttmd+AX1lCP5F5SN/h8FHQvhSz
	 5qhmX4VRSiyqemWbV2OzSYmxDdbjQDxxAKj8LKj1tfU1iNc/GdR81S6kC699uYZQWd
	 P+PpzpBH437xg==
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
Subject: Re: [PATCH v4 12/14] gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:43:11 -0500
Message-ID: <20261214204312.368866-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-13-mwalle@kernel.org>
References: <20261214093925.367529-13-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=R5WaHihm/uptKLBJwZbi+sAqaqrJbvk9XA3+O3hmNb4=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKIRdYnsw9c/pJxnfDvvop06w5j636yf3+8p6dDnPTK n2mfJN27ShlYRDjYpAVU2TpNT9798ElVY0fL+Zvg5nDygQyhIGLUwAmMt2e4Z/O5ryq+B61vTnf k790NU1651+8t8nv17NSueMH9tjETRdnZJh7MaWzR+X42QxWx22feVY3rdJtqTs3o2fNNsU6MT+ +T/wA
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

On Mon, Dec 14, 2026 at 10:39:20AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>

