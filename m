Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FFE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3RweNkF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTB/VXWB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yuAhpLPzXxmSjJDlQ9rCV5z9xy9aeZ/oqYOEKxRqIwc=; b=v3RweNkF1BFd3zV2I0yHKxukg/
	gRfoE7qRbwxj7Gu3nuFri0kQ/WL++FVbcdQNgNgXvt/V8UQ8xbG94og3fSPqB52Wd0YKCLD5/bY1p
	GODD5zBK47wA0BpZyPNrSKOSlqsKFvuRLLITM3GCeHHrtQZWoCaaHAQPdo3EmwH7vYG0DqpPeRZua
	JndhIXB8jiF1OzSA1zLr4ooD8HGUakzenpNtiHjl5VNIUsol6Y+qwC5VzzoVHD1FKP6XsjSUvkfmZ
	YLXIBSItFciVxtn1vs38TNkTlcwiqYJc9KwA/KgmTY1wlk5rAog7b7322st9OkrYt/0mu1nA2VDdJ
	Hh0RV4WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPcQ-0000000DrZi-2sDZ;
	Wed, 23 Dec 2026 16:55:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPcP-0000000DrZZ-3Ij7;
	Wed, 23 Dec 2026 16:55:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E82060DDF;
	Wed, 23 Dec 2026 16:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7E61F000D9;
	Wed, 23 Dec 2026 16:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044912;
	bh=yuAhpLPzXxmSjJDlQ9rCV5z9xy9aeZ/oqYOEKxRqIwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dTB/VXWBM4cPobI6GCKLxr6E9Z6BHYohB7Y+hvvFOsCi38GaK0uz87Lj2ZV9nY2nL
	 gp87JZFucy9AkBYreaCted7OyF0jCn8cFJweyfyq+n5GYbV5P85gy5AlMff/HkYl8k
	 Y9x0DGjBL8lifqqCT1JdI5IAxlLbphJ0RxbK/JXEcQp8FoeOXg+tdEiByUDD+tYg2Z
	 OgZEd1hBkv+1y1SdmGeNiYIAmBLzgOvwNjrRcBfawujRcE2ymMDyPl9+xPzgBaegWm
	 9k8jj8hXS7igDxeAEmpfKRGU95rG5CyV7CrzpLdzt50/WcQJQwPbQp81o0ypbZF37A
	 dX7meUvAEvEcA==
Date: Wed, 23 Dec 2026 22:25:05 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	=?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without
 OTG mode
Message-ID: <ayv8ntuV5F2ZOPjn@debian>
References: <20261206043129.1383610-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206043129.1383610-1-wens@kernel.org>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 12:31:28PM +0800, Chen-Yu Tsai wrote:
> On some devices only the ID pin is hooked up, and there is no VBUS
> sensing or control, with VBUS directly tied to system 5V. On these
> devices we typically just force the OTG controller to host mode only.
> 
> There is no point in polling just the ID pin if the result is never
> going to be used. So skip polling if the mode is not OTG and the ID pin
> is the only thing that needs to be polled.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

