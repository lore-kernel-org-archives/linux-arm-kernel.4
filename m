Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C4F606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QacwC0zk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=b82I7ijh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vk92AqX6Lg4P1D0IFHpXMmJkKw465Z9599AWUg33YYM=; b=QacwC0zkquFqtrhJS44YUz0Ztp
	lndxUpCm2DcCLa5/3WpOHYiToi3HSEDlCTeqClTaq/8h135n8hEMFOHC619d0Ifqv+kG6v1kBxFtQ
	g6N9VqCT8U/DtivDNFu98+fuHe0z6hEHm86RxUpXTom9viktXPA6JA6XZksf5r51eiXDKVL6E3ZPx
	P1IVehqfMpQb5Gp1Qo1QbQS1ez2dO5HMZNkf7uDimDMx+4iMGKoTfSkwxofsKJWIhHY7ujW/Tu2ZK
	ckGdC3WtqZNhJFTrBcWXQOe3SHXsuuUPBQyi3AYHnJF1fdsr16Qnf1CsIlqz3HQAWXAYQtguG3Ddr
	e0ckhHNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXI-0000000Anyr-26Gp;
	Wed, 02 Dec 2026 09:22:00 +0000
Received: from fr5000-r.dnsiaas.com ([92.42.104.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXF-0000000AntO-1RhI;
	Wed, 02 Dec 2026 09:21:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Vk92AqX6Lg4P1D0IFHpXMmJkKw465Z9599AWUg33YYM=; b=b82I7ijhiVXiNg4p/ygtw63KDA
	wUyDhpjpp2dKIrqRKHTKUNwzDQmFYw633MYSoEh7vUdL6cVq/zwbnk0dQquT/Z7wZj4vbRfLDZhy7
	Nna9JCoGfNjFYqM8ZNIdiz6Lqb3pcIzx/TgixgbuD3O5z2roQ6Ix7nOlufLMhESKKaEzUpd0hicGx
	AlbfcP2swmREW0mJBvaRM4LRAzsu6F+pAK3eZFwZcl+vlUZwR1tMO5VDZ/UWL/brnkQ5GeEzQleRu
	/SUkbUKcPXUxUMqhNDJpH0dcWRCtf/o4P/O77dgESStk//EV12VUxxDj9hIWvpr9eWUvuMdSSdfYt
	fQZe8YNw==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWT-00000001LgX-3MJg;
	Wed, 02 Dec 2026 10:21:09 +0100
From: Daniele Briguglio <hello@superkali.me>
Subject: [PATCH 0/3] arm64: dts: rockchip: yy3588: LED colors, power domain
 supplies, codec MCLK
Date: Wed, 02 Dec 2026 10:21:08 +0100
Message-Id: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAATjD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cpKY1MLC92UkmLdtMyK1GJdQ0vD1ESjVEszc5NEJaC2gqJUsAR
 QV3QshF9cmpSVmlwCMkepthYATHNYRHQAAAA=
X-Change-ID: 20261130-yy3588-dts-fixes-191ea2e9674a
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1117;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=U/CGbkY2SzG4HapeSuDhSQgjLVkKIp8qWqfEvquSi2Q=;
 b=88cECAj+4idBV2n78/Grusj4JWrU20yiV7D58BDyIfz7UR0h8OwbwYT1s6gLp1hK+soKP2vlU
 /u0aMI/rq6RCyCKYQlABitbt/54KOAGT7mUbeBK7q56X54fjfqHqew6
X-Developer-Key: i=hello@superkali.me; a=ed25519;
 pk=5tynRWQdL93CDcapJ73FkcCRY2PeBOJOIAoIhRig53U=
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - fr5000-r.dnsiaas.com
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - superkali.me
X-Get-Message-Sender-Via: fr5000-r.dnsiaas.com: authenticated_id: hello@superkali.me
X-Authenticated-Sender: fr5000-r.dnsiaas.com: hello@superkali.me
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012157_573397_9CCA1178 
X-CRM114-Status: UNSURE (   7.16  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three changes for the Youyeetoo YY3588 that came up while checking its
DTS against the schematic and the other RK3588 boards.

Patches 1 and 2 fix the board as added in v7.3. Patch 3 does not depend
on them and can wait for the next merge window.

Tested on the board with Linux 7.3.6. The LEDs show up as green:status
and red:heartbeat and light in those colors. Forcing the GPU and NPU
domains on and off switches their regulators with them, and panthor
comes back after an unbind/bind. Headphone playback works with the
codec holding the MCLK output gate.

---
Daniele Briguglio (3):
      arm64: dts: rockchip: fix LED colors on yy3588
      arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec

 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)
---
base-commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7
change-id: 20261130-yy3588-dts-fixes-191ea2e9674a

Best regards,
--  
Daniele Briguglio <hello@superkali.me>


