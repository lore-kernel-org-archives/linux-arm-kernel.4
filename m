Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5113606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2M6i4Q24;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAR5wsYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qyPXt+dUw5486AYbR9+8hPDAnm2eM58lPctP67rbUss=; b=2M6i4Q24l7aHP5/vg5p+UH9RO8
	7Ff1/n1xtAK3BHnUN1sPnQymIboMpsCzedGfES36ZAz+YYoGsI4Umv+1GAn5zexlrIrq3c+B8b/SB
	ggFBWpVDSGIb79w31en5n+BS9nwnaiwq4OXklNLbHDU1zhWmf0i2QkJFxwkut2jE0PRd7d1RUJ7oD
	/l43mjYDzVYaxHrr3fB7riVqzVZuK66vKOQqD4AKN+ASSjObRfPbMDHzlO8bYdSeUgW9MYP4H3+0s
	v0eXlLskb+mxt/aP3nCX5Elqtq1octLeOG1IqgV3AY1esnKXZeuX3C9QCwS2pEh+DUjumwg7Ed82p
	CWVbwYow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaMn-0000000EJSR-2tXf;
	Thu, 10 Dec 2026 09:23:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaMm-0000000EJRl-2V9Z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 200CF43DE0;
	Thu, 10 Dec 2026 09:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DD01F0092B;
	Thu, 10 Dec 2026 09:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894588;
	bh=qyPXt+dUw5486AYbR9+8hPDAnm2eM58lPctP67rbUss=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAR5wsYjV3K15bqzaPioZeVDlakze66uwfHqNW4I2nHohAHHj/RLl2uMT/ml0HIug
	 0QTrVd7xwBAwTPETpeo245bpqwgkLB/iTrQEqog6QNGY4rTj3vkKT1QPzx2fLzLoBm
	 7biQesVz/uJKJ/Vk8q5kOfUK9eKoTAIZTcgaFEpEo+tBdG0jTXw3ObpntHHc29nfKW
	 /JgKAA6CEaVDrQxRfJK7ocspd+mszjQXyc2Jow8yUqbeX9trA5SQuhMfZL5hrzgVlu
	 wEAF5HD+18EcKFBMYEslsZ609rvC92+wHLkzmDZ0dRAvyoWWjKQxKkAiNYWh+Q5gZx
	 95BGLj4kq3IYQ==
Date: Thu, 10 Dec 2026 10:23:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christoph Stoidner <c.stoidner@phytec.de>
Cc: linux-arm-kernel@lists.infradead.org, Kr.Struzyna@phytec.de, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93
 devicetree bindings
Message-ID: <20261210-bipedal-illegal-inchworm-e4cebc@quoll>
References: <20261203083529.22273-1-c.stoidner@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203083529.22273-1-c.stoidner@phytec.de>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:35:28AM +0100, Christoph Stoidner wrote:
> Add devicetree bindings for i.MX93 based phyFLEX-i.MX 93 FPSC-Gamma SoM
> and phyFLEX-i.MX 93 Libra RDK.
>


Please use subject prefixes matching the subsystem. You can get them for
example with 'git log --oneline -- DIRECTORY_OR_FILE' on the directory
your patch is touching. For bindings, the preferred subjects are
explained here:
https://www.kernel.org/doc/html/latest/devicetree/bindings/submitting-patches.html#i-for-patch-submitters

Please use scripts/get_maintainers.pl to get a list of necessary people
and lists to CC (and consider --no-git-fallback argument, so you will
not CC people just because they made one commit years ago). It might
happen, that command when run on an older kernel, gives you outdated
entries. Therefore please be sure you base your patches on recent Linux
kernel.

Tools like b4 or scripts/get_maintainer.pl provide you proper list of
people, so fix your workflow. Tools might also fail if you work on some
ancient tree (don't, instead use mainline) or work on fork of kernel
(don't, instead use mainline). Just use b4 and everything should be
fine, although remember about 'b4 prep --auto-to-cc' if you added new
patches to the patchset.

> Cc: Kr.Struzyna@phytec.de
> Cc: devicetree@vger.kernel.org

Drop DT list here. Please drop the autogenerated scripts/get_maintainer.pl CC-entries from
commit msg. There is no single need to store automated output of
get_maintainers.pl in the git log. It can be easily re-created at any
given time, thus its presence in the git history is redundant and
obfuscates the log.

If you need it for your own patch management purposes, keep it under the
--- separator.

Best regards,
Krzysztof


