Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143B0606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMXl7SqT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B48tIaam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fjwk+hFS+5fqK2EMF3PjXsWsVcxXpf+ShI4YXYBck2o=; b=EMXl7SqTLyXcTC
	eujuU3/PsfZ06Qdxi72/FEbYqOkuNDBXoExvRBXgtxJHU9od2xa3xaZuEvdtNfIjJltJSToGoZ9xl
	DSMk5VmZAFYNIZYelPuhch8CnS0auNrkPUnP9GC3NlXHA8RDKsIM6IUMLTgYwPjYkR0n5jnDM1RyA
	xl9VXHoevvacug2bZXuieaY2q/FJwygjRREUHOcGam2Nwot/jOUe2+6+LYVIVIHB6e3A63i38oDKF
	2dDfgK4eZ6YTDdgvJnyxnR70hYbE22Zn8ZG7jZ09l9cWfgUq0rLrkJ7Ta2T893HWmMNMSU5fKMtQv
	Yp3gsNSj5iZjTH0pAj8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad57-00000006pKx-1Sqh;
	Mon, 07 Dec 2026 18:04:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad56-00000006pKV-0eSk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:04:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 963FD446EA;
	Mon,  7 Dec 2026 18:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60ED81F00A14;
	Mon,  7 Dec 2026 18:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666695;
	bh=fjwk+hFS+5fqK2EMF3PjXsWsVcxXpf+ShI4YXYBck2o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=B48tIaam+acuFp3Rdt+XdKF/rd4de7DqaPOnF0FZfTyNDVGY1LrQ70lf8Ze2GNRjk
	 D6iQUADsJC1UYQFAkBbIsfyo5vG4pUk4WWYkMzmg0CbZ4A+tG2qFg1S9l3LOrkbdNm
	 TIy/GoiExbxwERY9u3jdNOV+FLUGbd88zfvMZuGVVqpYbPSPC7GX4tnCCu+XAqDRvd
	 pBD3DkWndQOM3pGOJJhlhB7MSGXqN1KbTj54Zg8D/DE4Kf0/jZ31YULfZWt8AGuAtR
	 DHkNa632MIKO5GgcE5mQmYvTatcwU4IsO6zShqddqL4yENzy3Hn9XQ+2R/nUMWXYIm
	 +DIFAO3PD7ayA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: jernej.skrabec@gmail.com, samuel@sholland.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261112023126.118228-1-zhujun2@cmss.chinamobile.com>
References: <20261112023126.118228-1-zhujun2@cmss.chinamobile.com>
Subject: Re: [PATCH] soc: sunxi: sram: Release node references when claims
 fail
Message-Id: <179666669414.1981733.12681055419071794887.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 02:04:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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

On Thu, 12 Nov 2026 10:31:26 +0800, Zhu Jun wrote:
> When claiming an SRAM region fails, sunxi_sram_claim() leaves the phandle
> iteration before it can release the current node. The rollback loop also
> parses each previously claimed region without releasing the returned
> node reference.
> 
> Put the iterator's current node before rollback and release each node
> after undoing its claim.
> 
> [...]

Applied to sunxi/drivers-for-7.5 in sunxi, thanks!

[1/1] soc: sunxi: sram: Release node references when claims fail
      https://git.kernel.org/sunxi/linux/c/0579c829dab1

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


