Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15549606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w3EOkSKa;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JcTDxo2Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+y5V1ke0RxPT6wlTs4ygfIOyPFxFMx5kyMhVe/1SCsQ=; b=w3EOkSKaydlyF/mfGgYos9AE4B
	kwOtd1pjIaGMRGvipt/ZXzgiLv67REehH+YiUscQ0ACPi7HxlZSzZCxWM29wBoEhuNiB4E/YBmoHb
	e9DhK5fz1H6Lkgzg0Sgfe9RyCOBJ0izLsKRMYm9Ww+H5FV8xo2JAhbgfexIssyMa0sTQ6v5nYeS4v
	HPSlaycfxGSISKtO0GgLlbLsZSEYwNj1jnda2kQU+q/bP6/999ZRkqUEWJEF5l0RCPrfAKfAQ1UAa
	znfvvXi6erM6ATPA6duTSGMaPl8NNtC9BSI45X4p63oE23hmMVG0pD4MgAGpeMHRwULa6yzj3l2OK
	v+ggQrfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGe-0000000HLVs-41X6;
	Thu, 17 Dec 2026 16:23:44 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGc-0000000HLUU-1snd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:23:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D49BB1A1B03;
	Thu, 17 Dec 2026 16:23:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A97DD60439;
	Thu, 17 Dec 2026 16:23:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D1069103C1F6E;
	Thu, 17 Dec 2026 17:23:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=+y5V1ke0RxPT6wlTs4ygfIOyPFxFMx5kyMhVe/1SCsQ=;
	b=JcTDxo2QY+jPRGjLdm0H1w0FDJmvhp0IqIhu411DgeH4PkgxjbKPPwKl0OU5z89MDarOCo
	WscP+9XAF8dwpxv/5ey1q535Q4sPXJdVO9w8hI7RhINOKXcFb4Dj6eg2TOVsHL4pSFAeaC
	yi1AiPSeNge3wNIbavsceeCyxfzOST8Zuvvhxt87aj/zw/LjYUJPV/1HMjgLk7KWnD7GoI
	OxcshwtzYa4VGv37R65wJkE5KSyht/H3roRakNV6KkGzKPW8OfUfwk8IMN7gjtxWBSAmRF
	684i3rxlDhrkw4S/T6ffltOM4nMYwmUNJgWShVbrQ/7VErgP6xIKGB4zzjqWbA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 12:50:15 +0000")
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
	<4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:23:32 +0100
Message-ID: <87mrq3dgfv.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082342_638486_A3CAF85C 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 at 12:50:15 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
>> The controller is arbitrarily limiting the size of the SPI
>> accesses. Patch 1 drops that limitation, which makes it suitable for
>> flash continuous reads.
>
> This doesn't apply against current code, please check and resend.

I just rebased on top of linux-spi/next but I didn't see any
conflict. Sometimes git am fails where rebase doesn't blink, so that's
maybe one of those cases. Let me know otherwise.

