Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E12606A687
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 23:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o09g9Cet;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OPLAj3ho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pvOpu/t49hdHVhwnpxzTavs7dZeqvmpkPTsT9CKunik=; b=o09g9Cet1h0eZJ/HNQS81fJKxE
	0f5pbuR4fQrMctPeHCP6Hbm0jaSHsB9ZOUFYEysUjUsqvGuX7oEsWsrJqRGxaSnRvit1zNFQ0PyRx
	h16qADSx64eI0OPnf2cDKxgL3MQG/mLQm55i2EIFhCLb8vjUjDtzQlA8jwhqktBdf9HYEgliGbagc
	KIwdBXVK85VLgZ5OAusuNFOR+2eNvKdjBQ7ffUbMRtbJbCUTY6KYvHo04BT3lqfYWNUSXhoLQPC2M
	NY0ihnp0yOGdKXbXStOaY1/mCsdVLZk6JMZs+Q3Hb91lfTap7Q2LEdRmi4LkRkvLS6jPZGeHwetN/
	DDlJhq3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlgP-00000001yYu-2NUI;
	Fri, 01 Jan 2027 23:05:13 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlgL-00000001yXv-3Fas
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 23:05:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 901B81A03D6
	for <linux-arm-kernel@lists.infradead.org>; Fri,  1 Jan 2027 23:05:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5091F608D0;
	Fri,  1 Jan 2027 23:05:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C0FEE1155006C;
	Sat, 02 Jan 2027 00:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844702; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pvOpu/t49hdHVhwnpxzTavs7dZeqvmpkPTsT9CKunik=;
	b=OPLAj3hoNJs3xxHDpnJE/wmnPpUFzvAX/7Rxeli41PC0wBbjgqjIDwXVZD59cvFBdCZeMV
	bxYLVf61Q5B3Mv1oXfPdhFgOBqWd6vEo982UIYSNPRaxZc1n8FxrHe7oEjN7kHUfUGcbr5
	H8zRHoo5dxnN3HZ0pW+hdO2O29rf/7XBc/6A5AGC9iw8YMVqlsOdd51u+/lKwqiZipZJEW
	QEt0b1oW/+HeCvZojJoV0dsoE1I0oNxQlxcr9i4n0toDDu4k++c8TdS4odzzDoP3zWvC5p
	1CARTH9XTnXWPN7YawpfyCMMMYRlgexF2/jDmRd36123gaokazD4Z6YVNvVFPg==
Date: Sat, 2 Jan 2027 00:05:00 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, Rosen Penev <rosenp@gmail.com>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ftrtc010: use devm_platform_ioremap_resource()
Message-ID: <179884453875.3048436.9719460758886055692.b4-ty@b4>
References: <20261004220258.401706-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261004220258.401706-1-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_150509_956904_7C03DFE5 
X-CRM114-Status: GOOD (  10.39  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 04 Oct 2026 15:02:58 -0700, Rosen Penev wrote:
> Replace the open-coded platform_get_resource() plus devm_ioremap()
> sequence with devm_platform_ioremap_resource(), and propagate its
> ERR_PTR() directly.
> 
> This also reserves the MMIO region. The only user, gemini.dtsi,
> describes a single 0x100 window at 0x45000000 that no other node
> overlaps, so this introduces no conflict.
> 
> [...]

Applied, thanks!

[1/1] rtc: ftrtc010: use devm_platform_ioremap_resource()
      https://git.kernel.org/abelloni/c/89ce8b662ed9

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

