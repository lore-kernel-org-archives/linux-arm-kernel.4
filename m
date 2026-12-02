Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TzJxGQ7J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJXFFOIJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2oWtoKCP7r18wFusyRTh2z1aUZnVRnq7bx8ZQAsSEVw=; b=TzJxGQ7J4mThLl6srkd0Dww2/X
	j/4C0rJSDUMlyW8IH6dsxGXf4qaszWyd/QD+2wEbXQUDwoTK3xdqj9IRzI0vCbZ4nABL4rkJB4q3e
	fm3dd9++pxN+ArlxJVIVR7hrM61Mo57UAB3f6/f2PEdk1jWoC2v8Vo8+VMgGafMXSIGOCjFU52mct
	aIhvGTuiYCm7gc9SsuwCwhKIyBjFpC7PFWIFpDsCr2HMjiwDg7BjofGwqU+L88tzIOmLF7Cdym6LJ
	X2q1a+Nt13azRpsGEAhpy6Q4IsjnFvL/O1sP6XPHilOfDoVO/Wg+dBRbUE4tGkce5jgLz6sbZlRH/
	PGW8Ce3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmMz-0000000BzTj-2jmc;
	Wed, 02 Dec 2026 15:35:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmMy-0000000BzTR-2oVr;
	Wed, 02 Dec 2026 15:35:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E33D40485;
	Wed,  2 Dec 2026 15:35:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9EE1F0089F;
	Wed,  2 Dec 2026 15:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225743;
	bh=2oWtoKCP7r18wFusyRTh2z1aUZnVRnq7bx8ZQAsSEVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJXFFOIJQOsXLhyyxfARcSrBD6rv5VfJTu8t8Nh9CnvtxvKUMV8No7MlOMyErAssa
	 y2Rq9zExuscNntrpjcneMsQ+JcEavFK/C3dMEKkKcHjfLLRhO0LvE7c7lzZ+CGzrEt
	 gIDADqg5YOOxntPwnxPSVq0X/ECXZtDSqWcFNQCg3swn08Ofs3yDg5utc0IFBJNN4+
	 Rb867b415oCM4S5QyecbjR7BBdEwoNhVBLNsFftMp72Eit9TSdUp1wsHMHoWYZIjHx
	 MJ6XWCHZHTGOj9kaM/4+RoQP6r5ifNBeE/cNCuO6CA6x+QBf21TXSfSIcyE8VoJsi9
	 rv1gAlpQjxucQ==
Date: Wed, 2 Dec 2026 16:35:41 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-i2c@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: bcm2835: remove clients before releasing resources
Message-ID: <axA6v1Gar3Pm7NUa@zenone.zhora.eu>
References: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_552045D590B2BAEB4E668085BFBF950EF508@qq.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiawen,

On Sun, Nov 29, 2026 at 04:29:28PM +0400, Jiawen Liu wrote:
> bcm2835_i2c_remove() releases the exclusive clock-rate reservation,
> disables the bus clock, and frees the transfer IRQ before removing the
> adapter. Adapter deletion synchronously invokes bound client remove
> callbacks, and those callbacks may issue I2C transfers. For example,
> ina209 restores its configuration and calibration during removal.
> 
> The transfer path waits for completion signaled by the IRQ handler that
> has already been freed, so cleanup times out and may access the controller
> with its bus clock disabled. Remove the adapter first, then release the
> resources after all clients have gone away.
> 
> Fixes: f3b54b9a066e ("i2c: add bcm2835 driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

please group similar patches in a series.

Andi

