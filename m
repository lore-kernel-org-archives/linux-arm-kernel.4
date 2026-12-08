Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A546606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1zi1zbW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNMNimaw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zoQxGy2wa4/zcRX88wUHop5jZ6XJx2ZtfqJ7CFZw32c=; b=Q1zi1zbWI6ionW
	oM1H+Uryic04ufK6alN/1xxJ/XQMMkL3gXYJuLqT9rllw3drwxLF3IT2Qc4Gl0VcQFe45jl7IX4U8
	VYFO7yqUTCVxHCsFnLohUvr8SLdk7tro+JRhrztg7R5TRbZr5VMyk6ic902VVQhbbN7zdt5KellR0
	pmMWiUrs3LlP3yMIOrkxcVLgS22XgXTusXP29qYnI2dl5M39UCeik7+LfCvRTa0SbxsD2XuDJTYj6
	jAhj2rJoWY+8WLlQFk0QAL8uhUdlFNXg3r7WA+328MKN0jz2V9vvVxLZM0uKbyPDc8HdqML9aMMAB
	NhGj6NBYtlpuBRa1xvgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiwN-00000007oHD-0Pfd;
	Tue, 08 Dec 2026 00:20:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiwL-00000007oH5-1u5a
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:20:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D44A61403
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372401F0092B
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689216;
	bh=zoQxGy2wa4/zcRX88wUHop5jZ6XJx2ZtfqJ7CFZw32c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mNMNimaw6EX6qO7IAetbNRRr1XFURN/Th3Cbz2K4GtycMxX+QV5K1LmPC+Us2VgY3
	 jMxzDaSxlsNlKtYCaeiwviwX7miuzMNST1XPf6j6hWxkQzLZiH7ImV6kQZh29d3kNE
	 +zibTzqJqbeHebO5tQQKGKLLybJHudD7nw11jAJeQV150Bj0ObimAuCLU+bj7kBMCg
	 ObP4yFLGfP0JfEXIwuaqBmWGy3Jrf4/LO3vHoS1w88uDoHb8zSofceQzVicoheExT1
	 ntiq5YsvYigXyrsf92qBZzbQfuRlmM+lWihOxsTVHcdH9KUUTB8/im0Ew6MLadpeDt
	 v776iIUD7BYAw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03b9054c2so419031fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:20:16 -0800 (PST)
X-Gm-Message-State: AB4q+uGwErTo0eETUskFs6mTd8wgiNawLHvkf1XANHJqEvTTHNTZJzst
	qJOwgLiKNVIEGC4sxI9Yk+crUpy+ex5QtmdZGvc0xmnzXzdeRBJlq/Yt11vZGLNMeP2UxCT/hTW
	JoBziQsGUxCg3gkJAsYplGFHrDpK8ahM=
X-Received: by 2002:a05:651c:a14e:b0:3af:acfe:6ca6 with SMTP id
 38308e7fff4ca-3b0044ab3a6mr27776321fa.23.1796689215000; Mon, 07 Dec 2026
 16:20:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
In-Reply-To: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:20:02 +0100
X-Gmail-Original-Message-ID: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
X-Gm-Features: Aa3M54pnzpzLMg_94FrKELyZCtFTDlzztlYjQ5G3NK65hCBmzxHGp6l8PbPH-K0
Message-ID: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across termination
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

Hi Vinod,

On Wed, Nov 4, 2026 at 10:28=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:

> MMCI can prepare the next request while the current DMA transfer is
> running. If the current request fails, its error handler terminates the
> channel before the next descriptor has been submitted.
>
> d40_term_all() frees that descriptor from prepare_queue, although MMCI
> still holds its pointer. Submitting it later accesses freed memory in
> d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> containing LIST_POISON1, which is consistent with this sequence.
>
> Termination only cancels transfers that have been submitted. Leave
> prepared descriptors on prepare_queue so the client can still submit
> them, and release any remaining prepared descriptors when the channel
> resources are freed. Keep tracking them so abandoned descriptors are
> reclaimed at channel teardown.
>
> Fixes: 82babbb361f2 ("dmaengine/ste_dma40: fix memory leak due to prepare=
d descriptors")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Could you apply this patch?

It's not necessary to put into fixes at this point, it should just
go in before the other patch I have floating,
"[PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM"

Yours,
Linus Walleij

