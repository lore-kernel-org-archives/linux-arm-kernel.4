Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C112606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4fzZaYY;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H+ZJ5E8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n9HCJPZP4xHMhboib0Lgi3rgSyE0PAuuOfnH+LIPtvI=; b=r4fzZaYYGdvk58
	FzOEBbv4fUnGmTTASZ6wobkB2OjnntQxVFum30ctKc1lecKgzKEm8r0oAFNG5I5IXFat8JwcJCj7t
	nYgjr0TMPzh60avIQF9X2dXmqiR1RnZGIcZlim4xMc/8rHABcqAxnGKhVomGTT17fUa/3Vu6KEZ+a
	pbdMsE3C0xGh1cTAk5kIlsrH2Z0a9F7p6nNbN5+NYoRlfvri3NfO9uv8F6DGWnDiJjvGGkAWJoA/U
	CgOlk7a5LHwiIN5WtOoEsZe1KEKlCvp5X8aKTVWDSAvvggHwP78cjRXgUCEZQGmobl3sEJdKo3VjG
	7VIf1VLHqbte1BvsXdRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLK-00000007knw-0GDd;
	Mon, 07 Dec 2026 23:42:02 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kdC-2dks;
	Mon, 07 Dec 2026 23:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=n9HCJPZP4xHMhboib0Lgi3rgSyE0PAuuOfnH+LIPtvI=; b=H+ZJ5E8G/ZC29vBypduz32DbUU
	MCD4AFw4xQ2a2DPgGh5bwVC7Sa+NXA5CMFecESz16DplXxPFPrstPqrX0hFnp1FF5/tSWypF5Xp9g
	55RnsCPcNF6tjRMuqlM3l3nC3N6rTPo+1edFshOryqS1AWfUvZbnsWbztDGn3r6YXLBW3eEUER+i2
	O26ajhFlMgqsPv/d0IFfquUmMHQsKetZoTpTRJ4QHKFho9orc/Xt3wvJkaxn9HZh4jllHbBBD5hrC
	quPfLIdpHStIL6fwX+vi8/d8iz8xD5y9NJuVf8UABg8bjXxeIIacGloTt3+h/OcpEICIFGf4IydBH
	NZopQhuw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bob Hui <bg9oxa@163.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew@lunn.ch>,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v16 0/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
Date: Tue,  8 Dec 2026 00:41:18 +0100
Message-ID: <179668688579.2247511.10794867138219025450.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
References: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_671336_785FAB81 
X-CRM114-Status: GOOD (  12.01  )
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


On Thu, 05 Nov 2026 21:03:29 +0800, Bob Hui wrote:
> This series adds support for the ALIENTEK QuarkPi-CA2, an RK3588S based
> single board computer. The binding patch documents the board, the DTS
> patch describes the hardware.
> 
> The DTS was rebuilt from scratch against the vendor 5.10 BSP device tree
> and then translated to current mainline bindings, so that every node and
> property has a vendor-side or schematic origin instead of being carried
> over from the earlier revisions.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: dea40b643f5e2be8f35c5a19acfe21ee6401ca8a
[2/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: 98d5b6654b38897ffc6afa475d60b1850dfd8980

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

