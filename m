Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9EA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9t3Ng0Q;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEJKMMbg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4SgN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=; b=o9t3Ng0QX3SWDe
	D/GH1k/3g7hUte0ciX6ajMPdn0omC6DP9eU/TSZRz8USKsKu2OvibhGx+ONpqsof12Hpgiol2rP6d
	8jcYiq6BsTopBWPsyjSFN2T4n8/lLUctJfI70Tf+rIPHHJ05l6Vq+0B7O2ofhkUtDktGhB/6CwkcB
	k82CbBPtPs3LJlky3T4TCjwqHptON1x3cVf46hqiFO5lfq5BXTkB2a55+1iRf+Yfled6cLHWOEx2k
	HTaUY0NB/qfJmq5Td1uLIDxxLDqdvglYGGQ95Nai3ShrW5MrtAncfiFZ8B02UifhpEZcoEd/p60sQ
	wDDs+AaSAhGzPegON80w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKN5-0000000GZKG-0q06;
	Fri, 04 Dec 2026 03:54:07 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKN1-0000000GZJ1-0vM9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:54:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4S
	gN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=; b=PEJKMMbgzH6F65y2ID
	b4Ir+YhOZrCLRqXrpycE5gPaTuQwHnF/QINO2L6wnz+WK6UGSEy5i0MEvIwOdXam
	grw5E+tQUtMuYfPwDYMUMVtwVPskeItNFTb8yvE6QUTaQqdoXu1fEOmNa5Qjrpuf
	eE+orh/n4OZxATPnzUD90pqwE=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBHxi9FORJrGPCiJw--.8808S2;
	Fri, 04 Dec 2026 11:53:42 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Maxime Ripard <mripard@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] pinctrl: sunxi: Serialise per-bank regulator request and free
Date: Fri,  4 Dec 2026 11:53:27 +0800
Message-ID: <20261204035327.482831-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
References: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgBHxi9FORJrGPCiJw--.8808S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1UGw13tw4rXrykAr18Zrb_yoW8GrW8pF
	4YgrWjyr4ktr9agan7Cw1SqryFgw43Aan8CrykCryfGFnIgFsavw1Y9r1YqFyfGFWkGryF
	vrWqq3Z5ZF1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uov3nUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7ge+8msSOUf4wwAA3Z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_195403_659402_E8050BB5 
X-CRM114-Status: GOOD (  11.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On Wed, Dec 02, 2026 at 09:30:04AM +0000, Lee Jones wrote:
> The pinmux core invokes pmxops->request() and pmxops->free() without
> holding a controller-wide lock.  When two pins in the same 32-pin bank
> are requested or freed concurrently, sunxi_pmx_request() and
> sunxi_pmx_free() race on s_reg->regulator and s_reg->refcount, which can
> result in duplicate regulator_get()/regulator_enable() calls or
> addition-on-zero refcount warnings.
>
> Serialise per-bank regulator acquisition and release in
> sunxi_pmx_request() and sunxi_pmx_free() with a mutex.

The race is real and serialising the two callbacks looks right to me.

One note on merge order: there is an in-flight patch making the per-bank
supply optional:

  https://lore.kernel.org/linux-gpio/20261117231807.264348-1-hsyysy@163.com/

With that patch sunxi_pmx_request() can return without taking a reference
when vcc-pX-supply is absent, so sunxi_pmx_free() must not call
refcount_dec_and_test() for such a bank, or the refcount underflows.  That
check has to sit inside reg_lock, after the guard, so it cannot race with
a concurrent acquisition:

	guard(mutex)(&pctl->reg_lock);
	if (!s_reg->regulator)
		return 0;

If this series lands first, I'll rebase the optional-supply patch on top
of pinctrl/for-next and keep that ordering.

Thanks,
Yang


