Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834FE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iAao0lXa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOkyRuHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nRVrcsp/e26mAoE9Xg4WuTphKhoJPF12tuGBfDdDU54=; b=iAao0lXaUyijsez3xe4vDRUiSG
	W8bKmYsvBHqCkecWfk90ijWNaVhLVGK3+p7hIQvk0KYyg0NiikaSFeVZBT/I7gCV0OohR6pGqaS5x
	DC6Fxciq0PLF8qhLNxpIznu6+NfVSqGdIcmSMnHysJ9mLN7KSv0Wb//ltfYAN3x0GIgWs0xPosUY+
	ihc5L6G13wqIn3rP2b0JDis2/pwkHy7xO+CAHB8WQ08pfPyAeGp6yFW3ux6qoEab45/XBTv64KW7U
	U+J0rSkmmccB91Z3oC5L0jnOdPQdVacZ4z+L7kZEoIeceadVvTMGSv4YE9tvBy2BFuKD+Wf9XRYds
	UgMHyE8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq1d-00000005gK2-1YK4;
	Sun, 13 Dec 2026 20:18:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0l-00000005fJr-0bKm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9474C60DF2;
	Sun, 13 Dec 2026 20:17:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5521F01565;
	Sun, 13 Dec 2026 20:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193054;
	bh=nRVrcsp/e26mAoE9Xg4WuTphKhoJPF12tuGBfDdDU54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bOkyRuHwoM/flr6eZLY3A73wInnfhFjqSBcFuh8nbP3E88ZnTnu+PQA9N8ujl5o4X
	 8ZCiim+kWSXeaZrQLtiFYv6R3Z5RauOhfgU5uB66cTdTLoQgZUxKxmwcJHyWQ/HJrZ
	 OEkvvFnnadFYcE5Z7Gj6alfWYG7RPZ3ULB71XY3d3dYAf5+cRf1hVu4mV7iGqj5o6o
	 h5gjjGtKqrv3UpKoK97TU6oXT+cnDoE1hsqbQVfBCt5ixTOvJSes/xrXru8puxkoBq
	 JsB3v2EQ2dRC2nnzP6pzZgpfIDt0rBUgdk6cbrQIVGgHeensRs9h5wbgGNV1Ra1hKj
	 HnkJQbNmC2DIw==
Date: Sun, 13 Dec 2026 20:17:29 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Pierre-Cl=E9ment?= Tosi <ptosi@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ax79WYTauqjMj790@willie-the-truck>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:56:47PM +0100, Pierre-Clément Tosi wrote:
> On kernel entry from EL0 with HW KASAN inactive and user MTE disabled or
> in async mode, mte_disable_tco_entry() leaves PSTATE.TCO set to avoid an
> expensive write, as it assumes that EL1 tag checks are not needed.
> 
> However, if the thread is in the process of enabling sync or asymm MTE,
> set_mte_ctrl() updates SCTLR_EL1.TCF0 without clearing PSTATE.TCO! As a
> result, kernel uaccesses miss tag faults until the next context switch
> or another syscall i.e. the only potential missed tag accesses after the
> prctl() is a signal frame write.
> 
> Clear TCO in set_mte_ctrl() immediately after setting the task's SCTLR.
> 
> Cc: Peter Collingbourne <peter@pcc.me.uk>
> Fixes: 38ddf7dafaea ("arm64: mte: avoid clearing PSTATE.TCO on entry unless necessary")
> Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

Can you link to that review please? I can't find it in my inbox.

Will

