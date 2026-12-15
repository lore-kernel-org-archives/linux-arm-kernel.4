Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBB9606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2hmrLh7o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnRaQr1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nJzOeTJEGzfdFNCHbni9rhh+WcYU1Ji5q9nM5yF749w=; b=2hmrLh7olu33jE
	09J+KU/+CyJOah7faStrVKKOpZidy5r/IAHfRE3YvF2mvVs28saphPgj6VThOsW6JZBHmaotHuPgV
	6E4ZtXKJuc6RyGl5hwKCcGxC2KvXNrWQc537PjzqvNZXO3pqE20SEsZ5I/XQxnR+HFBNy1cbaTESS
	jgKWH+1dVp+2u8FLgDuSNUzvSpEvllS7pZhxMnTXRNfoN+M3iwq5ACC1gtYs414hpDjR+Nro0oy5+
	gR3XWgCSfSPXK2WL/XygwioJfR6/+UCJIRl61jxtSUJaA9ZXPPFMtB9YKCrZfFX7OS/l8Mgzf5A8V
	5Rz1oC/Hk8VcQjp1Z4cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnK-0000000AWEJ-09sU;
	Tue, 15 Dec 2026 12:38:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnF-0000000AWCW-2Q0w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:38:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12C634475B
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:38:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4686C1F00936;
	Tue, 15 Dec 2026 12:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338289;
	bh=nJzOeTJEGzfdFNCHbni9rhh+WcYU1Ji5q9nM5yF749w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nnRaQr1Ei3L7CF2Ccg4wBWFJv9jeCaW9ILAfroYaTFIr6nroj9GOn8yR9+h4BitMU
	 Wkc9tQ6uh2IkkCAiXT2Vr1zrPQfWkpCgffoC6XST/3vH+NX6Dzb1vmCn1gafFEh2eG
	 dd9Bg26XwE6CoGdtTH9otp1YvxgwveenjN0ekOPV5ECOkyLe0gg/iJmA/34potSbhF
	 UWW/nYKu6JmgcsjXe5UTy7r9UsihgRA6Zx7U4bPShsVYNr3VY9+aFs9f2wpsoumPwP
	 cufqI2Yq/uJZOEOdCAFXVt8EVQ/WEMv+0tuhRE8VKJ/D5m2r32b5kvBrZD+pmxmg8X
	 5n1w6dYix7rXQ==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 Ulf Hansson <ulfh@kernel.org>
In-Reply-To: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across
 termination
Message-Id: <179733828684.276377.148163528596326491.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 04 Nov 2026 22:28:02 +0100, Linus Walleij wrote:
> MMCI can prepare the next request while the current DMA transfer is
> running. If the current request fails, its error handler terminates the
> channel before the next descriptor has been submitted.
> 
> d40_term_all() frees that descriptor from prepare_queue, although MMCI
> still holds its pointer. Submitting it later accesses freed memory in
> d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> containing LIST_POISON1, which is consistent with this sequence.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ste_dma40: Keep prepared descriptors across termination
      commit: ae3981a9dbe58e85221b3ff64e42aaac01ad426e

Best regards,
-- 
~Vinod



