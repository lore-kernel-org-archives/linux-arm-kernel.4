Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 20:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jgt/3RQr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA9L8XrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9XcK5oPo6k7sy8dPBaO/1RcZse+ub1JbkoXGEtk+fa0=; b=Jgt/3RQrLAutt9XpQblQrWOI3W
	BNW4PSLgPPEcD0x+vADT5vbmI7LSJ/5w+D9TPi0vAhGsNhLWajdadIy2zgrveTm8fdAVk/KXv+rUD
	VsWjL+nE717d53/9NyMMSz3xb2gaqPNOwVf63xP6D+t6wxioqKdUBYKUkyBDIqkpobgssUHyDODiM
	+TWwLLprCOyDheR2DRfjcRURsQaG1SFyKwRoFA34QRIOAcHspmN0QEBIDYqp3MAEMYgOd3JbzebVD
	F1h89zwnslcUocyKbXP7mUiiaz62bI8sH7fCLPKRp54+GAUG7dSH5ayD1UwY9sf54AICLUgfyHAj/
	dxRDbrzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhv6e-00000001Hxm-1e55;
	Sun, 27 Dec 2026 20:44:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhv6c-00000001Hxd-1OjF;
	Sun, 27 Dec 2026 20:44:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 512964380C;
	Sun, 27 Dec 2026 20:44:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695E01F000D9;
	Sun, 27 Dec 2026 20:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404277;
	bh=9XcK5oPo6k7sy8dPBaO/1RcZse+ub1JbkoXGEtk+fa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mA9L8XrUuKNWK7ZGI5nXZgv9sqARtN7dZl/3uCS1Kzhv6On/uD/rRgB8bP8dYLaUv
	 3zHvv/ncHEaN5y4eALX1FeQDnMbpDSCYkGi7IJeD9mr/CIPTfBfvX4Nre4na7LETXM
	 13pPjGw9qp2UZpAq+PUOY9G5ZYTLoWzWT2tzAWj0o78DaFJ5gbrJafP8zRBTWj2Bom
	 w2doRWJ3843tq4XwRl41K+M5S6t99O/n0o3FqNf16E/h2nc+U3ClH8NHQdb5HUpAlN
	 E9T5zDyqLj4mNsvAgGxv8H+IBZjNYekAHeC03X2me+Ml8GGpHhuPZWtBeAgzrssiuS
	 im2BK9RLFR1PQ==
Date: Sun, 27 Dec 2026 21:44:33 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Li Ruijian <li.richking@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Wolfram Sang <wsa@kernel.org>, 
	Max Schwarz <max.schwarz@online.de>, linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Message-ID: <azF4lS362SdVZZm0@zenone.zhora.eu>
References: <20261225102556.1689374-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Li,

On Fri, Dec 25, 2026 at 06:25:56PM +0800, Li Ruijian wrote:
> rk3x_i2c_setup() combines a write of up to three bytes and a read
> into a register read. This mode uses the address in MRXADDR for
> both messages.
> 
> On RK3588, writing a register number to an RTC at 0x68 and reading
> from the unused address 0x69 returned RTC data without error.
> 
> Only combine messages with matching addresses. Otherwise process
> them one at a time so the read uses its own address.
> 
> Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

