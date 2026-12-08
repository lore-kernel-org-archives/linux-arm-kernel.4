Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDBD60A262E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hza5WJHi;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=17z5WHKw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iKecUkbd2mB1rO/nAl2ekFcQDPdaQEnqKToEHs6NcCM=; b=Hza5WJHiO9o89Y
	Jc5cqk1SDmX3Dc4hS++bEZvOXkSFrDxPcCxyvEOFUli0GaDf0x7XvnnHq8Ssz7Ab3HO8VxK4DdP7A
	kLj9XHVSC5wOo9nirnYRh/gRCI0lA0qY+3DRtD7r0zMusmzyCP8GiHxuPtH3ZXoYospur3sMubken
	dVZYPd6z3U21ztoHqvPemm7Vr/LGTW2hjVXsiDOrvES5q3VDJtGbqiJiwneZKzwhTuJ/3EJud6j0D
	dbfvCCgpL/XzbpfMv+MwvdaztcavJLGFx5rAzD9KlXjJ1Kt1WJJWYiPw0r8t0oCMD2JBIy4kjHj8o
	7x7fVJTXSk90vQuQjIlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t9-0000000AR8R-3Kp8;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t4-0000000AR4Q-2eAt;
	Tue, 08 Dec 2026 21:38:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=iKecUkbd2mB1rO/nAl2ekFcQDPdaQEnqKToEHs6NcCM=; b=17z5WHKwo5BQYZ9Zy1LhkpzWPB
	8UKQoV6zGvdc2iZQGWjGP3Xn3Zs67Jv6oU0VhP8pRKQKwli5cSMFOdaPdrLx2lkpA4KqatmQwb1WA
	xjuI0TP0R4b+xxDDQ9sM1erx3oPQH6KGHVXDdHiu7t2f+lG7fFTUE25yWUboZ8UF0dGpjIAfU3sI4
	A24aaKuFrqX6XHi0/Z14Q5yCiA6693C3jmj20i9232XyZO9xUZ7zU7W2+H1GWk9oY65CFTlnoNTl7
	RQxZyEXQTgpxlFGdGOs2w0LO1j7XLx39aEec68xCmQCUDz4FhqLjHKSzhMtCMg+GxKnr8j/Y1DF9L
	6KJd1Q4A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on
Date: Tue,  8 Dec 2026 22:37:58 +0100
Message-ID: <179676587326.2470885.1614317076832690833.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261118-helios64-pcie-always-on-v1-1-b77dcf4f01b4@iav.lv>
References: <20261118-helios64-pcie-always-on-v1-1-b77dcf4f01b4@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133814_687653_34538F40 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 18 Nov 2026 23:01:05 +0000, Igor Velkov wrote:
> The JMB585 SATA controller needs PERST# high for about 60 ms after its
> supply comes up. If PERST# is low at power-on, the chip stays dead
> until the next power cycle.
> 
> At boot pcie_power is already on and PERST# is pulled high, so the
> driver only pulses PERST# on a running chip. On unbind the driver
> switches pcie_power off; on bind it asserts PERST# before it switches
> the supply back on, and the link never trains (LTSSM in Detect.Active).
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on
      commit: d1102aa3fb6fe0769c156dba7967aef523fd9cd2

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

