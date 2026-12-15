Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40FA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 00:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YXloj3IL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2+S4A3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i/3ZZn/4jzz0FvxaGzOI3PSfQEdyIRrVK4k/fqUBJos=; b=YXloj3ILsNy/YmdZt9bdSYvCH7
	Z6sOGccxezTf1DxY7K00NnkLwkHPbYJnNP/+IunQ1Axo4I77WQANO9EdpeaFqju9XDyV7PbGICO21
	+1xYFjDovhJ8loOXcAsIglhO8GqxriaNEXovbv+Qk7/rbA0uuvgouSf6zFsC1ZwEpd6+gAfPFN7rN
	0vaMvv+x/C6uTF1c7ofI0ZVl/bEN/Ah9WeZKzqXbriMXfRy6qAExHoAg89rvGWhwP2FFWCrOpnqwN
	yp6vzumX3WHgW9UYkjVU8bXw9i1Hy/gcMKScuvudmbZ8TpiI6l7MNOlyu70ThofgDhPaRlax1WcNu
	lPtUr0Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGU0-00000009K4a-3b9l;
	Tue, 15 Dec 2026 00:33:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGU0-00000009K4U-09Xo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 00:33:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2EE5E61E09;
	Tue, 15 Dec 2026 00:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23981F01564;
	Tue, 15 Dec 2026 00:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294810;
	bh=i/3ZZn/4jzz0FvxaGzOI3PSfQEdyIRrVK4k/fqUBJos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2+S4A3p3oR8JzR/kTLBdUABB+5m6MYCYaPKhBxKScBuw7Cpzv+mJVIZbTXdr6HCi
	 MadJcqbi2hfod7arHwBirciQkhqOowT5xjTZvFoPI65k7SwTFURY23iAxI7IkfKp/b
	 lR11AfVPqUITjI1tO/PGdgTQBBzQlr+DsW4y9vk4dExeqBFqhHFAlTkJ1+sTTQ047W
	 JR46R0mn2pPM3dB9dtfGmUOGXfoAZB0kIMG/3EVqrv6mjpD0aYuVCmuqvt+RIuKgx0
	 VCh2k9wVmX/FkVQsEeU0Y9kuDF2OcYmaUPcEs2tacrT98i9OSf2Bp+dMGx69BcoKrx
	 LxPtLEYDUM3dA==
Date: Tue, 15 Dec 2026 01:33:27 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <eichest@gmail.com>, Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not
 acknowledged
Message-ID: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mehmet,

> Mehmet Fide (4):
>   i2c: imx: do not carry the interrupt status over to the next transfer
>   i2c: imx: wait for a DMA transfer in one helper
>   i2c: imx: unmap the DMA buffer when a transfer is terminated

I pushed the three above to i2c/i2c-fixes.

>   i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

Sashiko's review here looks legit. Can you please check it?

Thanks,
Andi

