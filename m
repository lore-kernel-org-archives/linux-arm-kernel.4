Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42910606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpEfhY/T;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NIYBQa8D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sODNELjE52KEJ6pcbmQuWi0OKFD+dFoEk4PPm+jaQkc=; b=PpEfhY/T/fZxmn
	P3ECCCch7YjRAiv+Y6Ey2a/DJiWUa2Gzp0VsGaxyUScnUONDGgNMUHUV7PAkgwrqAYlWqla6/MF1K
	ndUA6XEA+L7EekplGWb2ND4/viFg145MNJdoRwWbIuQi3qFMKQOtzSrSxU0Bhw604mSxALNia0zIz
	XfuBEQA53LhOru125GC9sy7Tzfu/l0uUUEc6tnUeGFSFxR63vbBz5Q+wf5aybTrxtOH6sgLbtryMo
	ugl9OZ4LD2q57hLLCzPSWg4fmhvte1jv7uQxl8XrWwmCk5TeOabPZwe4AXNpiwE7SPRFoaJG8fsQj
	zkB13IXdq1PyOXizAJCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZLD-0000000E7Jw-0R0F;
	Thu, 10 Dec 2026 08:17:27 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZLA-0000000E7Hw-2ooC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:17:26 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3C8F102047;
	Thu, 10 Dec 2026 09:17:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796890633;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=sODNELjE52KEJ6pcbmQuWi0OKFD+dFoEk4PPm+jaQkc=;
	b=NIYBQa8DUso27nzeRpeIZoHMvFfvlhpaS/4FraFEdxZmXQi89MmyeWizn4B+WXfo7Oj+Fg
	g6rA133/8oItNqCO2V/QV696TrJIi28pdQeqCFriu/6B53frfZBbM++g/uTUrS3RWqHRNB
	vWgQNtQ9Mc1yB0iO6D6YQ2zCCGwG9KjgQu5pIOLNrZ+ln7b/8QEKMXW2FVy1JX+JNmjykA
	gp864esr4VimcqIdwNRqDKv7PUbdtRfIbFefW+e45plJA0cd3YSuwynauiTYNGPMa/DFL/
	NQE29+gObea60lQiKbyAQHX00NtBzhkGrFNd8qizmMxf07Q2royzDS84BAd/xg==
Message-ID: <199a1013-d8ae-4602-899b-78b8fd0a016c@nabladev.com>
Date: Thu, 10 Dec 2026 08:31:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
To: Christoph Niedermaier <cniedermaier@dh-electronics.com>,
 linux-arm-kernel@lists.infradead.org
Cc: Pascal Zimmermann <pzimmermann@dh-electronics.com>,
 Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 kernel@dh-electronics.com, devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_001724_946571_A51EF59A 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 8:05 PM, Christoph Niedermaier wrote:
> From: Pascal Zimmermann <pzimmermann@dh-electronics.com>
> 
> Tests have shown that, with the current pin configuration of the
> eMMC (usdhc2 interface) read errors can occur with the Macronix
> MX52LM04A11XVW eMMC chip. Tests conducted with all eMMC chip types
> used in the DHCOM i.MX6ULL SoM showed that there were no issues
> with the pin configuration currently used in the U-Boot. That is
> why this configuration is being adopted in Linux as well.
> 
> Fixes: 611b6c891e40 ("ARM: dts: imx6ull-dhcom: Add DH electronics DHCOM i.MX6ULL SoM and PDK2 board")
> Signed-off-by: Pascal Zimmermann <pzimmermann@dh-electronics.com>
> Co-developed-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
> Signed-off-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Reviewed-by: Marek Vasut <marex@nabladev.com>

