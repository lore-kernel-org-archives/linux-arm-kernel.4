Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BEF606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=otSnuw70;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=XFFGAjYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cSzyp1f8+9gyjiQ+vgJdk2bPjXyZawx6xGoX/Uh8Lng=; b=otSnuw70YCkzVv
	b1I56BZeF44x99WG8sc60IshN+Aal+gvFJrsxrHCjryVVT8/20tHxzNkOLGpD3ZE9M0Gksjxitylx
	soEOrDJ+xa8kQtvtROpNqmHlEcMZNSQrhJS/wOEMTWr5TQqRtR2l3hSFHiz+Becs3/tCRsRyfJ6D9
	ZiLOLSt0OkH0EUxKHn5h86xRPmUjy1jF5o8/U0JtBpGacQIvFwysZ6EblyHl5SER+EfxsvDe7ZzbF
	puMov0lnVfKkQ6LYay+Jct+wgdJ+e7UaEWYRaeC9LpGqsHvxb343qtJ86bgJ7i4umcErhBSvIi9va
	1HV6zUrkkhCxG676OoyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXK-0000000Ao0o-1A1H;
	Wed, 02 Dec 2026 09:22:02 +0000
Received: from fr5000-r.dnsiaas.com ([92.42.104.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXF-0000000Ante-26EB;
	Wed, 02 Dec 2026 09:22:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=cSzyp1f8+9gyjiQ+vgJdk2bPjXyZawx6xGoX/Uh8Lng=; b=XFFGAjYPzTzml85ODXj/bRv64H
	KP+hr8WjT2mk9OmIWf8btpQTzjKOjRy4jAAfRZiQp5bqKCmets+KJkgrDFuox0l/Of2pqXF8y8sb2
	SehhPAKACihSUHs5OFRv1Vl90WKfvLh1DPVL2TBq2Jub4GTripAxI+cKuD5d2zWSuBBWO/aTF372Z
	g4O44D5TRQuigIMfLlvHwwLokXnSgNZEElUtUmToO6VHnOP6kFQTiLHSMETYLzbH/0faXV0+InRER
	sbQ/Yrt+EwkZkK1kG//7H4Q51NQPgAWUBd0vNYv0jldkH7zyZFImQhRO3fc/ppyM9sf6NF7iqWifg
	hf6Pc11A==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWW-00000001LgX-1uPG;
	Wed, 02 Dec 2026 10:21:12 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:11 +0100
Subject: [PATCH 3/3] arm64: dts: rockchip: use the I2S0 MCLK output gate
 for the yy3588 codec
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-yy3588-dts-fixes-v1-3-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1285;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=GYqEYe52D7tbkVJFPg34TmgPE+RNKh3cqggLu44MLDI=;
 b=GmMXuwjGpRn579ItUApe8cR5jsTlWQ0cBMyBeKO3tjJpMUYObzFEM1WmFkJDQw0z9PB/KHKAB
 JhN5tX2nqK+Abbg0SMHEodlz41Qj00LurztGNNgC5hffrDTb0/fzJGr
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
X-CRM114-CacheID: sfid-20261202_012157_709687_70EEC9EE 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ES8388 takes its MCLK from the I2S0_MCLK pad, which is gated by
I2S0_8CH_MCLKOUT_TO_IO in SYS_GRF. The codec references
I2S0_8CH_MCLKOUT, so audio only works if the boot firmware leaves that
gate open. CLK_IGNORE_UNUSED only keeps the kernel from closing it.

Reference the gate instead, as the NanoPC-T6 does, so the kernel opens
it itself. The rate stays assigned on I2S0_8CH_MCLKOUT, because the
gate does not pass rate changes on to its parent.

Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index dcb913cbc280..f5f048236f94 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -485,7 +485,7 @@ es8388: audio-codec@11 {
 		reg = <0x11>;
 		assigned-clocks = <&cru I2S0_8CH_MCLKOUT>;
 		assigned-clock-rates = <12288000>;
-		clocks = <&cru I2S0_8CH_MCLKOUT>;
+		clocks = <&cru I2S0_8CH_MCLKOUT_TO_IO>;
 		AVDD-supply = <&vcc3v3_sys>;
 		DVDD-supply = <&vcc_1v8_s3>;
 		HPVDD-supply = <&vcc3v3_sys>;

-- 
2.47.3


