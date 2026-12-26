Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D76A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KKyM46iM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRFfkDaR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=; b=KKyM46iM1MfpsirlJAgy8tXWsO
	YyW/QV99ep4neJG6d4keYGPsY/A+GBkdj12EJaJEZdMzC87yZTk2b1rkUSNsk6LS2404wiEtVjhWp
	k5fkK7QMgfEQfivUx8isQB5jqsuF5f2KKk7eIIcv/tdRD6EI0p4QUn/+FDOEYEHWNC0Uup1WWZ+hT
	zDWjz4pnF+yDM1NQ1mn3C4defzIpJR1xk94Px0jtsfG10brjdPNDfKOOY53bURn/0Z9fGIhTivSQy
	44xVMPiRtK3Hl6tNr/R0vfEcqBWtJRvSaoOSA9MEUsul3NNg+Id0KscTvNSq+mhP6wMwRXjJ0E4D8
	J/p3Fiug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJpT-0000000H0hX-3Y4p;
	Sat, 26 Dec 2026 04:56:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJpS-0000000H0fr-2Ry6;
	Sat, 26 Dec 2026 04:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1097A60E2B;
	Sat, 26 Dec 2026 04:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260985;
	b=FtOnmdV29m9cAhlo71bMGpi7mbKCb33xlsByqgs27lpyhYWbFA7rvZHT4gj8S4FRWENw
	 NTExcq2gZCACSOcA50SSvk8t+iWqDB9Bx3h8pyhjQi/nB0jRdcEK+x/DUSY31X3C1wbn9
	 sI1ys1hY1bJZSW8K5+bV0VGUp8JQbQi4i14tAPlwfj49QNKbKujeln/7E43k5GVLdFnVE
	 n1JN4ItgLJM6WSgYDuNZ5TDz0IxFoNkuoUUiaxV1azQ2sKQasKnvL9ZEvrpxpLhXfCxmV
	 Fcywd0IwQb9SppZk1veG6L1rM3XHR+s2FsBq3zBNB0do9bsWNsl91W6wxI+xkzoJYIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=TlWtZdTXLCZcjBvQO6KffEfYgwEdrIAjIIQCf1W+9Uf6A8mUoV0Btw73pocnDT3PSWFH
	 zZJYoJvA+26BatWIHJ3qf0HzxPWDzYc5T9o0ZLzfQhADYFBUEewR7ssCBP3CdP4n6QvLw
	 riBifFw/C2aUrWoK9DjYv/CnQkXaCWRcI+XLB9k/v4Nt3vlDw7rBQ2kNoXVXyw06hBtnX
	 z+9c7mSIYwgUO+1edHsSWci5zU5X05gI8L+dS2sb//Fu42+Ua36AdivD/OnrSqgds6H+2
	 N1DH4MhMlQkx5zT836rMGNd7SAr7F9tRIEOOHHJfm4w2l5vrLW0y1zdp1uOQLlZIlbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 420511F000DA;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260985;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jRFfkDaRkV/PAAU2zOoOHNRTGL2oEQzb2XMmzcXGpG3/gUUBsOnnW4ynDUlcd9deq
	 Y6iAwkXuD8bE4xigU+Wbx0MbPJO+OGizbDxfh//tC2SvUi5CQ+M8QRC/rlPZCXoBHO
	 bmqFaQu0rurDvEhHT2ikxGcPXNvOCwh5d3wzQcXFAw5t8BTs1Q0vLQrT8vMGWgw10y
	 ZeND5UQxgv5VPQuRN04SQ8LI1QGT1ZMUc3GQ9dIo/8x54N9+esWfWcsF3JhXfioLZD
	 3bLgrjIqjwIbD5mm1Trw9S7fJeUA06zYU0Sm1ufkoD2DKeyCM4kmBGahN42ahpIgZw
	 RKYr+7AHnKERg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3A4B57B4A;
	Sat, 26 Dec 2026 04:56:24 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:56:23 +0800
Subject: [PATCH v3 1/2] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
 GRF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260983; l=1272;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+52XJzxPOKnmGoRhAi2gQize875iVjWkc7SUeThrkSk=;
 b=33vm9kNjiDQa5o4K2T+Vbg9MR6SdO+MspagB0tqz3n1cK1DNO9hLUxuj5oo1F8u8j+a7bjA85
 d0/QuZM8urCCobNXu+QfMriiANTIsEyUQNn++AcLLetNKjYaUps61C+
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
General Register File syscon, which hosts the persistent boot-mode
scratch register (PMU0_GRF_OS_REG0 at offset 0x80), and allow the
reboot-mode child node under it.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..25bdf1875 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -99,6 +99,7 @@ properties:
               - rockchip,rk3576-ioc-grf
               - rockchip,rk3576-pmu0-grf
               - rockchip,rk3576-usb2phy-grf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rk3588-usb2phy-grf
               - rockchip,rv1103b-pmu-grf
               - rockchip,rv1108-grf
@@ -234,6 +235,7 @@ allOf:
               - rockchip,rk3036-grf
               - rockchip,rk3308-grf
               - rockchip,rk3368-pmugrf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rv1103b-pmu-grf
 
     then:

-- 
Git-157)



