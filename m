Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A71606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yjztnVvj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=Y/w3DSvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZQ62lpZgoFjCWJ835uuI5LOYNCOGsaxXLheLfDY3Uyw=; b=yjztnVvjuvRE0n
	nS+w5Sya14C2wN0MetrFiJHAIQLuA4oEl2Hl77lCFAZRbqQq8CKF3bcTh3NB8bjkjXao31bmfuah4
	x8JeHnB3SmXJH2Mq0HHtIMciEICFeF7+856eYBJ6HjVF3uXF/LjeFJm7aQSPnhKLoX03Eax8NPflV
	HtNo/lpMqTSr4HSV5HtjRs9O53eizL2jmKcUwUtITpTVDE+SNm5XwhMVVvyNpOd8wOX8sMal3K5gc
	qdCy9Z7I6ul7LRWIYZ6SRn9zTKlbMFcFBhpZFOZ/FUub//mojTWKJRTuDGD2rwS5IEKMWv7xR/cEI
	zVwvX7Rd5zkHL3ympKXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXK-0000000Ao05-0Ctz;
	Wed, 02 Dec 2026 09:22:02 +0000
Received: from fr5000-r.dnsiaas.com ([92.42.104.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXF-0000000AntR-231S;
	Wed, 02 Dec 2026 09:21:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ZQ62lpZgoFjCWJ835uuI5LOYNCOGsaxXLheLfDY3Uyw=; b=Y/w3DSvge613YDDyvEP1j6mXE0
	NJlke5jn8eHyszu9eVJqIxtCU/qdd0TKECPBFngsYYCc0dLWf/qUQyI4t48rFmt1sfQJNpiP/4GcQ
	Q5xtvP+S5tiMoUJiyEcvxrOZLxDSgkpkOwYOcQmrDav7kyedjCff/iTk4XJYyQt7bWbWfjaHWwv9r
	up5GwSwFPh/NemTxBwY0inP6JAIwqk0y/7SbKK69cNV92UgUR0gT/QsgodKHoq0WR6haEcsEhHF8v
	M+51x+eIdKpSzXR1nan2OMJUgpQD9W0aD7if2hfzXOQG7kWPCN3mHhmQIDIZ1hbH7S2osD+aN+hXd
	gtgaZNmw==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWV-00000001LgX-2DKm;
	Wed, 02 Dec 2026 10:21:11 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:10 +0100
Subject: [PATCH 2/3] arm64: dts: rockchip: add GPU and NPU power domain
 supplies on yy3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-yy3588-dts-fixes-v1-2-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1329;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=dufM+jkf6KsWqflChY00izh+RgrxSocLZBrEL1v23U4=;
 b=T7DMX5/sRRxEQtK6UmNxO55f9EwbvvqmKtISRaYIKHSOEy2fmpQCjIO9NhseeBY0lJRBYRb4I
 +egCQ4oovYFD3JZxnEf4c1wv90LxziieZSwkJ1cQthk5geGS6mu6rGf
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
X-CRM114-CacheID: sfid-20261202_012157_693205_91C54ED1 
X-CRM114-Status: UNSURE (   7.40  )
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

vdd_gpu_s0 and vdd_npu_s0 are enabled at boot but are not always-on, so
they get disabled once they have no users. If panthor or rocket probe
late, or get unbound and bound again, the power domain is then enabled
before its regulator, which can hang the system.

Commit f94500eb7328 ("arm64: dts: rockchip: Add GPU power domain
regulator dependency for RK3588") fixed this for the RK3588 boards of
that time, and the boards that enable the NPU do the same for pd_npu.
The YY3588 came later and missed both, so add the two domain supplies.

Fixes: 66f407e2c3b9 ("arm64: dts: rockchip: Add Youyeetoo YY3588")
Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index dd1f78a4a3e7..dcb913cbc280 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -603,6 +603,14 @@ &pcie3x4 {
 	status = "okay";
 };
 
+&pd_gpu {
+	domain-supply = <&vdd_gpu_s0>;
+};
+
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hdmirx {
 		hdmirx_5v_det: hdmirx-5v-det {

-- 
2.47.3


