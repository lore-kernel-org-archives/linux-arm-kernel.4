Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB2B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wsl7/vT0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbWA6EXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VxTBMyEDtIOLUb0xLG80qTXos/YGj14COONMZ5sxbBM=; b=wsl7/vT0oNk1xB
	L+0/GZfOmosL/RoKATIehOLIcAwb/0QKcbYmSqaVME+Lvnv+PjijZkmM8SSWRkBhxGAl0GiFeweOj
	JSmgwlJOoe4xUaJgXizy6cODGIQr+5MP2l5CgsQzN/pvcsKP8jTqMN0WAEVEPZ8kD9SCMgGXkvJBT
	l+3SSOeOBo3MnQ78rygvojDwRlUVX5tGpWIabqISAXdfTXkr4f103t6dlRElNvnkZM+uaP+Ow2J1u
	pZ6Df2RvLpZK/TKfOZuW7wLAt6kw06/RTJztUVFTytdzUcP4131k0W/8G19dTKtzWDD92eF88KW2i
	7QqrRRtQ4biikhONC9XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEaY-0000000BVJN-29Xz;
	Wed, 09 Dec 2026 10:07:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEaP-0000000BVFS-30t1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:07:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7914744367;
	Wed,  9 Dec 2026 10:07:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B48F1F00A07;
	Wed,  9 Dec 2026 10:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810865;
	bh=VxTBMyEDtIOLUb0xLG80qTXos/YGj14COONMZ5sxbBM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BbWA6EXTTwhGaiQ7GBe10PNq5JglSx80HbOLHYZSjTVMEXeXZuEix7anbc21FRCVs
	 q8zgEjcyh0/n4Bc/3e0rl5oQQPry04WeIiIDTjBa1ZAyHNVijXV+KNfMm5Ik9Xqtf6
	 aqAnFdApsc1kQKdFlKog6g/pqIBfiWCey5ELQ3g1Hm9KVykSxGQw9GiAjdoVasjZrV
	 tcIP2TPw1SuD3Rbr2sW2/NfYYAfPcieJ4XHp8Gyzujf5U5KpkOaehahXrnONYWJeFl
	 +7H105XVUO93FKD58fyG2r3JrYdvQzs+oNman1e/7NvMxBcorIw+R11S1ZLUK0DmmS
	 2Rg+pj0rOetgA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrice Chotard <patrice.chotard@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Jiawen Liu <1298662399@qq.com>
Cc: linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
References: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
Subject: Re: [PATCH] memory: stm32-omm: fail probe if runtime PM setup
 fails
Message-Id: <179681085961.84286.15821773922863054481.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:07:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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


On Sun, 29 Nov 2026 17:44:14 +0400, Jiawen Liu wrote:
> memory: stm32-omm: fail probe if runtime PM setup fails

Applied, thanks!

[1/1] memory: stm32-omm: fail probe if runtime PM setup fails
      https://git.kernel.org/krzk/linux-mem-ctrl/c/5f2414978d28d2bd3d64844eb0bcd1c2e8e7e42d

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


