Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E074D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPqlDf2T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MllnKGgl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dLSW/92Oj9mlhRQYLrJlTSTexm1NInra9r++wFKaQjE=; b=aPqlDf2T/t+ZjU
	ODqYsmF9Z2HGO+8v3xdAs4xt1+rHXS6nBmhISpwjdSVN8+KRdIVFNLFtJ9FrdVrLSKZ3bu75rluB2
	PZ1iv/eLAABeeLCBViEfJ7eAozatY1HM/C20SmYqymXpuG8+K3VjrxdqxCjEn4KDv+1y86npf39W7
	OJGJqyXsG+HBxJVJ4D+ye3mWDU2OBg2VOowX+pXXPaag1OqtcvXY/Qj+kwlQoYAoCUJUUq16vD38P
	sACT+PC/RlRKt9AH7rTKscacvT9m0gV1k1BSbq11ak+xSJHyEBPEoIU/SFcJK6wGuHV5cby+9RqV5
	k/EybIyrR6j04j3RJT0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq4H-00000005gvW-2kaa;
	Sun, 13 Dec 2026 20:21:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0O-00000005eQk-1rrw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3B3E4182D;
	Sun, 13 Dec 2026 20:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947161F01807;
	Sun, 13 Dec 2026 20:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193031;
	bh=dLSW/92Oj9mlhRQYLrJlTSTexm1NInra9r++wFKaQjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MllnKGglFghWv5FnyJv8ByIyX9sxl399PzztJ3dvcxusLFOSK78qMOE0VGvzMISHH
	 LAorQ89CzxOxaLUms2kzWfpIsh28+Of/9G3bQXmOu1penCoBR1DoLohD3gUqXE+R7n
	 BQmP2RqgyIv294UwgWwlnXBYsUnfrjrX2AXAbEmghQwU4gmAK0kdUo8pgCjuFUb4iT
	 xM4dWuM8cUJTiYix1mmdiX3D/lkhGC2qYvkQycF01KGR0qpg/EnSLWn/s1hPAs0zkF
	 ytE8eSIaapC5EPLD0gKJqq7FKskyZCzr5L8K47vEgSRzfoQ71Dy0HJlM0e0vR+TsEt
	 AJCGMQUqs/8iw==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	=?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: smccc: adjust quirk id to 32-bits
Date: Sun, 13 Dec 2026 20:15:52 +0000
Message-ID: <179717713728.1305377.3758073160738577990.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-w9-v1-1-b5fad7213afe@arm.com>
References: <20261126-w9-v1-1-b5fad7213afe@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 10:01:00 +0100, Vincent Stehlé wrote:
> The id member of the arm_smccc_quirk structure is declared as a 32-bits
> int, but it is loaded as 64-bits. This will load the alignment bytes
> present in the structure after id into the high part of the x9 register.
> 
> This has no effect in practice, as the alignment bytes are probably zeros,
> but fix the load and compare instructions for consistency.
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: smccc: adjust quirk id to 32-bits
      https://git.kernel.org/arm64/c/a184a9d14191

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

