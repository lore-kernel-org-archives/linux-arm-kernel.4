Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1AA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkdKGE6t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epXjgKnX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M2VNBhg8gdcXhW0LXtHqaBKHBoyA9j3MbfsNEyQq8P4=; b=SkdKGE6tIj63gfOoFIbrlpb7dQ
	UAPeLdKdaVjMLt853JjszQJIhWBT7eiDYrre7s6CKRdcMyK5PGhSPd8vI9bWC+wPeA1crCOM53Cxr
	Nw7DSlU/h/5EggbzDuUu5YC4Hecx3WeitdNuQIxcl+CZsxK+fKvEyww+g9SdQDMCa8Q2hwMKt+1Km
	g9TFB13WWdklxeuK8i5at3tchSxaKSra8msOBu6ctlgbe66y0vLzjPXh+UG19gE39o9qEDQhJUg/Z
	JaslruwJvBr3iI3jFLCVW8dt0f8WG4jnL9sdHbjjSEwRIzbgxjViTXnAu1YnpJox55NbITYRk2oL3
	u8gt5h7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2HE-00000006tNI-3s4n;
	Mon, 14 Dec 2026 09:23:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2HD-00000006tMD-1BXU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:23:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9020261EED;
	Mon, 14 Dec 2026 09:23:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6C91F00936;
	Mon, 14 Dec 2026 09:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240202;
	bh=M2VNBhg8gdcXhW0LXtHqaBKHBoyA9j3MbfsNEyQq8P4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=epXjgKnXOJ2a4+7xsDhZRB63/U4JQLKChEGrN7n0pTgD4aSfTVCrXOj0IYaxhHDcG
	 NwF32T74kJd9WRaknYiy4QtcWT0tsHZcnW9fW/1xk94RKSFtuk6GoN0oKUfZoIRN1C
	 0oQVRndNa/dzadQDhxFsRIKsYMe7RTQZG7lFWdSnqDG4eMX26y0cLi8q2YH4cPJIyB
	 Hy0mg/LAKE272js4+TSa3N3i6seKYOpLagggoXdFbpXmWy5u66mKU6qDZCzr9JE9Ya
	 5BAihxDz5lR+5z3HOyML3Rjuco6no7aBD3alJtTv8GboAr2j4qVPCe1XISDLglQy0J
	 Ti14JpT3UkY2g==
Date: Mon, 14 Dec 2026 10:23:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Daniel Palmer <daniel@thingy.jp>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-watchdog@vger.kernel.org, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642 watchdog
Message-ID: <20261214-premium-ethereal-oyster-dbc5ac@quoll>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-2-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210085155.7-2-emfox@debian.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:51:54PM +0800, Emfox Zhou wrote:
> The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
> the 12 MHz crystal; the timeout is a 32-bit tick count split across two
> 16-bit registers and the current count cannot be read back.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---

Except build failures, please also address somehow Sashiko reports. Let
us know if something is unclear.

Best regards,
Krzysztof


