Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE45606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0a6XbKtW;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sHwNxF9d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtuxcUIrX5KcXu94JYhWHkXEflTlXPj96UE6chesLek=; b=0a6XbKtWfZXMM5
	F9Zuh+a5OPyCMOEAESTDAWI+JitGHD9btByJtAsa1KvzahT5PVl3hq0rPrkP7z3pX6bMVP2BxXWcL
	fFTDEGSpJnhNMymzfWT6iokJ3Bt5avcf0dIe6RBECLyvm14LuwLRahzQ3F2dg0mxn68eMLcF6w6si
	EWuQJh9viv9kI8UJrqeAMxOogmrtU5Kwdq/WeA2itzdxiCRbWYccPM9Io05DITfp2u5Z4tuvS+i9n
	sLYJLXJG0BqrrVo3BcEUJAztdJvX9XTKdd1Xnxc3+xeC16E6d8lAoU0RBzLP7DjQU7QlpYekP9Vb3
	xAj7Va9pWnOvLsjqfSjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLK-00000007kpB-1txN;
	Mon, 07 Dec 2026 23:42:02 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kd8-2A4D;
	Mon, 07 Dec 2026 23:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=LtuxcUIrX5KcXu94JYhWHkXEflTlXPj96UE6chesLek=; b=sHwNxF9dDn8AZfjjwKZAabei9P
	NP+xFtGhQTvXlEtP8xsP/j0O6q270FO38v+z6EI1F2mrPXaUaoPV5w6CADYRUKL09Uc4RfeYylyCK
	uVEPJv7j3ikmi5w0irdh48+7xjtN9MuGCvgErO/+5bqf+id1W4LttNL0cKkTcXkNjgGgxS0pk1sgK
	dlyFcY/w2+QfATtshBIAOCs9NmKA63we3r6JplaJuAv1n6NcFqMMmzjg5l0mmxZANk6Z5pQ9FVg20
	xUX1q7UhNGZnxTHI5rrbkI1OimGLuI14P6tkf16J7P7vTqYQTM3DEktPmcF4pLC8/Jc8TSnKDHGN/
	uKS8BRPg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1
Date: Tue,  8 Dec 2026 00:41:17 +0100
Message-ID: <179668688574.2247511.1502483439162137904.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201100000.249569-1-amadeus@jmu.edu.cn>
References: <20261201100000.249569-1-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_551834_EB2FD988 
X-CRM114-Status: UNSURE (   9.33  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 18:00:00 +0800, Chukun Pan wrote:
> Enable the HUSB311 controller and the corresponding USB nodes on the
> 100ASK DshanPi A1. Remove the VBUS regulator from the USB controller
> supply, as it is managed by TCPM. Tested using a USB 3.0 flash drive.

Applied, thanks!

[1/1] arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1
      commit: e4421a2e1e249d26f59dbcf641b5dbb9eba2f167

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

