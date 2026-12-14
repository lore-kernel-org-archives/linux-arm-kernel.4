Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496D2606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rUoKBDgI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP23kkJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FfwDEugXmYeu3x208eRonVBG/grErtUfBTE/W9fVJZI=; b=rUoKBDgICd9N/O
	pMf3hizJ0ZbyQOCrPfnxAHgGq3fueIMPBJgSqe5ZgMSJER2a/9j529nxKpyxRCX0KEWj9nFiNkTbF
	ZcwXAVGfGIdkmQzhFvRbfgAZXYQs51dPgMrE60vDuj+fYmIuS+1klFAyqi09NGjCHbf1Uz5ohzfuj
	vOZaSMNjCBK4X/cZHML3esaKzz+XnLx6RWNB5h2bgBP2tgn7W7erXEoAsRfUMuFHxq1pB87norZTf
	+5MWHl16mNF0DUzz9bwp9FJrPcL1QaXXq8MBP6Dnay5vwGMasGxJxh4SqyOVCL+SdtuMqKSsMaLnB
	YcCqZoOK3GcXGYjN0kXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoy-00000008sVT-0zfA;
	Mon, 14 Dec 2026 20:38:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCot-00000008sU0-2B9G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:38:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F073061CCC;
	Mon, 14 Dec 2026 20:38:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6C11F00936;
	Mon, 14 Dec 2026 20:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280730;
	bh=FfwDEugXmYeu3x208eRonVBG/grErtUfBTE/W9fVJZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HP23kkJ8lmV7Jd4pTkl8ISDryKrOeZJd0tLpBdvAcqyxWHsnnaO7L9RsSWeTvrZUa
	 WF9ca99fZ5uZq52ye4U/mXcbSu1K+KtVqfimzLe8p6w4JtZVB8mPgFMPEFmgOdmpVr
	 DuWmv5bvnE8+8Ty8cfjtf2AQe6rf/tonsUQPRV9Jgt9advzXJbOTXIyaBpM6cBlacD
	 q9/uICAoe+XAaRrLV5nMEfRsvPP+2HVH0WnhD9hqL04Zxs98sYrUZOLDDhrgjaFk4S
	 S3USomzBFRNTeIIS9Eb1wT50wn43GQHKvhHYtBWqM9bInyzyFfa3naM9BstG3x05bI
	 P5nYnavR9rXRQ==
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
Subject: Re: [PATCH v4 10/14] gpio: pcie-idio-24: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:38:44 -0500
Message-ID: <20261214203845.368539-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-11-mwalle@kernel.org>
References: <20261214093925.367529-11-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=vfqa/1GSf9SvwO4OAOIJP98J8fwSpu8BUM1vwzIR03U=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKwcfEC1wDOq93+1wIzNwYFdEg2sBe4cMXc76bOaRO4 zvHg6KOUhYGMS4GWTFFll7zs3cfXFLV+PFi/jaYOaxMIEMYuDgFYCLzaxkZvu2azdxVL9K1sHqZ SrfqSqMDvQqT9Z5vnhNnwDn5+5/w9Qz/DN2XdZQ9UNfiZNndWtU4r0jpO1tFmtjFb9P2PzR7wDa dFwA=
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

On Mon, Dec 14, 2026 at 10:39:18AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>

