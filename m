Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9587C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIk3RuMa;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=; b=kIk3RuMaLyBPbt
	jrzCMSbGg3msU7COhPn1UPByrpMscGAYcwuVbU3SRtnv62Tm9DrdlI0f3pFUJOQe5q2w+xOl05r/o
	UopnVCPdJFCaEr5q1YU3QgOalsqTDQQWIaiY3jq4KIKRnn+E5OzQzbgJUUYCiI8xmR2+7xFwHulFv
	e+p5vqHeN5hvp87DYBJ3ZAecz9JgJuAQzZncZTAQbm1N5QvwHYyYGQltqqbXheXMGzFcJKIYfiXqp
	FOqAA8UB1uCaHfCNmGdGbjSq1mSSB0VYMEqzujyTN2DYKLxxujXRqDDmVBRiz9yGXDdMJlVo0Jm/A
	2PHKbaZZmnb+RgMzolLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQvQ-0000000DRBB-2s0m;
	Wed, 09 Dec 2026 23:18:16 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQvO-0000000DRAG-35lV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:18:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796858292;
	bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QAFU5g8RavjzxjN0VmV1uyUJtV5LsSAddDY7fsG854bhYP9hCz2JKPVFtmY1n2pD9
	 BBP0kkTN/5LukSVIxJkpW7UyXR9NYg6rD/rs0BBiD0lTAop7Jbuyl+gWQK8JtuVYtm
	 PPFyv1+4F1Yzzgv5IsMlCBggpHVsD7gLGsWMLAXNUMrw2pIVn4RExmcj5fjPhMWaBy
	 hM5i4eVlj/8n+Zeor8IPkB/sZ7eBDSJDyNeAHht+X/xIXlegqj916/rT/XdHDNpmwN
	 7O1LGPpBZAwZczdHLFFodbdwY20wtWVEqHF4OkybuVCe+PAXrnRUc+UV49LVYrfrxX
	 c4iGsYMq9tbSg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 42DB56017F;
	Thu, 10 Dec 2026 07:18:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Tan Siewert <tan.siewert@9elements.com>, 
 Vince Chang <vince_chang@aspeedtech.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
In-Reply-To: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
References: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
Subject: Re: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
Message-Id: <179685829121.1793243.2807748391020741892.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:48:11 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_151814_983105_0812241F 
X-CRM114-Status: UNSURE (   7.27  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 13:50:07 +0800, Cooper Huang wrote:
> The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
> kernel FIT image, which is no longer enough. With the LZMA-compressed
> kernel and ast2700-evb.dtb built from mainline at
> v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
> SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
> FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
> GCC 13.2, 14.2, 15.3 and 16.2.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


