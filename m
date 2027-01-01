Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F62606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 23:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nh0lrApj;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q6cDgEmv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xcjktRd26M6ou/ILqHUKsGkbGPCNs/A3bCHMuXGOKq0=; b=Nh0lrApjCf5VPFV+R+rm5yYHEy
	M326JKfEZqyQUtY/J3zXWzerbv/KN/rwq/oh56j3sbrsuK0dof34rD2tE/M0qD8+QQNSAPERXeabI
	dC+nDT7INHd3YfBxwqvI9fWYeFLNrjJTPnOF6TYmnoZ16dYFPyTa9XOIekxqCcra7iodo6EvykDTx
	AhnMJoPU3fyyCvd8X/q9sYpwq2d8AuhdI8AJWXfq2/gel1romUltDzkfYULzkrs0V9dbMRZZiE0ww
	h+bOlED/DtKdO8Ab1x6DOj3yDQ5w7T+31PYUamQhDkyB7uPaB5tsoQp4b1oVFNXFMsSCifygQCKjx
	WmSL1RIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlwr-00000001z0o-2mV1;
	Fri, 01 Jan 2027 23:22:13 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjlwn-00000001z01-3DIu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 23:22:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0C1071A03D6;
	Fri,  1 Jan 2027 23:22:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2B9F608D0;
	Fri,  1 Jan 2027 23:22:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CFF8511550051;
	Sat, 02 Jan 2027 00:22:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845727; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=xcjktRd26M6ou/ILqHUKsGkbGPCNs/A3bCHMuXGOKq0=;
	b=q6cDgEmvNAV1PBCo0NsaEtwDpo6YZfPLHNX2OUyEHF3QeeoGWlRpGIFxaWUJKQnKIuVuIW
	vfw1+LPpC5/5mfPJNo1ag02+Sqved8ZoNYNRxxOPJj4mlMLMRBYgIZNVzkp/7EiyGyTIo3
	Y31d4MrlaJJboI6L09wIR3++9/92NuHcLv4fo759V8QazWRkfULGmd6dsIiMocnwir1edH
	9b0jyGmrQZjlTKu63NM7zwEeGJDqk6rR3XIOAeUojy0QzmQQeO9qwNVSmloJZW2rUAEG5H
	E9nxoIKZkJV39/d8/7ARMEL9bpH8LYO7Vmp7SL+9LTUkQWHdZDl7tz+gDCMQYg==
Date: Sat, 2 Jan 2027 00:22:04 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com, linux-rtc@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: raspberrypi: do not mark the file comment as
 kernel-doc
Message-ID: <179884571390.3054512.11073617430534093320.b4-ty@b4>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_152209_963370_721A3683 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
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

On Wed, 04 Nov 2026 20:28:30 +0530, Aryan Sinha wrote:
> The file header opens with /** but is not kernel-doc, so kernel-doc tries
> to attach it to the RTC_TIME define below and warns about it. Instead use a plain comment.

Applied, thanks!

[1/1] rtc: raspberrypi: do not mark the file comment as kernel-doc
      https://git.kernel.org/abelloni/c/3d673f345fa4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

