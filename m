Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC72606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QhHztS1V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEtiNEoa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=; b=QhHztS1V6CM5hj
	ai5vSWlNys7vY68ytvZa2UvDSuzEopa92VVsmkFGu1+62j+5y+TF62HD2tfduP3aUMMk8+ILteINE
	teMVQxtByZi6Y0YgB9Zxwvp81pi1AKFi6NCleSBaNQySZJXspY26XSz8K5miK3r2Q9YzpeddtZS13
	8x+ARdc4tA/CWbzdH24hRg8Swh5mltJ7Mofjl2Hku9Q0dBecIqU2KKCt6h7o0mZ4eRrEolG0yD3Cb
	c1ocPyjpTmDl+VDKIrkYNpKmG2Urct6Yi6HtKqL0d3TUseUcFNvGsCMrbcgQA+JsY0YqB0R5rs86g
	koro38jXHoSlEJ9LHXdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAdp-0000000FSNE-0Wpf;
	Thu, 03 Dec 2026 17:30:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAdk-0000000FSMn-0MOS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:30:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16B3560CF5;
	Thu,  3 Dec 2026 17:30:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7FD1F00896;
	Thu,  3 Dec 2026 17:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319038;
	bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oEtiNEoagxzYQFrq21lS71ge8Leo5gv0BpoqZv2AuO2bUw3ug7AebG/52f+MtGM1Z
	 BtADmv0Ojj+5N5L/q4cgTkaZf6opHnwseKnD1qVyIjGyngZiPovI2pnmht0kHM69yQ
	 pzxiyYf4sNVN7ZRccJVY+NrHM9mCuxBgucbNdB0NsN1mMis8kdlWj8iaZfGgHb62Aq
	 VlVLXgPVYfmQdeFW7VyNFJ+m0VPhLE2vlG3oCaniDR4uyToYwtN3XLHFe/fYRKtisO
	 7mDwInGpgntyrLzv/IHYxHSc55OtxPzVBzFLi+x93PBZQjzXWmeiGIDm8/v44AD4Gn
	 idne7nQnf2now==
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
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Date: Thu,  3 Dec 2026 12:30:29 -0500
Message-ID: <20261203173032.636221-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127145232.814492-1-mwalle@kernel.org>
References: <20261127145232.814492-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=624; i=wbg@kernel.org; h=from:subject; bh=FK07E+f8uYT+K+bL35c5MxcTso4j5Y7wYDPT+qYQlYU=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNmCy+Wynqz8Hb91Uf23NyVTbAWsxNevORxe3BDiMm+ey JKDbr7BHaUsDGJcDLJiiiy95mfvPrikqvHjxfxtMHNYmUCGMHBxCsBENG8yMlza3a3k8cog13r/ yWBmq4J/aQUmfPd5mOqWZ9q/azza8I3hv2+E7hGriVfV7kx6uXljkdCBmg1zPbpOb+VIj8ievfQ VAw8A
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
> now lock their interrupt lines and cannot switch to output while
> they are locked. The remaining ones already used the locking or now
> use the _nolock() variant and retain their current behavior.

When are the interrupt lines unlocked? The 104-idi-48 features only
input lines so it won't need to configure GPIO output. However, I want
to make sure we don't regress on ws16c48 which should be capable of
switching between the two modes as users desire.

William Breathitt Gray

